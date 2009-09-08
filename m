Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ml4f4-0001rU-LI
	for mharc-grub-devel@gnu.org; Tue, 08 Sep 2009 13:39:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ml4f3-0001rF-52
	for grub-devel@gnu.org; Tue, 08 Sep 2009 13:39:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ml4ex-0001qn-Ma
	for grub-devel@gnu.org; Tue, 08 Sep 2009 13:39:19 -0400
Received: from [199.232.76.173] (port=34575 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ml4ex-0001qk-GT
	for grub-devel@gnu.org; Tue, 08 Sep 2009 13:39:15 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:57247)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1Ml4ew-0002Gl-Fu
	for grub-devel@gnu.org; Tue, 08 Sep 2009 13:39:15 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id A4EDB4C80E6
	for <grub-devel@gnu.org>; Tue,  8 Sep 2009 19:38:53 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id BFF924C8099
	for <grub-devel@gnu.org>; Tue,  8 Sep 2009 19:38:49 +0200 (CEST)
Message-Id: <3B3B9C3B-4E86-4FB1-B00F-E041E231E3C9@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090908144127.GA13674@thorin>
Content-Type: multipart/signed; boundary=Apple-Mail-6--753575132; micalg=sha1;
	protocol="application/pkcs7-signature"
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Tue, 8 Sep 2009 19:38:48 +0200
References: <d7ead6de0908281029g33910217r33ac9a10bd5f8d3b@mail.gmail.com>
	<A7A1EA35-A1C7-4E33-85F9-6D6B26DBA606@zetam.org>
	<20090901114643.GB25290@thorin>
	<d7ead6de0909031433n5029a7c4obebe520e71108536@mail.gmail.com>
	<20090904115930.GB6825@thorin>
	<a5d587fb0909050617l15e987a0n2d430d0ab2394cae@mail.gmail.com>
	<20090905203158.GB14485@thorin>
	<244FA39F-B89C-4233-8860-2EC26392A585@zetam.org>
	<20090906145456.GA3548@thorin>
	<BDF694BA-C88F-4D4B-BDCB-FF4D6BEBEFE2@zetam.org>
	<20090908144127.GA13674@thorin>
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
X-List-Received-Date: Tue, 08 Sep 2009 17:39:21 -0000


--Apple-Mail-6--753575132
Content-Type: text/plain;
	charset=ISO-8859-1;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: quoted-printable


Le 8 sept. 09 =E0 16:41, Robert Millan a =E9crit :

> On Sun, Sep 06, 2009 at 08:56:59PM +0200, Yves Blusseau wrote:
>>
>> Bad news grub not compiled on a GCC 4.4.1 from MacPorts:
>>
>> gcc-mp-4.4 -Iloader/i386 -I./loader/i386 -I. -I./include -I./=20
>> include -
>> Wall -W  -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes
>>       -Wundef -Wstrict-prototypes -g -Os -falign-jumps=3D1 -falign-=20=

>> loops=3D1
>> -falign-functions=3D1 -fno-dwarf2-cfi-asm -DAPPLE_CC=3D1 -m32
>> -fno-stack-protector -mno-stack-arg-probe -fno-builtin -mrtd -=20
>> mregparm=3D3
>> -m32 -MD -c -o linux_mod-loader_i386_linux.o loader/i386/linux.c
>> 20:16loader/i386/linux.c: In function 'grub_linux_boot':
>> 20:16loader/i386/linux.c:546: error: can't find a register in class
>> 'BREG' while reloading 'asm'
>> 20:16loader/i386/linux.c:546: error: 'asm' operand has impossible
>> constraints
>> 20:16make: * [linux_mod-loader_i386_linux.o] Error 1
>>
>> MacPorts don't use specific patch to build gcc so i think the =20
>> behavior
>> is coded somewhere in the gcc source code.
>
> I guess that's the implicit -fPIC you mentioned on IRC?
>
> Does -fno-PIC help?

Yes with -fno-PIC grub compile with gcc-mp-4.4 but do not generate a =20
good boot.img and/or core.img:

=
http://gandalf.zetam.org/dropzone/Screenshot%202009-09-08%2019h%2037m%2007=
s.png

Regards,
Yves Blusseau=

--Apple-Mail-6--753575132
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
KoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0wOTA5MDgxNzM4NDhaMCMGCSqGSIb3DQEJBDEWBBSw
fOtP/x1Vi7tBltMEDzsQ3+8DMjCBhQYJKwYBBAGCNxAEMXgwdjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6tTRh30DfkC/0wgYcGCyqGSIb3DQEJEAIL
MXigdjBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRk
LjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6t
TRh30DfkC/0wDQYJKoZIhvcNAQEBBQAEggEAhSQ0y41HLlyN0Wd+uQ8IvF8NMlWMtpnaXRDFwZRI
hpoklPuBaGucvqqzSeLOpuNbxhVDK0fGE5/ZZmmBYN/L/gE12iWd076FJDsbYlaOHuZixmMvLT80
E4v1l/gr9VaoeTRssZMfpkgCCI8tvlgW4ZJ8Xa6Korc8MABhyxOLVO/Z32rgeUCbKBtw/GohCznI
euiiVc6coX+vWqjfQbmODcnHsrKZendo6AAi/cEpzHXJ3eON+fzI6QrTH7liW8eKsxVhP4+apHbH
Shf5uI6ZNltj9x8ynTIrPBph9YLHFJ4nd/kJ8TmosPiv3aJltEjxxS/7GvfZQBoIFhqCq38GwAAA
AAAAAA==

--Apple-Mail-6--753575132--


