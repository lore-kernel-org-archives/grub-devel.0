Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WX7cK-0005nl-Vz
	for mharc-grub-devel@gnu.org; Mon, 07 Apr 2014 07:21:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WX7cA-0005bf-JG
	for grub-devel@gnu.org; Mon, 07 Apr 2014 07:21:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WX7bz-0003kO-NQ
	for grub-devel@gnu.org; Mon, 07 Apr 2014 07:21:22 -0400
Received: from smtp4-g21.free.fr ([2a01:e0c:1:1599::13]:53358)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WX7bz-0003jd-0p
	for grub-devel@gnu.org; Mon, 07 Apr 2014 07:21:11 -0400
Received: from [10.43.178.124] (unknown [78.250.198.12])
	by smtp4-g21.free.fr (Postfix) with ESMTPS id 12B0A4C801A
	for <grub-devel@gnu.org>; Mon,  7 Apr 2014 13:21:03 +0200 (CEST)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_8B1BCCAC-999A-45AF-A4B4-0D4D13BD70E5";
	protocol="application/pkcs7-signature"; micalg=sha1
Subject: Patch to compile grub2 with Apple compiler
Message-Id: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
Date: Mon, 7 Apr 2014 13:21:02 +0200
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 7.2 \(1874\))
X-Mailer: Apple Mail (2.1874)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:e0c:1:1599::13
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
X-List-Received-Date: Mon, 07 Apr 2014 11:21:31 -0000


--Apple-Mail=_8B1BCCAC-999A-45AF-A4B4-0D4D13BD70E5
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_DEBF8915-9EEC-4D3F-B6D5-0FFF8BBD1910"


--Apple-Mail=_DEBF8915-9EEC-4D3F-B6D5-0FFF8BBD1910
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii

Hi,

this is a patch to allow compilation of grub2 with Apple Compiler


--Apple-Mail=_DEBF8915-9EEC-4D3F-B6D5-0FFF8BBD1910
Content-Disposition: attachment;
	filename=apple__bzero-declaration.patch
Content-Type: application/octet-stream;
	name="apple__bzero-declaration.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=207b8124e3a38c270c1cbe32ee0f231395f71c44a6=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Yves=20Blusseau=20<blusseau@zetam.org>=0ADate:=20=
Mon,=207=20Apr=202014=2013:13:00=20+0200=0ASubject:=20[PATCH]=20*=20=
include/grub/misc.h:=20add=20__bzero=20declaration=20for=0A=20=
compilation=20on=20Apple=20compiler=0A=0A---=0A=20include/grub/misc.h=20=
|=203=20+--=0A=201=20file=20changed,=201=20insertion(+),=202=20=
deletions(-)=0A=0Adiff=20--git=20a/include/grub/misc.h=20=
b/include/grub/misc.h=0Aindex=20c6cd456..f52ff28=20100644=0A---=20=
a/include/grub/misc.h=0A+++=20b/include/grub/misc.h=0A@@=20-91,13=20=
+91,12=20@@=20int=20GRUB_BUILTIN_ATTR=20EXPORT_FUNC(memcmp)=20(const=20=
void=20*s1,=20const=20void=20*s2,=20grub_=0A=20void=20*GRUB_BUILTIN_ATTR=20=
EXPORT_FUNC(memmove)=20(void=20*dest,=20const=20void=20*src,=20=
grub_size_t=20n);=0A=20void=20*GRUB_BUILTIN_ATTR=20EXPORT_FUNC(memcpy)=20=
(void=20*dest,=20const=20void=20*src,=20grub_size_t=20n);=0A=20void=20=
*GRUB_BUILTIN_ATTR=20EXPORT_FUNC(memset)=20(void=20*s,=20int=20c,=20=
grub_size_t=20n);=0A+#endif=0A=20=0A=20#ifdef=20__APPLE__=0A=20void=20=
GRUB_BUILTIN_ATTR=20EXPORT_FUNC=20(__bzero)=20(void=20*s,=20grub_size_t=20=
n);=0A=20#endif=0A=20=0A-#endif=0A-=0A=20int=20EXPORT_FUNC(grub_memcmp)=20=
(const=20void=20*s1,=20const=20void=20*s2,=20grub_size_t=20n);=0A=20int=20=
EXPORT_FUNC(grub_strcmp)=20(const=20char=20*s1,=20const=20char=20*s2);=0A=
=20int=20EXPORT_FUNC(grub_strncmp)=20(const=20char=20*s1,=20const=20char=20=
*s2,=20grub_size_t=20n);=0A--=20=0A1.8.5.3=0A=0A=

--Apple-Mail=_DEBF8915-9EEC-4D3F-B6D5-0FFF8BBD1910
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii



Regards,
Yves Blusseau
--Apple-Mail=_DEBF8915-9EEC-4D3F-B6D5-0FFF8BBD1910--

--Apple-Mail=_8B1BCCAC-999A-45AF-A4B4-0D4D13BD70E5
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
AQcBMBwGCSqGSIb3DQEJBTEPFw0xNDA0MDcxMTIxMDJaMCMGCSqGSIb3DQEJBDEWBBQZVNs/i27i
JCANJnYAQkOV1t20QzCBxwYJKwYBBAGCNxAEMYG5MIG2MIGwMQswCQYDVQQGEwJGUjEPMA0GA1UE
CBMGRnJhbmNlMQ0wCwYDVQQHEwRDQUVOMRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAn
BgNVBAsTIFVGUiBkZXMgU2NpZW5jZXMgUGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJM
VVNTRUFVMSEwHwYJKoZIhvcNAQkBFhJibHVzc2VhdUB6ZXRhbS5vcmcCAQAwgckGCyqGSIb3DQEJ
EAILMYG5oIG2MIGwMQswCQYDVQQGEwJGUjEPMA0GA1UECBMGRnJhbmNlMQ0wCwYDVQQHEwRDQUVO
MRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAnBgNVBAsTIFVGUiBkZXMgU2NpZW5jZXMg
UGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJMVVNTRUFVMSEwHwYJKoZIhvcNAQkBFhJi
bHVzc2VhdUB6ZXRhbS5vcmcCAQAwDQYJKoZIhvcNAQEBBQAEggEAtu5TIX33kaIgY9bDUHZORWc0
eRlkP56PQg7ERbhk+kGJ4WsRFy24yuukDvxiLIgcUDtSJZ31rtjps+gLN7DoMLEMD2QnkeXxBapg
kLT+KUYEVrFnUC/CnNertksnQZsTghBYYyFwuW5AXmUHGkvx+Q/RVxb223JyuyPfyX2iN3UowErP
OYDS7gd+EONUF1/6d/lMZGYOQDvY3eWD48FlXf/ro5xpFXjB7BCY6la2kaVdVO5z3EBDwkXRCtfK
0fHkCOGn9bnb0EOfW3uqEtmv6+8yrfX7IWB6MJyTg96xpk0VtHb3WooBXnBkEWUtaAehWSfknFCx
DB4BEjEkYJfRMgAAAAAAAA==

--Apple-Mail=_8B1BCCAC-999A-45AF-A4B4-0D4D13BD70E5--

