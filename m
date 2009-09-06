Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkLlB-0005hJ-Kp
	for mharc-grub-devel@gnu.org; Sun, 06 Sep 2009 13:42:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkLlA-0005h0-Dd
	for grub-devel@gnu.org; Sun, 06 Sep 2009 13:42:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkLl6-0005gb-Ts
	for grub-devel@gnu.org; Sun, 06 Sep 2009 13:42:40 -0400
Received: from [199.232.76.173] (port=57575 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkLl6-0005gY-Pq
	for grub-devel@gnu.org; Sun, 06 Sep 2009 13:42:36 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:49017)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MkLl6-0005mQ-0G
	for grub-devel@gnu.org; Sun, 06 Sep 2009 13:42:36 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id D6C984C818E
	for <grub-devel@gnu.org>; Sun,  6 Sep 2009 19:42:32 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 5EE484C80EB
	for <grub-devel@gnu.org>; Sun,  6 Sep 2009 19:42:29 +0200 (CEST)
Message-Id: <5D1174A4-C204-4B2B-851E-1FA70E2FCB61@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4AA3D2C6.5040007@duboucher.eu>
Content-Type: multipart/signed; boundary=Apple-Mail-2--926155832; micalg=sha1;
	protocol="application/pkcs7-signature"
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sun, 6 Sep 2009 19:42:30 +0200
References: <4A9EA1E4.30909@zetam.org>	<E03A4F8E-2629-45B3-9903-178FEBA1B575@zetam.org>
	<20090906145733.GB3548@thorin> <4AA3D2C6.5040007@duboucher.eu>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Change clean rules to properly remove files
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
X-List-Received-Date: Sun, 06 Sep 2009 17:42:40 -0000


--Apple-Mail-2--926155832
Content-Type: text/plain;
	charset=ISO-8859-1;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: quoted-printable


Le 6 sept. 09 =E0 17:18, Duboucher Thomas a =E9crit :

> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> Robert Millan a =E9crit :
>> On Sun, Sep 06, 2009 at 02:19:54PM +0200, Yves Blusseau wrote:
>>> Is it ok to commit ?
>>
>> Please wait a few more days.  It's doubtful that anyone would be =20
>> interested
>> (and capable) of reviewing ruby code, but it's still worth a try.
>>
>> If noone objects, you can commit this.
>>
>
> 	I don't know if someone encountered the same issue yet, but, =
when =20
> doing
> a 'make clean', 'rm' returned the error that it can't handle too much
> files at a time.

This it what the patch fix.

Regards,
Yves Blusseau=

--Apple-Mail-2--926155832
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
KoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0wOTA5MDYxNzQyMzFaMCMGCSqGSIb3DQEJBDEWBBSg
BhTj7tuIwHqZ0e4qakJrfGKOWjCBhQYJKwYBBAGCNxAEMXgwdjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6tTRh30DfkC/0wgYcGCyqGSIb3DQEJEAIL
MXigdjBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRk
LjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6t
TRh30DfkC/0wDQYJKoZIhvcNAQEBBQAEggEAB7ZUDtuBSElKyaCeNPCzaaXq4xut4ceru+gqdyhG
0dzQqSEIrwc+u/JhaHi5yuaGHIkfLeNazVBXD4de+1PwrwpaCTyzSsp6UPKPUsB4psM6J6KAn9XS
vMPXsZghXxFhmZGAthXQVfURxmvoKWh8HgQ6y0CYpXuBH5bpnDnHIeMVt6P3VMjjgJtui3ABUUPL
qcyO5kiskT2G2WTwn4jUimQhiITt234+g4TgIdPI/P/UEB+m3XB6flWKPrV5zS1nB3cUzLjKirYC
9jHK3Tu2nPA3hSusz6aS5lpsPLEzzTKm0/JDRRnFoZs8ZXZikqDE5Vh5Y1XZhkpRbs4Dw2iUXgAA
AAAAAA==

--Apple-Mail-2--926155832--


