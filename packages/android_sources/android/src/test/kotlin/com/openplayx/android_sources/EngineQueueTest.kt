package com.openplayx.android_sources

import org.junit.Assert.assertEquals
import org.junit.Test

class EngineQueueTest {
    private val started = ArrayList<String>()
    private val stopped = ArrayList<String>()
    private val posted = ArrayList<Pair<Long, () -> Unit>>()
    private val queue = EngineQueue { delay, block -> posted.add(delay to block) }

    private inner class Task(val name: String, override val urgent: Boolean = false) :
        EngineQueue.Task {
        override fun start() {
            started.add(name)
        }

        override fun stop() {
            stopped.add(name)
        }
    }

    /** Runs what was posted for now, or also what was posted for later. */
    private fun run(later: Boolean = false) {
        while (true) {
            val next = posted.firstOrNull { later || it.first == 0L } ?: return
            posted.remove(next)
            next.second()
        }
    }

    @Test
    fun `the next task waits until the engine of the last one is gone`() {
        val first = Task("first")
        queue.add(first)
        queue.add(Task("second"))
        queue.engineStarted("engine")
        run()
        assertEquals(listOf("first"), started)
        queue.end(first)
        run()
        assertEquals(listOf("first"), started)
        queue.engineGone("engine")
        assertEquals(listOf("first"), started)
        run()
        assertEquals(listOf("first", "second"), started)
    }

    @Test
    fun `an engine that never goes away does not block the queue`() {
        val first = Task("first")
        val second = Task("second")
        queue.add(first)
        queue.engineStarted("engine")
        queue.add(second)
        queue.add(Task("third"))
        queue.end(first)
        run(later = true)
        assertEquals(listOf("first", "second"), started)
        // The timeout of the first task is over: it must not release the second.
        queue.end(first)
        run(later = true)
        assertEquals(listOf("first", "second"), started)
    }

    @Test
    fun `a late timeout does not release the task after it`() {
        val first = Task("first")
        queue.add(first)
        queue.add(Task("second"))
        queue.add(Task("third"))
        queue.end(first)
        run(later = true)
        assertEquals(listOf("first", "second"), started)
    }

    @Test
    fun `a task stopped while it waits never starts`() {
        val first = Task("first")
        val second = Task("second")
        queue.add(first)
        queue.add(second)
        queue.add(Task("third"))
        queue.stop(second)
        queue.end(first)
        run()
        assertEquals(listOf("first", "third"), started)
        assertEquals(emptyList<String>(), stopped)
    }

    @Test
    fun `a stop waits for the engine, or it would stay forever`() {
        val first = Task("first")
        queue.add(first)
        queue.add(Task("second"))
        queue.stop(first)
        run()
        assertEquals(emptyList<String>(), stopped)
        // The engine with the pages is not the one it waits for.
        queue.engineStarted("pages")
        queue.engineGone("pages")
        run()
        assertEquals(emptyList<String>(), stopped)
        queue.engineStarted("engine")
        run()
        assertEquals(listOf("first"), stopped)
        assertEquals(listOf("first"), started)
        queue.engineGone("engine")
        run()
        assertEquals(listOf("first", "second"), started)
    }

    @Test
    fun `a stop without any engine lets the next task start in the end`() {
        val first = Task("first")
        queue.add(first)
        queue.add(Task("second"))
        queue.stop(first)
        run(later = true)
        assertEquals(listOf("first"), stopped)
        assertEquals(listOf("first", "second"), started)
    }

    @Test
    fun `an urgent task goes before waiting ones but not before other urgent ones`() {
        val first = Task("first")
        val upload = Task("upload", urgent = true)
        val recovery = Task("recovery", urgent = true)
        queue.add(first)
        queue.add(Task("metadata"))
        queue.add(upload)
        queue.add(recovery)
        for (task in listOf(first, upload, recovery)) {
            queue.end(task)
            run()
        }
        assertEquals(listOf("first", "upload", "recovery", "metadata"), started)
    }
}
