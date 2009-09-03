Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjJRV-000723-L7
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 17:02:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjJRU-00071y-VG
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:02:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjJRQ-00071m-GA
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:02:04 -0400
Received: from [199.232.76.173] (port=57557 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjJRQ-00071j-AH
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:02:00 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:58600)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MjJRP-0000CE-9G
	for grub-devel@gnu.org; Thu, 03 Sep 2009 17:01:59 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 598764C81B8
	for <grub-devel@gnu.org>; Thu,  3 Sep 2009 23:01:25 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id E4A774C80FD
	for <grub-devel@gnu.org>; Thu,  3 Sep 2009 23:01:22 +0200 (CEST)
Message-Id: <2EB51E44-E324-4EA0-9928-AC75C0432741@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090901114643.GB25290@thorin>
Content-Type: multipart/signed; boundary=Apple-Mail-8-974060717; micalg=sha1;
	protocol="application/pkcs7-signature"
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Thu, 3 Sep 2009 23:01:23 +0200
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
	<ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
	<20090810114103.GG9344@thorin>
	<d7ead6de0908221100r6d51bf63pff37697b5763c5e4@mail.gmail.com>
	<d7ead6de0908281029g33910217r33ac9a10bd5f8d3b@mail.gmail.com>
	<A7A1EA35-A1C7-4E33-85F9-6D6B26DBA606@zetam.org>
	<20090901114643.GB25290@thorin>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Thu, 03 Sep 2009 21:02:05 -0000


--Apple-Mail-8-974060717
Content-Type: text/plain;
	charset=WINDOWS-1252;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: quoted-printable


Le 1 sept. 09 =E0 13:46, Robert Millan a =E9crit :

> On Mon, Aug 31, 2009 at 11:10:17PM +0200, Yves Blusseau wrote:
>>>> What about following compromise:
>>>> diff --git a/loader/i386/linux.c b/loader/i386/linux.c
>>>> index 4144384..1380eb8 100644
>>>> --- a/loader/i386/linux.c
>>>> +++ b/loader/i386/linux.c
>>>> @@ -543,7 +543,8 @@ grub_linux_boot (void)
>>>>  asm volatile ("lgdt %0" : : "m" (gdt_desc));
>>>>
>>>>  /* Enter Linux.  */
>>>> -  asm volatile ("jmp *%2" : : "b" (0), "S" (real_mode_mem), "g"
>>>> (params->code32_start));
>>>> +  asm volatile ("xorl %%ebx, %%ebx\n"
>>>> +                     "jmp *%1" : : "S" (real_mode_mem), "g"
>>>> (params->code32_start));
>>>>
>>>> #endif
>>>>
>>> Is this compromise acceptable?
>>
>> Compil and work on OSX.
>>
>> Is it ok to commit it ?
>
> Apple is free to cripple the version of GCC they're shipping (we =20
> wanted
> them to have this freedom, even if they're unfriendly towards free =20
> software).
> I think it's short-sighted, but it's their problem.
>
> However, on our side, I'm not satisfied at all with accomodating to =20=

> arbitrary
> limitations like this one.  This seems like a slippery slope.  If we =20=

> do it
> now, what's the next one?
>
> It's much easier to make official GCC a build requirement.  People =20
> hacking
> on GRUB source, or distributors (e.g. Fink) should have no problem =20
> with a
> dependency on GCC.

So what you can do because currently we can't compil grub on OSX:

gcc-4.2 -Iloader/i386 -I./loader/i386 -I. -I./include -I./include -=20
Wall -W  -Wall -W -Wshadow -Wpointer-arith -Wmissing-=20
prototypes                  -Wundef -Wstrict-prototypes -g -Os -falign-=20=

jumps=3D1 -falign-loops=3D1 -falign-functions=3D1 -DAPPLE_CC=3D1 =
-fnested-=20
functions -m32 -fno-stack-protector -mno-stack-arg-probe -fno-builtin -=20=

mrtd -mregparm=3D3 -m32 -MD -c -o linux_mod-loader_i386_linux.o loader/=20=

i386/linux.c
loader/i386/linux.c: In function =91grub_linux_boot=92:
loader/i386/linux.c:546: error: can't find a register in class =91BREG=92 =
=20
while reloading =91asm=92
loader/i386/linux.c:542: error: =91asm=92 operand has impossible =
constraints
loader/i386/linux.c:543: error: =91asm=92 operand has impossible =
constraints
loader/i386/linux.c:546: error: =91asm=92 operand has impossible =
constraints
make: *** [linux_mod-loader_i386_linux.o] Error 1


Regards,
Yves Blusseau=

