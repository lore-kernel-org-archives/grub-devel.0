Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4iGg-0000p8-4c
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 17:15:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4iGd-0000nt-MK
	for grub-devel@gnu.org; Thu, 14 May 2009 17:15:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4iGd-0000nQ-7S
	for grub-devel@gnu.org; Thu, 14 May 2009 17:15:03 -0400
Received: from [199.232.76.173] (port=39250 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4iGc-0000nH-Ss
	for grub-devel@gnu.org; Thu, 14 May 2009 17:15:02 -0400
Received: from mindfields.own-hero.net ([85.214.113.156]:57531)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <decoder@own-hero.net>) id 1M4iGb-0001aq-Pm
	for grub-devel@gnu.org; Thu, 14 May 2009 17:15:02 -0400
Received: by mindfields.own-hero.net (Postfix, from userid 500)
	id D982370108; Thu, 14 May 2009 23:14:59 +0200 (CEST)
Received: from [192.168.1.33] (051-211-018-212.ip-addr.teresto.net
	[212.18.211.51])
	by mindfields.own-hero.net (Postfix) with ESMTP id 039A77008B
	for <grub-devel@gnu.org>; Thu, 14 May 2009 23:14:58 +0200 (CEST)
Message-ID: <4A0C89E7.5020400@own-hero.net>
Date: Thu, 14 May 2009 23:15:19 +0200
From: decoder <decoder@own-hero.net>
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <478149E9-22E0-4BB3-BA66-EA580A330B71@mac.com>
	<4A0C85C9.9060705@own-hero.net>
In-Reply-To: <4A0C85C9.9060705@own-hero.net>
X-Enigmail-Version: 0.95.6
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
	micalg=sha1; boundary="------------ms040206060105020701060309"
X-Hashcash: 1:22:090514:grub-devel@gnu.org::8Fa8WiCE4InjxJC2:0000000000000000000
	0000000000000000000000001gFX
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: latest grub for xserve tests
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 May 2009 21:15:04 -0000

This is a cryptographically signed message in MIME format.

--------------ms040206060105020701060309
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

decoder wrote:
> I've got an Xserve 2,1 to run with grub + a patch that phcoder wrote 
> for me. I think it is in the SVN now though :)

I have to correct this: as phcoder just told me on IRC, the patch isn't 
in SVN yet, but I can provide you the patch: 
http://users.own-hero.net/~decoder/xserve21.patch

Apply it against SVN revision 2194 then it should be working. Use a grub 
config as described in the ubuntu thread, if it doesn't work, I can give 
you mine as soon as I have access to it again :)


Regards,


Chris


>
>
>
>
> Drew Rosen wrote:
>> Hi Everybody.
>>
>> Can someone give a newbie grub person some instructions / links for 
>> the latest/best grub to use in an attempt to get a linux OS running 
>> well on the Apple Xserve Server MacIntel.
>>
>> Thanks!
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
> ------------------------------------------------------------------------
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>   


