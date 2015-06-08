Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z1tLf-0000rh-Bu
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2015 05:28:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36059)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1Z1tLc-0000rY-Q4
	for grub-devel@gnu.org; Mon, 08 Jun 2015 05:28:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <r@hev.cc>) id 1Z1tLX-00032U-Oq
	for grub-devel@gnu.org; Mon, 08 Jun 2015 05:28:00 -0400
Received: from mail-wg0-f41.google.com ([74.125.82.41]:36208)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1Z1tLX-000322-GM
	for grub-devel@gnu.org; Mon, 08 Jun 2015 05:27:55 -0400
Received: by wgbgq6 with SMTP id gq6so98197303wgb.3
	for <grub-devel@gnu.org>; Mon, 08 Jun 2015 02:27:54 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=ik6riugVLpaeVTtq/EPBVaXOFovyULi2FFz3hr5++KA=;
	b=bcgjTPopkf8pIBm9v9hjtRrxb4cAPsZowPIrRhJXYuLvfEoBPfA8+Mn86+lI+MIm/4
	VLENF0pALzJ080Dr92jt01vjQ9hspf51NUs+GPi3kVxS4zIO2bAJS0wl+9DDZI3Y4hIa
	5M+eHTOwl6wjxXRPDoTMSb9OD3IouoxO42iBswYNqj1cEjZtTyp/d56SpKYUNjwk60QE
	NRQ/yG6Oyns8O8LOY6DG/0HZAMhtWFnGTrSKDHyz4TT73l7MD34G/agIc08oShZkXRSA
	uYIYiZ2qva6go4B6SUPKAAedRupfXXIAaV9od4XBEDx7Ts9BStcWxlBIb5i2t1MGSkny
	QwpQ==
X-Gm-Message-State: ALoCoQkjynBK7GBP3BmwP1/KNvfjOUHkuUeBJ9YMoslO4H1ERDXz66nFvDN7/YsgdyXXalwOlbCA
MIME-Version: 1.0
X-Received: by 10.194.7.97 with SMTP id i1mr31019731wja.107.1433755674759;
	Mon, 08 Jun 2015 02:27:54 -0700 (PDT)
Received: by 10.194.125.20 with HTTP; Mon, 8 Jun 2015 02:27:54 -0700 (PDT)
X-Originating-IP: [107.170.230.69]
Date: Mon, 8 Jun 2015 17:27:54 +0800
Message-ID: <CAHirt9iehKAurh7BLz6yC=rkSZRi2Bq=Jw92JUiiSm_6LkKTvA@mail.gmail.com>
Subject: [PATCH 2/2] MIPS: Loongson: Add dma coherent flag for map dma buffer.
From: Heiher <r@hev.cc>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=047d7b5d86a5b0d8340517fe4160
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.41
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
X-List-Received-Date: Mon, 08 Jun 2015 09:28:02 -0000

--047d7b5d86a5b0d8340517fe4160
Content-Type: multipart/alternative; boundary=047d7b5d86a5b0d82c0517fe415e

--047d7b5d86a5b0d82c0517fe415e
Content-Type: text/plain; charset=UTF-8

Hi,

The Loongson 3B has a dma coherent bug, so I add a flag 'grub_dma_coherent'
to fix dma map. Thanks!

-- 
Best regards!
Heiher
http://hev.cc

--047d7b5d86a5b0d82c0517fe415e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div>Hi,<br><br></div>The Loongson 3B has a dma coher=
ent bug, so I add a flag &#39;grub_dma_coherent&#39; to fix dma map. Thanks=
!<br clear=3D"all"></div><div><div><div><br>-- <br><div class=3D"gmail_sign=
ature">Best regards!<br>Heiher<br><a href=3D"http://hev.cc" target=3D"_blan=
k">http://hev.cc</a></div>
</div></div></div></div>

--047d7b5d86a5b0d82c0517fe415e--
--047d7b5d86a5b0d8340517fe4160
Content-Type: text/plain; charset=US-ASCII; 
	name="0002-MIPS-Loongson-Add-dma-coherent-flag-for-map-dma-buff.diff"
Content-Disposition: attachment; 
	filename="0002-MIPS-Loongson-Add-dma-coherent-flag-for-map-dma-buff.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_ianp4mg40

