package com.alamchat.app;

public class TestScrub {
    public static void main(String[] a) {
        String[] in = {
            "There is no user record corresponding to eldinalam91@gmail.com",
            "invalid phone +201217767147 for this account",
            "auth/id-token eyJhbGciOiJSUzI1NiIsImtpZCI6ImFiYyJ9.eyJzdWIiOiIxMjM0NTY3ODkwIn0.dBjftJeZ4CVPmB92K27uhbUJU1p1r_wW1gFWFOEjXk",
            "FAILED_PRECONDITION: uid py8zTWvRt8YO9YbDmZhDT0IsHXm1 not found",
            "network timeout after 15000 ms"
        };
        for (String s : in) {
            System.out.println("IN : " + s);
            System.out.println("OUT: " + Fail.scrub(s));
            System.out.println();
        }
        System.out.println("uidHash(py8zTWvRt8YO9YbDmZhDT0IsHXm1) = " + Fail.uidFingerprint("py8zTWvRt8YO9YbDmZhDT0IsHXm1"));
        System.out.println("uidHash(other) = " + Fail.uidFingerprint("pV2MW4elz3V7EihhQ8oxqh5Zotw1"));
        System.out.println("uidHash(empty) = " + Fail.uidFingerprint(""));
    }
}
