package com.example.musicvideo

import android.app.Service
import android.content.Intent
import android.os.Binder
import android.os.IBinder
import kotlin.random.Random

class LocalService : Service() {
    override fun onBind(p0: Intent?): IBinder? {
        return null
    }
}