Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eK2XY-0006st-Fk
	for mharc-grub-devel@gnu.org; Wed, 29 Nov 2017 08:36:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48563)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Golden_Miller83@protonmail.ch>) id 1eK2XR-0006qJ-Qo
	for grub-devel@gnu.org; Wed, 29 Nov 2017 08:36:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Golden_Miller83@protonmail.ch>) id 1eK2XN-00040F-Pn
	for grub-devel@gnu.org; Wed, 29 Nov 2017 08:36:33 -0500
Received: from mail3.protonmail.ch ([185.70.40.25]:36412)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Golden_Miller83@protonmail.ch>)
	id 1eK2XN-0003us-AP
	for grub-devel@gnu.org; Wed, 29 Nov 2017 08:36:29 -0500
Date: Wed, 29 Nov 2017 08:35:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.ch;
	s=default; t=1511962542;
	bh=MZo9Co7HAE5HkYzQKZHasJ8gpGNJASow5oRAJ9atpKY=;
	h=Date:To:From:Reply-To:Subject:Feedback-ID:From;
	b=gAN4mxE6LO4HCO24kz0OODvFnxdA4C8BD7pFfkHcEsaXTQbA3GlyAbnRJpv8GpDOD
	LF2ai2XlSWUVJLIG2qXFDwQn9W8wh/4U7MnLDubm5oeu5PjpU+jGtLtwMjkB7RInSn
	+oo/VwTluZ/1nXyRZgppGFXnRoU/yArFoLLLepjw=
To: The development of GNU GRUB <grub-devel@gnu.org>,
	"daniel.kiper@oracle.com" <daniel.kiper@oracle.com>
From: Jordan Glover <Golden_Miller83@protonmail.ch>
Reply-To: Jordan Glover <Golden_Miller83@protonmail.ch>
Subject: [PATCH resend] Fix grub-mkconfig detecting .sig files as system images
Message-ID: <u3BtgpqxWFG4-pGbl5XEh_BeezSvESc9PYzbBUbK48DnGYHUPbbcakSNSDiRUZYDkGdlvWwfTiRNRZyerLlPRnlzfA92oHgg0lCcPXUKAWg=@protonmail.ch>
Feedback-ID: QEdvdaLhFJaqnofhWA-dldGwsuoeDdDw7vz0UPs8r8sanA3bIt8zJdf4aDqYKSy4gJuZ0WvFYJtvq21y6ge_uQ==:Ext:ProtonMail
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="b1_dd15d37d849d62812a6f552f5361f2e7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 185.70.40.25
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 29 Nov 2017 13:36:39 -0000

This is a multi-part message in MIME format.

--b1_dd15d37d849d62812a6f552f5361f2e7
Content-Type: multipart/alternative;
	boundary="b2_dd15d37d849d62812a6f552f5361f2e7"

--b2_dd15d37d849d62812a6f552f5361f2e7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

Z3J1Yi1ta2NvbmZpZyBkZXRlY3RzIGRldGFjaGVkIFJTQSBzaWduYXR1cmVzIGZvciBrZXJuZWwg
aW1hZ2VzIHVzZWQgZm9yIHNpZ25hdHVyZSBjaGVja2luZyBhcyB2YWxpZCBpbWFnZXMgYW5kIGFk
ZHMgdGhlbSB0byBncnViLmNmZwphcyBzZXBhcmF0ZSBtZW51ZW50cmllcy4gVGhpcyBwYXRjaCBh
ZGRzIC5zaWcgZXh0ZW5zaW9uIHRvIGNvbW1vbiBibGFja2xpc3QuCgpTaWduZWQtb2ZmLWJ5OiBK
b3JkYW4gR2xvdmVyIDxHb2xkZW5fTWlsbGVyODNAcHJvdG9ubWFpbC5jaD4KLS0tCiB1dGlsL2dy
dWItbWtjb25maWdfbGliLmluIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykK
CmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25maWdfbGliLmluIGIvdXRpbC9ncnViLW1rY29u
ZmlnX2xpYi5pbgppbmRleCA2MGIzMWNhLi4wZjgwMWNhIDEwMDY0NAotLS0gYS91dGlsL2dydWIt
bWtjb25maWdfbGliLmluCisrKyBiL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KQEAgLTE4OCw2
ICsxODgsNyBAQCBncnViX2ZpbGVfaXNfbm90X2dhcmJhZ2UgKCkKICAgICAgICouZHBrZy0qKSBy
ZXR1cm4gMSA7OyAjIGRlYmlhbiBkcGtnCiAgICAgICAqLnJwbXNhdmV8Ki5ycG1uZXcpIHJldHVy
biAxIDs7CiAgICAgICBSRUFETUUqfCovUkVBRE1FKikgIHJldHVybiAxIDs7ICMgZG9jdW1lbnRh
dGlvbgorICAgICAgKi5zaWcpIHJldHVybiAxIDs7ICMgc2lnbmF0dXJlcwogICAgIGVzYWMKICAg
ZWxzZQogICAgIHJldHVybiAxCi0tCjIuMTUuMA==


--b2_dd15d37d849d62812a6f552f5361f2e7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: base64

