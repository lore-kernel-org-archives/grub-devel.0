Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkKdv-00048F-8w
	for mharc-grub-devel@gnu.org; Sun, 06 Sep 2009 12:31:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkKds-00047c-Ps
	for grub-devel@gnu.org; Sun, 06 Sep 2009 12:31:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkKdo-00046t-9z
	for grub-devel@gnu.org; Sun, 06 Sep 2009 12:31:04 -0400
Received: from [199.232.76.173] (port=43359 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkKdo-00046q-2J
	for grub-devel@gnu.org; Sun, 06 Sep 2009 12:31:00 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:53757)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MkKdn-0001iQ-33
	for grub-devel@gnu.org; Sun, 06 Sep 2009 12:30:59 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 3D62F4C8171
	for <grub-devel@gnu.org>; Sun,  6 Sep 2009 18:30:52 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 825364C8085
	for <grub-devel@gnu.org>; Sun,  6 Sep 2009 18:30:49 +0200 (CEST)
Message-Id: <65041725-91A5-453A-A4B9-7D617F3C5FB6@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090906145456.GA3548@thorin>
Content-Type: multipart/signed; boundary=Apple-Mail-1--930456251; micalg=sha1;
	protocol="application/pkcs7-signature"
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sun, 6 Sep 2009 18:30:50 +0200
References: <20090810114103.GG9344@thorin>
	<d7ead6de0908221100r6d51bf63pff37697b5763c5e4@mail.gmail.com>
	<d7ead6de0908281029g33910217r33ac9a10bd5f8d3b@mail.gmail.com>
	<A7A1EA35-A1C7-4E33-85F9-6D6B26DBA606@zetam.org>
	<20090901114643.GB25290@thorin>
	<d7ead6de0909031433n5029a7c4obebe520e71108536@mail.gmail.com>
	<20090904115930.GB6825@thorin>
	<a5d587fb0909050617l15e987a0n2d430d0ab2394cae@mail.gmail.com>
	<20090905203158.GB14485@thorin>
	<244FA39F-B89C-4233-8860-2EC26392A585@zetam.org>
	<20090906145456.GA3548@thorin>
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
X-List-Received-Date: Sun, 06 Sep 2009 16:31:05 -0000


--Apple-Mail-1--930456251
Content-Type: text/plain;
	charset=ISO-8859-1;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: quoted-printable


Le 6 sept. 09 =E0 16:54, Robert Millan a =E9crit :

> On Sun, Sep 06, 2009 at 06:55:41AM +0200, Yves Blusseau wrote:
>>
>> Le 5 sept. 09 =E0 22:31, Robert Millan a =E9crit :
>>
>>> On Sat, Sep 05, 2009 at 03:17:58PM +0200, Michal Suchanek wrote:
>>>>
>>>> Still the time and space required to build GCC is much larger than
>>>> that required for building grub. The OS X platform is somewhat =20
>>>> exotic
>>>> because it uses different object format and non-gnu linker so it is
>>>> more likely there will be issues with building GCC. Since the =20
>>>> time I
>>>> tried GCC is no longer self-containded but relies on additional
>>>> libraries that have to be installed separately so the user has to
>>>> compile several interdependent packages from source which certainly
>>>> requires more planning than just building a single package.
>>>
>>> Is there no simple mechanism for installing software on MacOS ?  =20
>>> E.g.
>>> on
>>> Debian one would just use apt-get.  I heard about the Fink project,
>>> although I haven't used it myself.
>>
>> On MacOS you can install external program by compiling it with =20
>> software
>> like Fink or MacPorts (http://www.macports.org/)
>
> I see that "gcc44" is listed there (as well as "apple-gcc42" for =20
> Apple's
> version which we're already "aquainted" with).
>
> So I take it that we can direct MacOS users to this repository, and =20=

> they
> would be able to install a working GCC from it?

Look at my previous post:

I have tried to compil with a mac port of gcc 4.4 but configure report =20=

an error (about the linker):

checking whether target compiler is working... no
configure: error: cannot compile for the target

and if i look into the config.log it's because it use the default =20
apple linker tool witch don't recognize some arguments:

configure:5882: gcc-mp-4.4 -o conftest -Wall -W -Wshadow -Wpointer-=20
arith -Wmissing-prototypes  -Wundef -Wstrict-prototypes -g -Os -falign-=20=

jumps=3D1 -falign-loops=3D1 -falign-functions=3D1 -fno-dwarf2-cfi-asm =
-m32 -=20
fno-stack-protector -mno-stack-arg-probe -nostdlib -Wl,--=20
defsym,___main=3D0x8100   -m32 conftest.c  >&5
ld: unknown option: --defsym
collect2: ld returned 1 exit status


Regards,
Yves Blusseau=

--Apple-Mail-1--930456251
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
KoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0wOTA5MDYxNjMwNTFaMCMGCSqGSIb3DQEJBDEWBBRT
Odwg0x1Z9riQFf6F6G503TRl6TCBhQYJKwYBBAGCNxAEMXgwdjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6tTRh30DfkC/0wgYcGCyqGSIb3DQEJEAIL
MXigdjBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRk
LjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6t
TRh30DfkC/0wDQYJKoZIhvcNAQEBBQAEggEASP5pAMLJkCnSKWVhCB3XtUmyaiXhRPUyA+fkdTXT
JyS9NlgWLWQDB46mf/dU1iANj4BHkSyJE9N8DX2j77dwuShJ1TF8SqFsWFxXF8VJ6vc30L347V7M
o6zh4gkLuUemPpG6NzAdSiNxo7GaTkfEpyEBA/CAt5eCLe+W73+g0cvhIvuFwkvIA0saFhmj0MMq
NoL4AokBoIviM5iMGJ9r7YGTvndzgb5GIQsBhX1PLJpBKkHirbMrLf/7w+FzoxEyaCAMsHRDEPSV
R9n1f0UdKHDGYfEr4oKkrGdlKgDOACVqPDQRHsFBbleFm5pgNiYMCb+NyYSbARWXWDSk+fwQFAAA
AAAAAA==

--Apple-Mail-1--930456251--


