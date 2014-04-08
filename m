Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXRnx-000836-1U
	for mharc-grub-devel@gnu.org; Tue, 08 Apr 2014 04:54:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39704)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXRnp-0007um-Kr
	for grub-devel@gnu.org; Tue, 08 Apr 2014 04:54:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXRnk-0007BO-Rk
	for grub-devel@gnu.org; Tue, 08 Apr 2014 04:54:45 -0400
Received: from smtp4-g21.free.fr ([2a01:e0c:1:1599::13]:43922)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXRnk-0007Ag-7G
	for grub-devel@gnu.org; Tue, 08 Apr 2014 04:54:40 -0400
Received: from [10.43.218.49] (unknown [78.250.3.185])
	by smtp4-g21.free.fr (Postfix) with ESMTPS id 05FDE4C8173
	for <grub-devel@gnu.org>; Tue,  8 Apr 2014 10:54:33 +0200 (CEST)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_3C4D56B7-664A-480C-B4D5-F0F60793749D";
	protocol="application/pkcs7-signature"; micalg=sha1
Message-Id: <8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>
Mime-Version: 1.0 (Mac OS X Mail 7.2 \(1874\))
Subject: Re: Patch to compile grub2 with Apple compiler
Date: Tue, 8 Apr 2014 10:54:26 +0200
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
	<534301C7.9060306@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <534301C7.9060306@gmail.com>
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
X-List-Received-Date: Tue, 08 Apr 2014 08:54:50 -0000


--Apple-Mail=_3C4D56B7-664A-480C-B4D5-F0F60793749D
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi Vladimir,

this patch is needed because the declaration of __bzero must made also =
for non util AND util compilation: __bzero is used in compilation of =
grub-core/kern/misc.c (line 546).

Without this patch we have this error: http://pastebin.com/aiPGcte0=20
So the declaration must be made even if GRUB_UTIL is defined.

Regards,
Yves

Le 7 avr. 2014 =C3=A0 21:51, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> a =C3=A9crit :

> On 07.04.2014 13:21, Yves Blusseau wrote:
>> Hi,
>>=20
>> this is a patch to allow compilation of grub2 with Apple Compiler
>>=20
>>=20
> Why do you need this patch? __bzero shouldn't need any special =
tratement
> in GRUB_UTIL case.
>>=20
>>=20
>>=20
>> Regards,
>> Yves Blusseau
>>=20
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_3C4D56B7-664A-480C-B4D5-F0F60793749D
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
AQcBMBwGCSqGSIb3DQEJBTEPFw0xNDA0MDgwODU0MjdaMCMGCSqGSIb3DQEJBDEWBBQSXbdIQut6
IvrMf3iER10bPbifuDCBxwYJKwYBBAGCNxAEMYG5MIG2MIGwMQswCQYDVQQGEwJGUjEPMA0GA1UE
CBMGRnJhbmNlMQ0wCwYDVQQHEwRDQUVOMRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAn
BgNVBAsTIFVGUiBkZXMgU2NpZW5jZXMgUGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJM
VVNTRUFVMSEwHwYJKoZIhvcNAQkBFhJibHVzc2VhdUB6ZXRhbS5vcmcCAQAwgckGCyqGSIb3DQEJ
EAILMYG5oIG2MIGwMQswCQYDVQQGEwJGUjEPMA0GA1UECBMGRnJhbmNlMQ0wCwYDVQQHEwRDQUVO
MRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAnBgNVBAsTIFVGUiBkZXMgU2NpZW5jZXMg
UGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJMVVNTRUFVMSEwHwYJKoZIhvcNAQkBFhJi
bHVzc2VhdUB6ZXRhbS5vcmcCAQAwDQYJKoZIhvcNAQEBBQAEggEAZPhJxdKxqspWawujmWCXOQgT
z1ldpp1HzFME78xaTNtw46GYUsp2fJwB92s6uckW3+gLeJnQHIN/eRmYTDNcpXLiZdP3EnEaKC7G
1vGD6n3MXCekD1PNC23AiHC+W0LG3ivmwRoBZLa5xXT/C/GCoGfoe9iYA6YfORWbzuVkx5AGqbnK
PDXV6E26mI7JyAq+SfJ+qTZhrXOPlYyJ/fITBMOTd24iiDfCXQShYP+q9dd5FCf35DXDGYJc5CMJ
NyiVRDaoc2eBj6ZuSIL10Z3PVReWEOBCpjBxE9WFRvQ/sjTuYZltxi8wEYcsUwawI/QJIYsb3s+3
ktaMMV3joMPz1wAAAAAAAA==

--Apple-Mail=_3C4D56B7-664A-480C-B4D5-F0F60793749D--

