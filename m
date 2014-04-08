Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXV89-0007vT-DQ
	for mharc-grub-devel@gnu.org; Tue, 08 Apr 2014 08:27:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33427)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXV83-0007vB-4S
	for grub-devel@gnu.org; Tue, 08 Apr 2014 08:27:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXV7x-0007cW-6h
	for grub-devel@gnu.org; Tue, 08 Apr 2014 08:27:51 -0400
Received: from smtp2-g21.free.fr ([2a01:e0c:1:1599::11]:51189)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WXV7w-0007aK-Dx
	for grub-devel@gnu.org; Tue, 08 Apr 2014 08:27:45 -0400
Received: from [10.43.218.49] (unknown [78.250.17.128])
	by smtp2-g21.free.fr (Postfix) with ESMTPS id 4F1584B0177
	for <grub-devel@gnu.org>; Tue,  8 Apr 2014 14:27:36 +0200 (CEST)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_AACBA6F6-891C-4149-9AA9-10A6EE00E1A4";
	protocol="application/pkcs7-signature"; micalg=sha1
Message-Id: <C8BF8952-82F9-4207-8EE7-2461297D9585@zetam.org>
Mime-Version: 1.0 (Mac OS X Mail 7.2 \(1874\))
Subject: Re: Patch to compile grub2 with Apple compiler
Date: Tue, 8 Apr 2014 14:27:30 +0200
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
	<534301C7.9060306@gmail.com>
	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>
	<CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
X-Mailer: Apple Mail (2.1874)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:e0c:1:1599::11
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
X-List-Received-Date: Tue, 08 Apr 2014 12:27:56 -0000


--Apple-Mail=_AACBA6F6-891C-4149-9AA9-10A6EE00E1A4
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_7F6BA70D-6DAE-40FB-8F30-2E985E170844"


--Apple-Mail=_7F6BA70D-6DAE-40FB-8F30-2E985E170844
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252


Le 8 avr. 2014 =E0 11:00, Vladimir 'phcoder' Serbinenko =
<phcoder@gmail.com> a =E9crit :

>=20
> On 8 Apr 2014 10:55, "Yves Blusseau" <blusseau@zetam.org> wrote:
> >
> > Hi Vladimir,
> >
> > this patch is needed because the declaration of __bzero must made =
also for non util AND util compilation: __bzero is used in compilation =
of grub-core/kern/misc.c (line 546).
> >
> > Without this patch we have this error: http://pastebin.com/aiPGcte0
> > So the declaration must be made even if GRUB_UTIL is defined.
> >
> Not true. You just need to guard implementation as well
>=20
Don=92t understand. What is the solution to solve the problem of =
compilation ?

Regards,
Yves


--Apple-Mail=_7F6BA70D-6DAE-40FB-8F30-2E985E170844
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=windows-1252

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dwindows-1252"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: =
after-white-space;"><br><div><div>Le 8 avr. 2014 =E0 11:00, Vladimir =
'phcoder' Serbinenko &lt;<a =
href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; a =E9crit =
:</div><br class=3D"Apple-interchange-newline"><blockquote =
type=3D"cite"><div style=3D"font-family: Helvetica; font-size: 12px; =
font-style: normal; font-variant: normal; font-weight: normal; =
letter-spacing: normal; line-height: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px;"><p =
dir=3D"ltr"><br>On 8 Apr 2014 10:55, "Yves Blusseau" &lt;<a =
href=3D"mailto:blusseau@zetam.org">blusseau@zetam.org</a>&gt; =
wrote:<br>&gt;<br>&gt; Hi Vladimir,<br>&gt;<br>&gt; this patch is needed =
because the declaration of __bzero must made also for non util AND util =
compilation: __bzero is used in compilation of grub-core/kern/misc.c =
(line 546).<br>&gt;<br>&gt; Without this patch we have this error:<span =
class=3D"Apple-converted-space">&nbsp;</span><a =
href=3D"http://pastebin.com/aiPGcte0">http://pastebin.com/aiPGcte0</a><br>=
&gt; So the declaration must be made even if GRUB_UTIL is =
defined.<br>&gt;<br>Not true. You just need to guard implementation as =
well<br></p></div></blockquote>Don=92t understand. What is the solution =
to solve the problem of compilation =
?</div><div><br></div><div>Regards,</div><div>Yves</div><br></body></html>=

--Apple-Mail=_7F6BA70D-6DAE-40FB-8F30-2E985E170844--

--Apple-Mail=_AACBA6F6-891C-4149-9AA9-10A6EE00E1A4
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
AQcBMBwGCSqGSIb3DQEJBTEPFw0xNDA0MDgxMjI3MzBaMCMGCSqGSIb3DQEJBDEWBBQKrM8du837
Q+8G9TGCzs38vR2ZnjCBxwYJKwYBBAGCNxAEMYG5MIG2MIGwMQswCQYDVQQGEwJGUjEPMA0GA1UE
CBMGRnJhbmNlMQ0wCwYDVQQHEwRDQUVOMRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAn
BgNVBAsTIFVGUiBkZXMgU2NpZW5jZXMgUGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJM
VVNTRUFVMSEwHwYJKoZIhvcNAQkBFhJibHVzc2VhdUB6ZXRhbS5vcmcCAQAwgckGCyqGSIb3DQEJ
EAILMYG5oIG2MIGwMQswCQYDVQQGEwJGUjEPMA0GA1UECBMGRnJhbmNlMQ0wCwYDVQQHEwRDQUVO
MRswGQYDVQQKFBJVbml2ZXJzaXTpIGRlIENBRU4xKTAnBgNVBAsTIFVGUiBkZXMgU2NpZW5jZXMg
UGhhcm1hY2V1dGlxdWVzMRYwFAYDVQQDEw1ZdmVzIEJMVVNTRUFVMSEwHwYJKoZIhvcNAQkBFhJi
bHVzc2VhdUB6ZXRhbS5vcmcCAQAwDQYJKoZIhvcNAQEBBQAEggEAAGgKrX6ImckHNipFBJbv4/VE
tnuWuBEEFE/vEp/vA/eLui5OrofgEIkPbpHtPrSJIkgzvuqVg/IXnn3TwNGz9MW4ba7qBI3Rg6uk
PePNgZH8XFVX2PMh/6BLpNzHtspyk1EFxifPa6QiBT6dmqw5QJHCIGsz+wXCjsAc63AJD9PnN0Gq
2YvmDRnQ5wariwuxq/22cnhacwLKa90BwbRWcEZiFlNYiOPvi0gdCMxg3PEyjSG61Pxsav6oRow6
SOmDI4iCpTZYJFd5LLywk+ZbvMC/ZrRsuqXXfnxVaeN1W0JeybF8AgsaZEnioW5GRM+DbBzKXd9o
2oYg6up/gkLnpgAAAAAAAA==

--Apple-Mail=_AACBA6F6-891C-4149-9AA9-10A6EE00E1A4--

