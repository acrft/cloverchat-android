package com.alamchat.app;

import android.accounts.AbstractAccountAuthenticator;
import android.accounts.Account;
import android.accounts.AccountAuthenticatorResponse;
import android.accounts.NetworkErrorException;
import android.app.Service;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;

import java.util.ArrayList;
import java.util.List;

/** خدمة المصادقة: بتخلي CloverChat يبان في قائمة حسابات الموبايل. الجلسة نفسها في التطبيق. */
public class CloverAuthService extends Service {
    private Authenticator auth;

    @Override
    public void onCreate() {
        super.onCreate();
        auth = new Authenticator(this);
    }

    @Override
    public IBinder onBind(Intent intent) {
        return auth == null ? null : auth.getIBinder();
    }

    static final class Authenticator extends AbstractAccountAuthenticator {
        Authenticator(android.content.Context c) {
            super(c);
        }

        public Bundle editProperties(AccountAuthenticatorResponse r, String type) {
            return null;
        }

        public Bundle addAccount(AccountAuthenticatorResponse r, String type, String authTokenType,
                                 String[] required, Bundle options) throws NetworkErrorException {
            /* الإضافة بتحصل من التطبيق نفسه بعد الدخول، مش من الإعدادات */
            Bundle b = new Bundle();
            b.putInt(android.accounts.AccountManager.KEY_ERROR_CODE,
                    android.accounts.AccountManager.ERROR_CODE_UNSUPPORTED_OPERATION);
            b.putString(android.accounts.AccountManager.KEY_ERROR_MESSAGE, "CloverChat");
            return b;
        }

        public Bundle confirmCredentials(AccountAuthenticatorResponse r, Account a, Bundle o) {
            return null;
        }

        public Bundle getAuthToken(AccountAuthenticatorResponse r, Account a, String t, Bundle o) {
            Bundle b = new Bundle();
            b.putInt(android.accounts.AccountManager.KEY_ERROR_CODE,
                    android.accounts.AccountManager.ERROR_CODE_UNSUPPORTED_OPERATION);
            return b;
        }

        public String getAuthTokenLabel(String t) {
            return "CloverChat";
        }

        public Bundle updateCredentials(AccountAuthenticatorResponse r, Account a, String t, Bundle o) {
            return null;
        }

        public Bundle hasFeatures(AccountAuthenticatorResponse r, Account a, String[] f) {
            Bundle b = new Bundle();
            b.putBoolean(android.accounts.AccountManager.KEY_BOOLEAN_RESULT, false);
            return b;
        }
    }
}