Z3J1Yi1ta2NvbmZpZyBkZXRlY3RzIGRldGFjaGVkIFJTQSBzaWduYXR1cmVzIGZvciBrZXJuZWwg
aW1hZ2VzIHVzZWQgZm9yIHNpZ25hdHVyZSBjaGVja2luZyBhcyB2YWxpZCBpbWFnZXMgYW5kIGFk
ZHMgdGhlbSB0byBncnViLmNmZzxicj5hcyBzZXBhcmF0ZSBtZW51ZW50cmllcy4gVGhpcyBwYXRj
aCBhZGRzIC5zaWcgZXh0ZW5zaW9uIHRvIGNvbW1vbiBibGFja2xpc3QuPGJyPjxicj5TaWduZWQt
b2ZmLWJ5OiBKb3JkYW4gR2xvdmVyICZsdDtHb2xkZW5fTWlsbGVyODNAcHJvdG9ubWFpbC5jaCZn
dDs8YnI+LS0tPGJyPiZuYnNwO3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gfCAxICs8YnI+Jm5i
c3A7MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspPGJyPjxicj5kaWZmIC0tZ2l0IGEvdXRp
bC9ncnViLW1rY29uZmlnX2xpYi5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW48YnI+aW5k
ZXggNjBiMzFjYS4uMGY4MDFjYSAxMDA2NDQ8YnI+LS0tIGEvdXRpbC9ncnViLW1rY29uZmlnX2xp
Yi5pbjxicj4rKysgYi91dGlsL2dydWItbWtjb25maWdfbGliLmluPGJyPkBAIC0xODgsNiArMTg4
LDcgQEAgZ3J1Yl9maWxlX2lzX25vdF9nYXJiYWdlICgpPGJyPiZuYnNwOyZuYnNwOyZuYnNwOyZu
YnNwOyZuYnNwOyZuYnNwOyAqLmRwa2ctKikgcmV0dXJuIDEgOzsgIyBkZWJpYW4gZHBrZzxicj4m
bmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsgKi5ycG1zYXZlfCoucnBtbmV3KSBy
ZXR1cm4gMSA7Ozxicj4mbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsgUkVBRE1F
KnwqL1JFQURNRSopJm5ic3A7IHJldHVybiAxIDs7ICMgZG9jdW1lbnRhdGlvbjxicj4rJm5ic3A7
Jm5ic3A7Jm5ic3A7Jm5ic3A7Jm5ic3A7ICouc2lnKSByZXR1cm4gMSA7OyAjIHNpZ25hdHVyZXM8
YnI+Jm5ic3A7Jm5ic3A7Jm5ic3A7Jm5ic3A7IGVzYWM8YnI+Jm5ic3A7Jm5ic3A7IGVsc2U8YnI+
Jm5ic3A7Jm5ic3A7Jm5ic3A7Jm5ic3A7IHJldHVybiAxPGJyPi0tIDxicj4yLjE1LjA8YnI+PGJy
PjxkaXY+PGJyPjwvZGl2Pg==



--b2_dd15d37d849d62812a6f552f5361f2e7--

--b1_dd15d37d849d62812a6f552f5361f2e7
Content-Type: text/x-patch; name="grub-mkconfig-add-.sig-files-to-garbage-blacklist.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=grub-mkconfig-add-.sig-files-to-garbage-blacklist.patch

RnJvbSBjYmI5ZDE0ZGQ1MzI4ZDI5ZGVjYWEyYjA1N2NiYTE1OTM3NDJiNmIyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBKb3JkYW4gR2xvdmVyIDxHb2xkZW5fTWlsbGVyODNAcHJvdG9u
bWFpbC5jaD4KRGF0ZTogV2VkLCAxIE5vdiAyMDE3IDE5OjQ1OjUyICswMTAwClN1YmplY3Q6IFtQ
QVRDSF0gZ3J1Yi1ta2NvbmZpZzogYWRkIC5zaWcgZmlsZXMgdG8gZ2FyYmFnZSBibGFja2xpc3QK
CmdydWItbWtjb25maWcgZGV0ZWN0cyBkZXRhY2hlZCBSU0Egc2lnbmF0dXJlcyBmb3Iga2VybmVs
IGltYWdlcyB1c2VkIGZvciBzaWduYXR1cmUgY2hlY2tpbmcgYXMgdmFsaWQgaW1hZ2VzIGFuZCBh
ZGRzIHRoZW0gdG8gZ3J1Yi5jZmcKYXMgc2VwYXJldGUgbWVudWVudHJpZXMuIFRoaXMgcGF0Y2gg
YWRkcyAuc2lnIGV4dGVuc2lvbiB0byBjb21tb24gYmxhY2tsaXN0LgoKU2lnbmVkLW9mZi1ieTog
Sm9yZGFuIEdsb3ZlciA8R29sZGVuX01pbGxlcjgzQHByb3Rvbm1haWwuY2g+Ci0tLQogdXRpbC9n
cnViLW1rY29uZmlnX2xpYi5pbiB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
CgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiBiL3V0aWwvZ3J1Yi1ta2Nv
bmZpZ19saWIuaW4KaW5kZXggNjBiMzFjYS4uMGY4MDFjYSAxMDA2NDQKLS0tIGEvdXRpbC9ncnVi
LW1rY29uZmlnX2xpYi5pbgorKysgYi91dGlsL2dydWItbWtjb25maWdfbGliLmluCkBAIC0xODgs
NiArMTg4LDcgQEAgZ3J1Yl9maWxlX2lzX25vdF9nYXJiYWdlICgpCiAgICAgICAqLmRwa2ctKikg
cmV0dXJuIDEgOzsgIyBkZWJpYW4gZHBrZwogICAgICAgKi5ycG1zYXZlfCoucnBtbmV3KSByZXR1
cm4gMSA7OwogICAgICAgUkVBRE1FKnwqL1JFQURNRSopICByZXR1cm4gMSA7OyAjIGRvY3VtZW50
YXRpb24KKyAgICAgICouc2lnKSByZXR1cm4gMSA7OyAjIHNpZ25hdHVyZXMKICAgICBlc2FjCiAg
IGVsc2UKICAgICByZXR1cm4gMQotLSAKMi4xNS4wCgo=


--b1_dd15d37d849d62812a6f552f5361f2e7--


