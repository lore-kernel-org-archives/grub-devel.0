Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lwvnu-0002Rx-Ig
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2009 06:05:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lwvns-0002RT-HR
	for grub-devel@gnu.org; Thu, 23 Apr 2009 06:05:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lwvnr-0002R0-My
	for grub-devel@gnu.org; Thu, 23 Apr 2009 06:05:12 -0400
Received: from [199.232.76.173] (port=47419 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lwvnr-0002Qv-EF
	for grub-devel@gnu.org; Thu, 23 Apr 2009 06:05:11 -0400
Received: from mindfields.own-hero.net ([85.214.113.156]:39792)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <decoder@own-hero.net>) id 1Lwvnq-00056w-GN
	for grub-devel@gnu.org; Thu, 23 Apr 2009 06:05:11 -0400
Received: by mindfields.own-hero.net (Postfix, from userid 500)
	id A54E37010F; Thu, 23 Apr 2009 12:05:08 +0200 (CEST)
Received: from [134.96.247.46] (mordor.cs.uni-sb.de [134.96.247.46])
	by mindfields.own-hero.net (Postfix) with ESMTP id 4FA3C700AF
	for <grub-devel@gnu.org>; Thu, 23 Apr 2009 12:05:03 +0200 (CEST)
Message-ID: <49F03D55.5060800@own-hero.net>
Date: Thu, 23 Apr 2009 12:05:09 +0200
From: decoder <decoder@own-hero.net>
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49F039BC.6090207@own-hero.net>
	<7abf96460904230256t1aed7201jb5ac82643ccd3546@mail.gmail.com>
In-Reply-To: <7abf96460904230256t1aed7201jb5ac82643ccd3546@mail.gmail.com>
X-Enigmail-Version: 0.95.6
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
	micalg=sha1; boundary="------------ms070106060408040909060505"
X-Hashcash: 1:22:090423:grub-devel@gnu.org::ttQH0n9DqjkIDgY5:0000000000000000000
	000000000000000000000000j1tv
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub2 SVN on 64bit Xserve 2,1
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
X-List-Received-Date: Thu, 23 Apr 2009 10:05:12 -0000

This is a cryptographically signed message in MIME format.

--------------ms070106060408040909060505
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi,


yes I am compiling grub on a 64 bit kernel and with x86_64 as target 
(--with-platform=efi --target=x86_64)

Compiling on a 32 bit machine does not succeed because the Xserve 2,1 
does not accept 32 bit EFI images.

Best regards,



Chris


Chip Panarchy wrote:
> Hello
>
> I don't know much about this.
>
> However, you're compiling it on a 64-bit kernel, right?
>
> The limitation you are talking about is the 32-bit 2 64-bit
> limitation. 32-bit only supports up to 3.25GB of RAM.
>
> Have you tried compiling it on 32-bit os? That may (for some reason)
> fix the problem.
>
> Give it a go.
>
> Panarchy
>
>
> ---------- Forwarded message ----------
> From: decoder <decoder@own-hero.net>
> Date: Thu, Apr 23, 2009 at 7:49 PM
> Subject: Grub2 SVN on 64bit Xserve 2,1
> To: grub-devel@gnu.org
> Cc: st_admin@st.cs.uni-saarland.de
>
>
> Hello all,
>
>
> recently, we tried to use Grub2 SVN on a 64bit Apple Xserve (Model
> 2,1) using EFI and after Bean solved some Xserve specific problems
> that were discussed on the Ubuntu forums
> (http://ubuntuforums.org/showthread.php?t=995704) someone else finally
> managed to boot his Xserve 2,1 model with Grub2.
>
> Ours however, did not boot and we isolated the problem to be a memory
> problem: When we plug in 4 GB or more, Grub2 fails (when you finally
> type "boot" on the command line, the machine instantly reboots). If we
> remove all but 2 GB of RAM, it works and we managed to boot a Debian
> kernel. So this seems to be a bug which only appears on this type of
> machine with >= 4GB of RAM.
>
>
> Unfortunately, I haven't found a way yet to get any debug output for
> you from the machine (serial console doesn't seem to be supported in
> EFI). If there is anything we can do to get this bug solved, please
> let us know.
>
> If this is the wrong list for this discussion, I'm sorry, I wasn't
> sure which list discusses Grub2 SVN bugs/problems :)
>
>
>
> Thanks in advance,
>
>
>
> Christian Holler
> System Administrator
>
> Saarland University
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
>
> On Thu, Apr 23, 2009 at 7:49 PM, decoder <decoder@own-hero.net> wrote:
>   
>> Hello all,
>>
>>
>> recently, we tried to use Grub2 SVN on a 64bit Apple Xserve (Model 2,1)
>> using EFI and after Bean solved some Xserve specific problems that were
>> discussed on the Ubuntu forums
>> (http://ubuntuforums.org/showthread.php?t=995704) someone else finally
>> managed to boot his Xserve 2,1 model with Grub2.
>>
>> Ours however, did not boot and we isolated the problem to be a memory
>> problem: When we plug in 4 GB or more, Grub2 fails (when you finally type
>> "boot" on the command line, the machine instantly reboots). If we remove all
>> but 2 GB of RAM, it works and we managed to boot a Debian kernel. So this
>> seems to be a bug which only appears on this type of machine with >= 4GB of
>> RAM.
>>
>>
>> Unfortunately, I haven't found a way yet to get any debug output for you
>> from the machine (serial console doesn't seem to be supported in EFI). If
>> there is anything we can do to get this bug solved, please let us know.
>>
>> If this is the wrong list for this discussion, I'm sorry, I wasn't sure
>> which list discusses Grub2 SVN bugs/problems :)
>>
>>
>>
>> Thanks in advance,
>>
>>
>>
>> Christian Holler
>> System Administrator
>>
>> Saarland University
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>     
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>   


--------------ms070106060408040909060505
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
BgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTA5MDQyMzEwMDUwOVowIwYJKoZIhvcNAQkE
MRYEFK8mruC1BsD77K4FXdoW8S4EOQUAMFIGCSqGSIb3DQEJDzFFMEMwCgYIKoZIhvcNAwcw
DgYIKoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcGBSsOAwIHMA0GCCqGSIb3DQMCAgEo
MIGFBgkrBgEEAYI3EAQxeDB2MGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29u
c3VsdGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwg
SXNzdWluZyBDQQIQf/iSp73QVLqSuVaAIw6oxTCBhwYLKoZIhvcNAQkQAgsxeKB2MGIxCzAJ
BgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3VsdGluZyAoUHR5KSBMdGQuMSwwKgYD
VQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNzdWluZyBDQQIQf/iSp73QVLqSuVaA
Iw6oxTANBgkqhkiG9w0BAQEFAASCAQDgZmjiDxG6lEU2BYCCuF5KC123Hx7yqWLE7Tux5qEm
7h917vNeaKgM7ryGUFFAzkDy8zhfp2EOS6dsGGM+MGo2z+cJ3RCFXyqKMnn1P0of+4ZmEUHW
tsbJCCZvPYECC+aU2jej3WOQshlUCQyU8hMkEBNj/PXPNApSpbMtzSMfjWgI94Ry+BISk+tR
k1+C81sRe61TbFeFEYppsEmgwlgYdegF95QXli57Iht9Sb07cK26YjRhXWS7fBzFPUUrQGzi
g79SnkQhjDVe4OVg2/PncUyU8ofjKulFGXLSF6EPEonykRoof+vAWepdPBwi2MJuZjcxIpcd
q5qm93UaBL2pAAAAAAAA
--------------ms070106060408040909060505--


