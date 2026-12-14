package so.prelude.flutterauthsdk

import android.content.Context
import so.prelude.android.sdk.Configuration
import so.prelude.android.sdk.Features
import so.prelude.android.sdk.Prelude
import java.net.URL
import java.util.concurrent.ConcurrentHashMap
import kotlin.time.Duration

/**
 * Native `Prelude` clients keyed by SDK key, for the
 * `dispatchSignals` and `verifySilent` method-channel calls.
 *
 * Each client declares silent verification as implemented, so
 * Prelude may answer a verification created with this device's
 * Dispatch ID with `method: "silent"`.
 */
internal class PreludeSdkClients(private val context: Context) {
    private val clients = ConcurrentHashMap<String, Prelude>()

    private fun client(sdkKey: String): Prelude =
        clients.getOrPut(sdkKey) {
            Prelude(
                Configuration(
                    context = context.applicationContext,
                    sdkKey = sdkKey,
                    implementedFeatures = listOf(Features.SilentVerification),
                ),
            )
        }

    suspend fun dispatchSignals(sdkKey: String): String =
        client(sdkKey).dispatchSignals().getOrThrow()

    suspend fun verifySilent(sdkKey: String, url: URL, timeout: Duration): String =
        client(sdkKey).verifySilent(url, timeout).getOrThrow()

    fun clear() = clients.clear()
}
