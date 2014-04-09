Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXqQZ-0001qQ-P1
	for mharc-grub-devel@gnu.org; Wed, 09 Apr 2014 07:12:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58531)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXqQO-0001PU-7s
	for grub-devel@gnu.org; Wed, 09 Apr 2014 07:12:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXqQF-0003w4-6d
	for grub-devel@gnu.org; Wed, 09 Apr 2014 07:12:12 -0400
Received: from smtp5-g21.free.fr ([2a01:e0c:1:1599::14]:41918)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXqQE-0003oe-F0
	for grub-devel@gnu.org; Wed, 09 Apr 2014 07:12:03 -0400
Received: from [10.43.245.77] (unknown [78.250.194.20])
	by smtp5-g21.free.fr (Postfix) with ESMTPS id 9925CD480FB
	for <grub-devel@gnu.org>; Wed,  9 Apr 2014 13:11:56 +0200 (CEST)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_2E35F16D-A402-4CB9-B3D9-06993AEB43C2";
	protocol="application/pkcs7-signature"; micalg=sha1
Message-Id: <FFF7D58D-DC50-4427-B47A-DE469974C3C2@zetam.org>
Mime-Version: 1.0 (Mac OS X Mail 7.2 \(1874\))
Subject: Re: Patch to compile grub2 with Apple compiler
Date: Wed, 9 Apr 2014 13:11:48 +0200
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
	<534301C7.9060306@gmail.com>
	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>
	<CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
X-Mailer: Apple Mail (2.1874)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:e0c:1:1599::14
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Apr 2014 11:12:21 -0000


--Apple-Mail=_2E35F16D-A402-4CB9-B3D9-06993AEB43C2
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_1B3E6277-981C-4515-85DD-E356193DD553"


--Apple-Mail=_1B3E6277-981C-4515-85DD-E356193DD553
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii

Is this patch ok ?
Is yes can i commit it ?


--Apple-Mail=_1B3E6277-981C-4515-85DD-E356193DD553
Content-Disposition: attachment;
	filename=declare-__bzero-apple-compiler.patch
Content-Type: application/octet-stream;
	name="declare-__bzero-apple-compiler.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=200063794d12a320e2bec4fd65af37d26ebd80c2e0=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Yves=20Blusseau=20<blusseau@zetam.org>=0ADate:=20=
