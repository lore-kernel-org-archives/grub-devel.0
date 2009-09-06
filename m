Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkMvb-0003Bw-4R
	for mharc-grub-devel@gnu.org; Sun, 06 Sep 2009 14:57:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkMvY-00039p-N3
	for grub-devel@gnu.org; Sun, 06 Sep 2009 14:57:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkMvU-00036K-Cd
	for grub-devel@gnu.org; Sun, 06 Sep 2009 14:57:28 -0400
Received: from [199.232.76.173] (port=42199 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkMvU-00036G-1g
	for grub-devel@gnu.org; Sun, 06 Sep 2009 14:57:24 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:47980)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MkMvT-0002vI-4i
	for grub-devel@gnu.org; Sun, 06 Sep 2009 14:57:23 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id DDC504C81A6
	for <grub-devel@gnu.org>; Sun,  6 Sep 2009 20:57:19 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 387DA4C8035
	for <grub-devel@gnu.org>; Sun,  6 Sep 2009 20:57:16 +0200 (CEST)
Message-Id: <BDF694BA-C88F-4D4B-BDCB-FF4D6BEBEFE2@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090906145456.GA3548@thorin>
Content-Type: multipart/signed; boundary=Apple-Mail-4--921683987; micalg=sha1;
	protocol="application/pkcs7-signature"
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sun, 6 Sep 2009 20:56:59 +0200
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
X-List-Received-Date: Sun, 06 Sep 2009 18:57:29 -0000


--Apple-Mail-4--921683987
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

Bad news grub not compiled on a GCC 4.4.1 from MacPorts:

gcc-mp-4.4 -Iloader/i386 -I./loader/i386 -I. -I./include -I./include -=20=

Wall -W  -Wall -W -Wshadow -Wpointer-arith -Wmissing-=20
prototypes                  -Wundef -Wstrict-prototypes -g -Os -falign-=20=

jumps=3D1 -falign-loops=3D1 -falign-functions=3D1 -fno-dwarf2-cfi-asm -=20=

DAPPLE_CC=3D1 -m32 -fno-stack-protector -mno-stack-arg-probe -fno-=20
builtin -mrtd -mregparm=3D3 -m32 -MD -c -o linux_mod-loader_i386_linux.o =
=20
loader/i386/linux.c
20:16loader/i386/linux.c: In function 'grub_linux_boot':
20:16loader/i386/linux.c:546: error: can't find a register in class =20
'BREG' while reloading 'asm'
20:16loader/i386/linux.c:546: error: 'asm' operand has impossible =20
constraints
20:16make: * [linux_mod-loader_i386_linux.o] Error 1

MacPorts don't use specific patch to build gcc so i think the behavior =20=

is coded somewhere in the gcc source code.

Regards,
Yves Blusseau=

--Apple-Mail-4--921683987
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
KoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0wOTA5MDYxODU2NjBaMCMGCSqGSIb3DQEJBDEWBBR5
jO8ZHPlQk/pGRMAVsqsWJs3IpTCBhQYJKwYBBAGCNxAEMXgwdjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6tTRh30DfkC/0wgYcGCyqGSIb3DQEJEAIL
MXigdjBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRk
LjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6t
TRh30DfkC/0wDQYJKoZIhvcNAQEBBQAEggEAO4kZrOKiufRRY3qAnNOpiRkkeu3L1YTivLV/yilJ
Imie5+dCi1i9X6dAUdwmles/d9lpxso64md1oGVRd3lcadqDA5KM5gJXsm9ycS5ymQT/BsGhSrSa
U809stolpQkXM4StThh1mai92+XlNgcczdaeN0GyHnE0Mh4+zsj6MVf1SHB0/jmML7a5OWzi1hkV
itYs1no0Y7aBkbqBE0lV7grdSNJzW8SambgBKznMnq/Z+3cTz1A6ffeFNLNhlmsMHcSUkmIJHPsI
J5aDKcOf4sND/E72nFOcfBPiwYeI8jze7N2AxepfOtrTVTIZgxsHM2IcU4tAutRdUJdY0KMrcAAA
AAAAAA==

--Apple-Mail-4--921683987--