--------------ms040206060105020701060309
Content-Type: application/x-pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIJ7TCC
Az8wggKooAMCAQICAQ0wDQYJKoZIhvcNAQEFBQAwgdExCzAJBgNVBAYTAlpBMRUwEwYDVQQI
EwxXZXN0ZXJuIENhcGUxEjAQBgNVBAcTCUNhcGUgVG93bjEaMBgGA1UEChMRVGhhd3RlIENv
bnN1bHRpbmcxKDAmBgNVBAsTH0NlcnRpZmljYXRpb24gU2VydmljZXMgRGl2aXNpb24xJDAi
BgNVBAMTG1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBDQTErMCkGCSqGSIb3DQEJARYccGVy
c29uYWwtZnJlZW1haWxAdGhhd3RlLmNvbTAeFw0wMzA3MTcwMDAwMDBaFw0xMzA3MTYyMzU5
NTlaMGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3VsdGluZyAoUHR5KSBM
dGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNzdWluZyBDQTCBnzAN
BgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEAxKY8VXNV+065yplaHmjAdQRwnd/p/6Me7L3N9Vvy
Gna9fww6YfK/Uc4B1OVQCjDXAmNaLIkVcI7dyfArhVqqP3FWy688Cwfn8R+RNiQqE88r1fOC
dz0Dviv+uxg+B79AgAJk16emu59l0cUqVIUPSAR/p7bRPGEEQB5kGXJgt/sCAwEAAaOBlDCB
kTASBgNVHRMBAf8ECDAGAQH/AgEAMEMGA1UdHwQ8MDowOKA2oDSGMmh0dHA6Ly9jcmwudGhh
d3RlLmNvbS9UaGF3dGVQZXJzb25hbEZyZWVtYWlsQ0EuY3JsMAsGA1UdDwQEAwIBBjApBgNV
HREEIjAgpB4wHDEaMBgGA1UEAxMRUHJpdmF0ZUxhYmVsMi0xMzgwDQYJKoZIhvcNAQEFBQAD
gYEASIzRUIPqCy7MDaNmrGcPf6+svsIXoUOWlJ1/TCG4+DYfqi2fNi/A9BxQIJNwPP2t4WFi
w9k6GX6EsZkbAMUaC4J0niVQlGLH2ydxVyWN3amcOY6MIE9lX5Xa9/eH1sYITq726jTlEBpb
NU1341YheILcIRk13iSx0x1G/11fZU8wggNRMIICuqADAgECAhB/+JKnvdBUupK5VoAjDqjF
MA0GCSqGSIb3DQEBBQUAMGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3Vs
dGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNz
dWluZyBDQTAeFw0wOTAyMTgwOTU1NThaFw0xMDAyMTgwOTU1NThaMIGUMQ8wDQYDVQQEEwZI
b2xsZXIxEjAQBgNVBCoTCUNocmlzdGlhbjEZMBcGA1UEAxMQQ2hyaXN0aWFuIEhvbGxlcjEj
MCEGCSqGSIb3DQEJARYUZGVjb2RlckBvd24taGVyby5uZXQxLTArBgkqhkiG9w0BCQEWHmRl
Y29kZXJAd2pwc2VydmVyLmNzLnVuaS1zYi5kZTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCC
AQoCggEBAOe9eQ89Xghdu02wve0XFE1Ohujht4DOZ0ZvSiCretDkVAl2OQkg8yjBjVzeXmh/
C1emgtL0qOigRct2Fr2jR7JS5XWY3H96uYOwleUQ2YIoHiOgZd8t9x0GKcgBa4KSoxCPSEFS
jOeDRZURiRxV5rn1damNZo1Qgd12tCR/bLotlQ9bRTri/QmFcNoyTZAQbr6DlND5CaKq6f4q
YJHALiS38EootbaK7XMQhixbmBgH14Y9FYjr/WSo3/P5Jj60DJw+4DiE574HlTDmnG5jskik
lOJOTtNUab38Z1ySB2csPtrS6aBXapNoaDB2KXaN+0V31/UGo0N4kzSabMabxJ0CAwEAAaNR
ME8wPwYDVR0RBDgwNoEUZGVjb2RlckBvd24taGVyby5uZXSBHmRlY29kZXJAd2pwc2VydmVy
LmNzLnVuaS1zYi5kZTAMBgNVHRMBAf8EAjAAMA0GCSqGSIb3DQEBBQUAA4GBACkaGj3Ek4Tg
g98haHSvTOLXgLRaQdxH2lmoHatVUDaBHLO90l5MDb34Dt9/fSPQrGvIgAAQirRZZ8ivKriC
0bTfBp9Yo4WZhvTdRkT84ZFM/fQE9BZf27u+KVnwt4cfjpKjw1iSiq1vomITlDFKuFfVk7Pt
fBY2Yqi24tnHGB/wMIIDUTCCArqgAwIBAgIQf/iSp73QVLqSuVaAIw6oxTANBgkqhkiG9w0B
AQUFADBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkg
THRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0EwHhcN
MDkwMjE4MDk1NTU4WhcNMTAwMjE4MDk1NTU4WjCBlDEPMA0GA1UEBBMGSG9sbGVyMRIwEAYD
VQQqEwlDaHJpc3RpYW4xGTAXBgNVBAMTEENocmlzdGlhbiBIb2xsZXIxIzAhBgkqhkiG9w0B
CQEWFGRlY29kZXJAb3duLWhlcm8ubmV0MS0wKwYJKoZIhvcNAQkBFh5kZWNvZGVyQHdqcHNl
cnZlci5jcy51bmktc2IuZGUwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDnvXkP
PV4IXbtNsL3tFxRNTobo4beAzmdGb0ogq3rQ5FQJdjkJIPMowY1c3l5ofwtXpoLS9KjooEXL
dha9o0eyUuV1mNx/ermDsJXlENmCKB4joGXfLfcdBinIAWuCkqMQj0hBUozng0WVEYkcVea5
9XWpjWaNUIHddrQkf2y6LZUPW0U64v0JhXDaMk2QEG6+g5TQ+Qmiqun+KmCRwC4kt/BKKLW2
iu1zEIYsW5gYB9eGPRWI6/1kqN/z+SY+tAycPuA4hOe+B5Uw5pxuY7JIpJTiTk7TVGm9/Gdc
kgdnLD7a0umgV2qTaGgwdil2jftFd9f1BqNDeJM0mmzGm8SdAgMBAAGjUTBPMD8GA1UdEQQ4
MDaBFGRlY29kZXJAb3duLWhlcm8ubmV0gR5kZWNvZGVyQHdqcHNlcnZlci5jcy51bmktc2Iu
ZGUwDAYDVR0TAQH/BAIwADANBgkqhkiG9w0BAQUFAAOBgQApGho9xJOE4IPfIWh0r0zi14C0
WkHcR9pZqB2rVVA2gRyzvdJeTA29+A7ff30j0KxryIAAEIq0WWfIryq4gtG03wafWKOFmYb0
3UZE/OGRTP30BPQWX9u7vilZ8LeHH46So8NYkoqtb6JiE5QxSrhX1ZOz7XwWNmKotuLZxxgf
8DGCA2QwggNgAgEBMHYwYjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0
aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJc3N1
aW5nIENBAhB/+JKnvdBUupK5VoAjDqjFMAkGBSsOAwIaBQCgggHDMBgGCSqGSIb3DQEJAzEL
BgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTA5MDUxNDIxMTUxOVowIwYJKoZIhvcNAQkE
MRYEFIOVEK4m3ajZNEkeZZyiQOVA/kwFMFIGCSqGSIb3DQEJDzFFMEMwCgYIKoZIhvcNAwcw
DgYIKoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcGBSsOAwIHMA0GCCqGSIb3DQMCAgEo
MIGFBgkrBgEEAYI3EAQxeDB2MGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29u
c3VsdGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwg
SXNzdWluZyBDQQIQf/iSp73QVLqSuVaAIw6oxTCBhwYLKoZIhvcNAQkQAgsxeKB2MGIxCzAJ
BgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3VsdGluZyAoUHR5KSBMdGQuMSwwKgYD
VQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNzdWluZyBDQQIQf/iSp73QVLqSuVaA
Iw6oxTANBgkqhkiG9w0BAQEFAASCAQBb2GHoaYLu+v/0JmyI3UeXi9/116msz1WwQVGu16a7
k6XmcMn8PI7Oy/veh4pg6PtH11q4Srtmw++4gtFjqYLNxsuP3PwovwB0TqF/Xlhhm44u10Op
p9HFfSHvZr9nKjnwM5Go2I/QJtmSb3Lr4GGMOhcFUCCx9hxmqp/tbO2UYwPmtYqMxP4A8M3a
O408DwbzzjLUult6/uHgxzjaWtZ3w1R4KSvvulg8g419wQanVZ1b/RhCfFCi/o9MlrJQteTV
7tgkGE46YqxyR8Q+mdy0PPyewcxn+nSoh4+Mp7Ssd0McVgT9KoSlaoTHLzOhS8n3hVwNgfjq
SKc/fhyvyFbrAAAAAAAA
--------------ms040206060105020701060309--