RnJvbSAxNWJkMDZkNjIxYTZlOGQ2YmM4OTU0ZGNkZGUxMDgxMDM3ZWEzYTNjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBIZWloZXIgPHJAaGV2LmNjPgpEYXRlOiBGcmksIDI5IE1heSAy
MDE1IDIzOjMzOjExICswODAwClN1YmplY3Q6IFtQQVRDSCAyLzJdIE1JUFM6IExvb25nc29uOiBB
ZGQgZG1hIGNvaGVyZW50IGZsYWcgZm9yIG1hcCBkbWEgYnVmZmVyLgoKLS0tCiBncnViLWNvcmUv
YnVzL3BjaS5jICAgICAgICAgICAgICAgICB8ICA2ICsrKysrLQogZ3J1Yi1jb3JlL2tlcm4vbWlw
cy9sb29uZ3Nvbi9pbml0LmMgfCAxMiArKysrKysrKysrKy0KIGluY2x1ZGUvZ3J1Yi9taXBzL2xv
b25nc29uL2tlcm5lbC5oIHwgIDIgKysKIDMgZmlsZXMgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvYnVzL3BjaS5jIGIvZ3J1
Yi1jb3JlL2J1cy9wY2kuYwppbmRleCA4MmQ3ODcwLi4wNDE5NGQwIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvYnVzL3BjaS5jCisrKyBiL2dydWItY29yZS9idXMvcGNpLmMKQEAgLTIzLDYgKzIzLDcg
QEAKICNpbmNsdWRlIDxncnViL21pc2MuaD4KICNpbmNsdWRlIDxncnViL21tX3ByaXZhdGUuaD4K
ICNpbmNsdWRlIDxncnViL2NhY2hlLmg+CisjaW5jbHVkZSA8Z3J1Yi9tYWNoaW5lL2tlcm5lbC5o
PgogCiBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7CiAKQEAgLTY2LDcgKzY3LDEwIEBAIGdy
dWJfZG1hX2ZyZWUgKHN0cnVjdCBncnViX3BjaV9kbWFfY2h1bmsgKmNoKQogdm9sYXRpbGUgdm9p
ZCAqCiBncnViX2RtYV9nZXRfdmlydCAoc3RydWN0IGdydWJfcGNpX2RtYV9jaHVuayAqY2gpCiB7
Ci0gIHJldHVybiAodm9pZCAqKSAoKCgoZ3J1Yl91aW50MzJfdCkgY2gpICYgMHgxZmZmZmZmZikg
fCAweGEwMDAwMDAwKTsKKyAgZ3J1Yl91aW50MzJfdCBiYXNlOworCisgIGJhc2UgPSBncnViX2Rt
YV9jb2hlcmVudCA/IDB4ODAwMDAwMDAgOiAweGEwMDAwMDAwOworICByZXR1cm4gKHZvaWQgKikg
KCgoKGdydWJfdWludDMyX3QpIGNoKSAmIDB4MWZmZmZmZmYpIHwgYmFzZSk7CiB9CiAKIGdydWJf
dWludDMyX3QKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21pcHMvbG9vbmdzb24vaW5pdC5j
IGIvZ3J1Yi1jb3JlL2tlcm4vbWlwcy9sb29uZ3Nvbi9pbml0LmMKaW5kZXggMmRmOGRmYi4uYWUy
YjY2OCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWlwcy9sb29uZ3Nvbi9pbml0LmMKKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vbWlwcy9sb29uZ3Nvbi9pbml0LmMKQEAgLTQwLDYgKzQwLDggQEAK
ICNpbmNsdWRlIDxncnViL2xvYWRlci5oPgogI2luY2x1ZGUgPGdydWIvYXRfa2V5Ym9hcmQuaD4K
IAorZ3J1Yl91aW50MzJfdCBncnViX2RtYV9jb2hlcmVudDsKKwogZ3J1Yl9lcnJfdAogZ3J1Yl9t
YWNoaW5lX21tYXBfaXRlcmF0ZSAoZ3J1Yl9tZW1vcnlfaG9va190IGhvb2ssIHZvaWQgKmhvb2tf
ZGF0YSkKIHsKQEAgLTEzMiw2ICsxMzQsNyBAQCBncnViX21hY2hpbmVfaW5pdCAodm9pZCkKICAg
ICBjYXNlIEdSVUJfQ1BVX0xPT05HU09OX1BSSURfTE9PTkdTT04yRToKICAgICAgIGdydWJfYXJj
aF9tYWNoaW5lID0gR1JVQl9BUkNIX01BQ0hJTkVfRlVMT09ORzJFOwogICAgICAgZ3J1Yl9ib25p
dG9fdHlwZSA9IEdSVUJfQk9OSVRPXzJGOworICAgICAgZ3J1Yl9kbWFfY29oZXJlbnQgPSAwOwog
ICAgICAgYnJlYWs7CiAgICAgICAvKiBMb29uZ3NvbiAyRi4gICovCiAgICAgY2FzZSBHUlVCX0NQ
VV9MT09OR1NPTl9QUklEX0xPT05HU09OMkY6CkBAIC0xMzksMTMgKzE0MiwyMCBAQCBncnViX21h
Y2hpbmVfaW5pdCAodm9pZCkKIAkgICYmIGdydWJfYXJjaF9tYWNoaW5lICE9IEdSVUJfQVJDSF9N
QUNISU5FX1lFRUxPT05HKQogCWdydWJfYXJjaF9tYWNoaW5lID0gR1JVQl9BUkNIX01BQ0hJTkVf
WUVFTE9PTkc7CiAgICAgICBncnViX2Jvbml0b190eXBlID0gR1JVQl9CT05JVE9fMkY7CisgICAg
ICBncnViX2RtYV9jb2hlcmVudCA9IDA7CiAgICAgICBicmVhazsKLSAgICAgIC8qIExvb25nc29u
IDNBLzNCLiAqLworICAgICAgLyogTG9vbmdzb24gM0EuICovCiAgICAgY2FzZSBHUlVCX0NQVV9M
T09OR1NPTl9QUklEX0xPT05HU09OM0E6CisgICAgICBncnViX2FyY2hfbWFjaGluZSA9IEdSVUJf
QVJDSF9NQUNISU5FX1lFRUxPT05HXzNYOworICAgICAgZ3J1Yl9ib25pdG9fdHlwZSA9IEdSVUJf
Qk9OSVRPXzNYOworICAgICAgZ3J1Yl9kbWFfY29oZXJlbnQgPSAxOworICAgICAgYnJlYWs7Cisg
ICAgICAvKiBMb29uZ3NvbiAzQi4gKi8KICAgICBjYXNlIEdSVUJfQ1BVX0xPT05HU09OX1BSSURf
TE9PTkdTT04zQlIxOgogICAgIGNhc2UgR1JVQl9DUFVfTE9PTkdTT05fUFJJRF9MT09OR1NPTjNC
UjI6CiAgICAgICBncnViX2FyY2hfbWFjaGluZSA9IEdSVUJfQVJDSF9NQUNISU5FX1lFRUxPT05H
XzNYOwogICAgICAgZ3J1Yl9ib25pdG9fdHlwZSA9IEdSVUJfQk9OSVRPXzNYOworICAgICAgZ3J1
Yl9kbWFfY29oZXJlbnQgPSAwOwogICAgICAgYnJlYWs7CiAgICAgfQogCmRpZmYgLS1naXQgYS9p
bmNsdWRlL2dydWIvbWlwcy9sb29uZ3Nvbi9rZXJuZWwuaCBiL2luY2x1ZGUvZ3J1Yi9taXBzL2xv
b25nc29uL2tlcm5lbC5oCmluZGV4IDI5YWQwMDcuLmNkZWE5NDYgMTAwNjQ0Ci0tLSBhL2luY2x1
ZGUvZ3J1Yi9taXBzL2xvb25nc29uL2tlcm5lbC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9taXBzL2xv
b25nc29uL2tlcm5lbC5oCkBAIC0yOSw2ICsyOSw4IEBACiAKICNpZm5kZWYgQVNNX0ZJTEUKIAor
ZXh0ZXJuIGdydWJfdWludDMyX3QgRVhQT1JUX1ZBUiAoZ3J1Yl9kbWFfY29oZXJlbnQpOworCiBl
eHRlcm4gZ3J1Yl91aW50MzJfdCBFWFBPUlRfVkFSIChncnViX2FyY2hfbWFjaGluZSkgX19hdHRy
aWJ1dGVfXyAoKHNlY3Rpb24oIi50ZXh0IikpKTsKIGV4dGVybiBncnViX2FkZHJfdCBFWFBPUlRf
VkFSIChncnViX2FyY2hfbGVmaSkgX19hdHRyaWJ1dGVfXyAoKHNlY3Rpb24oIi50ZXh0IikpKTsK
IAotLSAKMi40LjIKCg==
--047d7b5d86a5b0d8340517fe4160--