Tue,=208=20Apr=202014=2023:47:12=20+0200=0ASubject:=20[PATCH]=20*=20=
grub-core/kern/misc.c:=20Declare=20__bzero=20function=20for=0A=20=
GRUB_UTIL=20and=20=20=20apple=20compilers.=0A=0A---=0A=20ChangeLog=20=20=20=
=20=20=20=20=20=20=20=20=20=20|=205=20+++++=0A=20grub-core/kern/misc.c=20=
|=203=20+++=0A=202=20files=20changed,=208=20insertions(+)=0A=0Adiff=20=
--git=20a/ChangeLog=20b/ChangeLog=0Aindex=2011de908..81f3d46=20100644=0A=
---=20a/ChangeLog=0A+++=20b/ChangeLog=0A@@=20-1,3=20+1,8=20@@=0A=
+2014-04-09=20=20Yves=20Blusseau=20=20<blusseau@zetam.org>=0A+=0A+=09*=20=
grub-core/kern/misc.c:=20Declare=20__bzero=20function=20for=20GRUB_UTIL=20=
and=0A+=09apple=20compilers.=0A+=0A=202014-04-06=20=20Vladimir=20=
Serbinenko=20=20<phcoder@gmail.com>=0A=20=0A=20=09*=20=
grub-core/lib/syslinux_parse.c:=20Fix=20timeout=20quoting.=0Adiff=20=
--git=20a/grub-core/kern/misc.c=20b/grub-core/kern/misc.c=0Aindex=20=
54db2e1..c5c815d=20100644=0A---=20a/grub-core/kern/misc.c=0A+++=20=
b/grub-core/kern/misc.c=0A@@=20-542,6=20+542,9=20@@=20memset=20(void=20=
*s,=20int=20c,=20grub_size_t=20n)=0A=20=20=20return=20grub_memset=20(s,=20=
c,=20n);=0A=20}=0A=20=0A+#endif=0A+=0A+#if=20!defined(GRUB_UTIL)=20&&=20=
defined(__APPLE__)=0A=20void=20GRUB_BUILTIN_ATTR=0A=20__bzero=20(void=20=
*s,=20grub_size_t=20n)=0A=20{=0A--=20=0A1.8.5.3=0A=0A=

--Apple-Mail=_1B3E6277-981C-4515-85DD-E356193DD553
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii



Regards,
Yves


--Apple-Mail=_1B3E6277-981C-4515-85DD-E356193DD553--

--Apple-Mail=_2E35F16D-A402-4CB9-B3D9-06993AEB43C2
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIHsDCCA70w
ggKloAMCAQICAQEwCwYJKoZIhvcNAQELMIGRMRwwGgYDVQQDDBNBQyBkZSBZdmVzIEJsdXNzZWF1
MRYwFAYDVQQKDA1ZdmVzIEJsdXNzZWF1MRgwFgYDVQQIDA9BbHBlcyBNYXJpdGltZXMxCzAJBgNV
BAYTAkZSMQ8wDQYDVQQHDAZHcmFzc2UxITAfBgkqhkiG9w0BCQEWEmJsdXNzZWF1QHpldGFtLm9y
ZzAeFw0xMjA0MTQxNzAwNDdaFw0zMjA0MDkxNzAwNDdaMIGRMRwwGgYDVQQDDBNBQyBkZSBZdmVz
IEJsdXNzZWF1MRYwFAYDVQQKDA1ZdmVzIEJsdXNzZWF1MRgwFgYDVQQIDA9BbHBlcyBNYXJpdGlt
ZXMxCzAJBgNVBAYTAkZSMQ8wDQYDVQQHDAZHcmFzc2UxITAfBgkqhkiG9w0BCQEWEmJsdXNzZWF1
QHpldGFtLm9yZzCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAM5OHsuHJcXOtVZ6s0ox
kducZVTZWJswu0hPujHv8zDIX6vPo/+TIN2UR7MYyfjD0a1qIennHkc7NxPYyOq/dlYoetrMl0KY
WIbmuUwla2fLWrAGe03g19HdMkQ0xt3NRWNexJQjWpvfW/tfKbToiCv0Kfv8Uf7yilf1gq6xALO6
JRrSz4K0end9q4hcJXxhl9VG6+BOpVUQL2h3NZMjFzlxtPYtE1DCtvyPp+/axV/WBu89qeiFag0A
9/BTsTtTtozujNqLQj8cZ01ISUwD8u0yalfJrIPhbYmgHplyb/elxPXydNwcfVH9SnZPGgvZ9xjO
9jtTKEeQ1GowM36GLg0CAwEAAaMgMB4wDwYDVR0TAQH/BAUwAwEB/zALBgNVHQ8EBAMCAcYwDQYJ
KoZIhvcNAQELBQADggEBACHv2TFb0kHhLdkh5yDddzWgVupvM+xwDgNFFvBkwbgBK143BnPNsfp2
Vm+ydgwJAkMLsvVUvrbdlbvvRIqmbTCS5SHCk5k20C0ZjWWKBTsBasvl5NuUxXleehBG1b68Lre9
xgQRFWoccVGyMLAeDWeIi35vur1pe/nHySsyX1+XWf3ymEEPcsKKJsrqYaSbNciwTkqGstGsqryx
goOM5kFY+AvHHYREm9LCZTXdbiAARJXyoavbtNlrQk9FlhYXn/wO5hljt2OiZi+YmE/bWeNJCejk
Kper0dKFYDOHm5kjXVwkJy8FBSwrAkdHQMq+tJZydny42MWK9ih3x/4VPEowggPrMIIDVKADAgEC
AgEAMA0GCSqGSIb3DQEBBAUAMIGwMQswCQYDVQQGEwJGUjEPMA0GA1UECBMGRnJhbmNlMQ0wCwYD
VQQHEwRDQUVOMRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAnBgNVBAsTIFVGUiBkZXMg
U2NpZW5jZXMgUGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJMVVNTRUFVMSEwHwYJKoZI
hvcNAQkBFhJibHVzc2VhdUB6ZXRhbS5vcmcwHhcNMTAwODI2MTEwMjI1WhcNMzAwODIxMTEwMjI1
WjCBsDELMAkGA1UEBhMCRlIxDzANBgNVBAgTBkZyYW5jZTENMAsGA1UEBxMEQ0FFTjEbMBkGA1UE
ChQSVW5pdmVyc2l06SBkZSBDQUVOMSkwJwYDVQQLEyBVRlIgZGVzIFNjaWVuY2VzIFBoYXJtYWNl
dXRpcXVlczEWMBQGA1UEAxMNWXZlcyBCTFVTU0VBVTEhMB8GCSqGSIb3DQEJARYSYmx1c3NlYXVA
emV0YW0ub3JnMIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCpluwCs2IzMHxenQb0eKp+WNDc
JdsUtLvC+RApI+Aj8TrjaV8VsWTh8oPNpGwYQ3gCevAmUsUjBjM33whmJ52yDObG0B18+Ok5wzAd
lo1B1nwV+eNWSxEF9QIlhQ+Js3eJEXItL/9feKVq+oy5ecMmYcRZSQEhfBtrMei85fGwcwIDAQAB
o4IBETCCAQ0wHQYDVR0OBBYEFCbWu4Kdfow9aWoJCK1gOctzbHEbMIHdBgNVHSMEgdUwgdKAFCbW
u4Kdfow9aWoJCK1gOctzbHEboYG2pIGzMIGwMQswCQYDVQQGEwJGUjEPMA0GA1UECBMGRnJhbmNl
MQ0wCwYDVQQHEwRDQUVOMRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAnBgNVBAsTIFVG
UiBkZXMgU2NpZW5jZXMgUGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJMVVNTRUFVMSEw
HwYJKoZIhvcNAQkBFhJibHVzc2VhdUB6ZXRhbS5vcmeCAQAwDAYDVR0TBAUwAwEB/zANBgkqhkiG
9w0BAQQFAAOBgQBqJNxrClw5+hu2AB6DfscLXy+y9hHdrg+6GNd/6vt/ngKMdQxbUJa+UQpkiRdK
JBpjOCRkNNaPuyglxsESDFXQ7DdTs6i9+z+fzEewLbtskoEOCBqxyP2JwV8tkdwvlSnqy7hz7l2C
w6bsJB6ffJ8bY7+u1nniGRHiGvJCiRmKNTGCA7YwggOyAgEBMIGXMIGRMRwwGgYDVQQDDBNBQyBk
ZSBZdmVzIEJsdXNzZWF1MRYwFAYDVQQKDA1ZdmVzIEJsdXNzZWF1MRgwFgYDVQQIDA9BbHBlcyBN
YXJpdGltZXMxCzAJBgNVBAYTAkZSMQ8wDQYDVQQHDAZHcmFzc2UxITAfBgkqhkiG9w0BCQEWEmJs
dXNzZWF1QHpldGFtLm9yZwIBATAJBgUrDgMCGgUAoIIB8zAYBgkqhkiG9w0BCQMxCwYJKoZIhvcN
AQcBMBwGCSqGSIb3DQEJBTEPFw0xNDA0MDkxMTExNDlaMCMGCSqGSIb3DQEJBDEWBBQNZCXGwtRY
EeDaZ4GSXGISKMxx4zCBxwYJKwYBBAGCNxAEMYG5MIG2MIGwMQswCQYDVQQGEwJGUjEPMA0GA1UE
CBMGRnJhbmNlMQ0wCwYDVQQHEwRDQUVOMRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAn
BgNVBAsTIFVGUiBkZXMgU2NpZW5jZXMgUGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJM
VVNTRUFVMSEwHwYJKoZIhvcNAQkBFhJibHVzc2VhdUB6ZXRhbS5vcmcCAQAwgckGCyqGSIb3DQEJ
EAILMYG5oIG2MIGwMQswCQYDVQQGEwJGUjEPMA0GA1UECBMGRnJhbmNlMQ0wCwYDVQQHEwRDQUVO
MRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAnBgNVBAsTIFVGUiBkZXMgU2NpZW5jZXMg
UGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJMVVNTRUFVMSEwHwYJKoZIhvcNAQkBFhJi
bHVzc2VhdUB6ZXRhbS5vcmcCAQAwDQYJKoZIhvcNAQEBBQAEggEArQP03qfRi2pnFMy7wlfiNlrj
SmVnqUdPEHZm+CQ8+FpmTiCRrbxxXRc6SPT058QxJynIgToMnZ+C/rbKkgv4CLNaoLoGH9hELEMt
I0l3lEoRWOoK8ahApCPMrnqEAhRhqTbG9eV1yOevjuofK9HSvZvGJELTKkZm+YpejCc8kNYhxys9
VYkcDS0wIZmcsNdCwLYHa+rIXMyMxkXFPqgdkvzf4GyO4yG1T3TOqJ+TsW0I2gWcqfisxpY4a3sC
LPizCoayYAKTsrbd11yRd0/9Un/qCSyh6klrDayTYFLb37yPCU4euHKu74iW05QaKkHwppZa9F5W
t/hhfzIo4MakmgAAAAAAAA==

--Apple-Mail=_2E35F16D-A402-4CB9-B3D9-06993AEB43C2--

