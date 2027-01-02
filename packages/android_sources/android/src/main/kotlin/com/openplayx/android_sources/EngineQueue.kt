package com.openplayx.android_sources

/**
 * Lets one background Flutter engine exist at a time. Every engine costs tens
 * of megabytes, and a TV stick ran out of memory with five of them (OPENP-472).
 * Use it on the main thread only.
 *
 * [post] runs a block on the main thread after a delay in milliseconds.
 */
internal class EngineQueue(private val post: (Long, () -> Unit) -> Unit) {
    interface Task {
        /** Runs before the tasks that are not urgent. */
        val urgent: Boolean

        fun start()

        /** Ends a started task early. */
        fun stop()
    }

    private val waiting = ArrayList<Task>()
    private val engines = HashSet<Any>()
    private var running: Task? = null
    private var ended = false
    private var stopping = false

    fun add(task: Task) {
        val index = if (task.urgent) waiting.indexOfFirst { !it.urgent } else -1
        if (index < 0) waiting.add(task) else waiting.add(index, task)
        next()
    }

    /**
     * The system stopped [task], perhaps before it started. The plugin forgets
     * an engine it creates after the stop, which then stays until the process
     * ends: such a stop waits for the engine.
     */
    fun stop(task: Task) {
        if (waiting.remove(task) || task !== running || ended || stopping) return
        stopping = true
        post(ENGINE_EXIT_MILLIS) { if (running === task) stopNow() }
        if (engines.isNotEmpty()) stopNow()
    }

    private fun stopNow() {
        if (!stopping) return
        stopping = false
        val task = running ?: return
        task.stop()
        end(task)
    }

    /** [task] has a result. */
    fun end(task: Task) {
        if (task !== running || ended) return
        stopping = false
        ended = true
        // The engine goes away shortly after the result. One that never does
        // must not hold back all later work.
        post(ENGINE_EXIT_MILLIS) { if (running === task) release() }
        releaseWhenGone()
    }

    fun engineStarted(engine: Any) {
        engines.add(engine)
        // Once its creator has it. The engine with the pages has them by then.
        post(0) { if (engines.isNotEmpty()) stopNow() }
    }

    /** [engine] was destroyed, or turned out to be the one with the pages. */
    fun engineGone(engine: Any) {
        if (engines.remove(engine)) releaseWhenGone()
    }

    private fun releaseWhenGone() {
        if (ended && engines.isEmpty()) release()
    }

    private fun release() {
        running = null
        ended = false
        // Not at once: this may be called while the old engine is torn down.
        post(0) { next() }
    }

    private fun next() {
        if (running != null || waiting.isEmpty()) return
        running = waiting.removeAt(0).also { it.start() }
    }

    companion object {
        const val ENGINE_EXIT_MILLIS = 10_000L
    }
}