--Apple-Mail-8-974060717
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIGSTCCAwIw
ggJroAMCAQICEAMAOQUZKD6tTRh30DfkC/0wDQYJKoZIhvcNAQEFBQAwYjELMAkGA1UEBhMCWkEx
JTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQ
ZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBMB4XDTA5MDQxNDEzMzA0NloXDTEwMDQxNDEzMzA0
NlowRDEfMB0GA1UEAxMWVGhhd3RlIEZyZWVtYWlsIE1lbWJlcjEhMB8GCSqGSIb3DQEJARYSYmx1
c3NlYXVAemV0YW0ub3JnMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAnHsh2NH/5qb2
4DH07hhK/dO+to+NYeISv+Bv09Jlwk2yVKfBGjBAsk/o0cGteMjrS+8XuxmhRavOkZRq05eg7jIx
j/goVYk77OAVpHwbrvGF50QZdToe7WosgzKmp0Kj1CRsxRETiCr37Z82EaHi7UriR7lh9sAcjdBL
BK/esI84BITMj1X0hwninr5z+aQJhxxK3LNzV5akLMTCHhjm3zbDfy23FdQd38zlZZF7BX8DLjMo
pYQHrMy0dW9jG3wK56+Y1KerpxFKaaF6Vbe7d3qw1T+L6p+MPLkSo+gMpXR9XsVonYLw+ci/Rye+
b48p1/BLd8dPFj8FzfyS9z4KuQIDAQABo1MwUTAPBgNVHQ8BAf8EBQMDB/mAMBEGCWCGSAGG+EIB
AQQEAwIFoDAdBgNVHREEFjAUgRJibHVzc2VhdUB6ZXRhbS5vcmcwDAYDVR0TAQH/BAIwADANBgkq
hkiG9w0BAQUFAAOBgQA0MvI4LNOjcHDzAEPfF/8lnh92rvTwF1kUFrKSVWRaZRNwGoVqnFf8xVZd
FbzslKj2pJnU1jBxHhnz1HxbmRXU0eUloZktCPfcKy+EMnQa5bvMMH3NaKdoAsj6fabJIqRMRs6k
r/4hnYY6V6U6fhjaz8UMueP4Ru/v6zncwMmfpTCCAz8wggKooAMCAQICAQ0wDQYJKoZIhvcNAQEF
BQAwgdExCzAJBgNVBAYTAlpBMRUwEwYDVQQIEwxXZXN0ZXJuIENhcGUxEjAQBgNVBAcTCUNhcGUg
VG93bjEaMBgGA1UEChMRVGhhd3RlIENvbnN1bHRpbmcxKDAmBgNVBAsTH0NlcnRpZmljYXRpb24g
U2VydmljZXMgRGl2aXNpb24xJDAiBgNVBAMTG1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBDQTEr
MCkGCSqGSIb3DQEJARYccGVyc29uYWwtZnJlZW1haWxAdGhhd3RlLmNvbTAeFw0wMzA3MTcwMDAw
MDBaFw0xMzA3MTYyMzU5NTlaMGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3Vs
dGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNzdWlu
ZyBDQTCBnzANBgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEAxKY8VXNV+065yplaHmjAdQRwnd/p/6Me
7L3N9VvyGna9fww6YfK/Uc4B1OVQCjDXAmNaLIkVcI7dyfArhVqqP3FWy688Cwfn8R+RNiQqE88r
1fOCdz0Dviv+uxg+B79AgAJk16emu59l0cUqVIUPSAR/p7bRPGEEQB5kGXJgt/sCAwEAAaOBlDCB
kTASBgNVHRMBAf8ECDAGAQH/AgEAMEMGA1UdHwQ8MDowOKA2oDSGMmh0dHA6Ly9jcmwudGhhd3Rl
LmNvbS9UaGF3dGVQZXJzb25hbEZyZWVtYWlsQ0EuY3JsMAsGA1UdDwQEAwIBBjApBgNVHREEIjAg
pB4wHDEaMBgGA1UEAxMRUHJpdmF0ZUxhYmVsMi0xMzgwDQYJKoZIhvcNAQEFBQADgYEASIzRUIPq
Cy7MDaNmrGcPf6+svsIXoUOWlJ1/TCG4+DYfqi2fNi/A9BxQIJNwPP2t4WFiw9k6GX6EsZkbAMUa
C4J0niVQlGLH2ydxVyWN3amcOY6MIE9lX5Xa9/eH1sYITq726jTlEBpbNU1341YheILcIRk13iSx
0x1G/11fZU8xggMQMIIDDAIBATB2MGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29u
c3VsdGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNz
dWluZyBDQQIQAwA5BRkoPq1NGHfQN+QL/TAJBgUrDgMCGgUAoIIBbzAYBgkqhkiG9w0BCQMxCwYJ
KoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0wOTA5MDMyMTAxMjRaMCMGCSqGSIb3DQEJBDEWBBT7
qEFpzj9xl/oxsfWDObRdY88vrTCBhQYJKwYBBAGCNxAEMXgwdjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6tTRh30DfkC/0wgYcGCyqGSIb3DQEJEAIL
MXigdjBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRk
LjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6t
TRh30DfkC/0wDQYJKoZIhvcNAQEBBQAEggEAgjH36w8ED+HDJyLE0uLAtCHpbXEuG0cG6zd96Iot
rGB6pqSZM/3mglcZdSFJNnBchPjLCmy4gctHAsj6xYYuFe5EZ4Rd75XaBMGwFQ494+90TUmpKYb2
YElF3oGcq+voLsB9xMBu6AAmtSBjYFV9nX5G1aDsHgdJkdSMUC+WFtb5lR2P2NMiH8tL55PF61lB
1E/GbhzKnZ+MXoEwQ+/t3zqHTgcEskXDuQn96Ov3/MXLz23bxakSKwnRb/G1YdrQ24r0lWIdbtD5
FoU8WHi1cD7C8IseqUyG86xUVD/9nJ1jc9eGvcjZeurxOKVfRmDooeV6/2G/p0AtUjd3p7+JTQAA
AAAAAA==

--Apple-Mail-8-974060717--


