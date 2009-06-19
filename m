Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHfYQ-0001sV-G6
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 10:58:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHfYO-0001sQ-RG
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:58:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHfYJ-0001sA-Di
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:58:55 -0400
Received: from [199.232.76.173] (port=58342 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHfYJ-0001s7-6x
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:58:51 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:48659)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHfYI-0006ur-MC
	for grub-devel@gnu.org; Fri, 19 Jun 2009 10:58:50 -0400
Received: by bwz12 with SMTP id 12so355567bwz.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 07:58:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=+M01BkJ/zey4KfF51Emx3ipbaTwThGG6sS6dOfn4qgg=;
	b=Syt/o51OMVm5h7t8MS272mlbaCD0xsn1O+hd+Lx7v4hPqdb4jfFYUOtz3Tk0aI4SEQ
	TYpi4ocOFN2BlLOJdI4LW/31Cot5LaC4xn1GmM530MFaiVBSuRJCwPLFA1+qiuM80Ys6
	pavTtFzYT07MvmjEGfEtokTC8Bo7V9tlvpek0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=K/hsPgiTkNDX8T4FV8x7ffqhwiuUr/dIQvuK/naO+2s9dbcstBQiENIpCD428mZmZm
	RC/5Bvur4au0VYgbWAnJNh30zMrw9akqtJlzSPK9ajiX7uH8Edi+34b+quUqzjcsWPgX
	RJlGGuYgJKmW2nPGuDkXzfF7XltZBtHPek6Eg=
MIME-Version: 1.0
Received: by 10.204.61.137 with SMTP id t9mr2621890bkh.204.1245423529740; Fri, 
	19 Jun 2009 07:58:49 -0700 (PDT)
Date: Fri, 19 Jun 2009 16:58:49 +0200
Message-ID: <d7ead6de0906190758l35021d68v6843251a42f1e0d2@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6dee96e15cdeb046cb4c383
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] fix SigSegV and hang with grub-emu-usb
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
X-List-Received-Date: Fri, 19 Jun 2009 14:58:57 -0000

--0016e6dee96e15cdeb046cb4c383
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello when testing grub-emu with USB support I stumbled across  several problems
1) compile time warning of undefined grub_usb_libinit
2) When launched under normal user it crashed
3) When launched as superuser it hanged on ls
Here is the fix. Formatting omitted for readability
-- 
Regards
Vladimir 'phcoder' Serbinenko

--0016e6dee96e15cdeb046cb4c383
Content-Type: text/x-diff; charset=US-ASCII; name="usbfix.diff"
Content-Disposition: attachment; filename="usbfix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fw5100m70

ZGlmZiAtLWdpdCBhL2Rpc2svc2NzaS5jIGIvZGlzay9zY3NpLmMKaW5kZXggMDQ2ZGNiOC4uMzEy
ZDU4YSAxMDA2NDQKLS0tIGEvZGlzay9zY3NpLmMKKysrIGIvZGlzay9zY3NpLmMKQEAgLTI0Niw4
ICsyNDYsOSBAQCBncnViX3Njc2lfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9kaXNrX3Qg
ZGlzaykKIAogICBmb3IgKHAgPSBncnViX3Njc2lfZGV2X2xpc3Q7IHA7IHAgPSBwLT5uZXh0KQog
ICAgIHsKLSAgICAgIGlmICghIHAtPm9wZW4gKG5hbWUsIHNjc2kpKQotCXsKKyAgICAgIGlmIChw
LT5vcGVuIChuYW1lLCBzY3NpKSkKKwljb250aW51ZTsKKwogCSAgZGlzay0+aWQgPSAodW5zaWdu
ZWQgbG9uZykgInNjc2kiOyAvKiBYWFggKi8KIAkgIGRpc2stPmRhdGEgPSBzY3NpOwogCSAgc2Nz
aS0+ZGV2ID0gcDsKQEAgLTI2Niw3ICsyNjcsNyBAQCBncnViX3Njc2lfb3BlbiAoY29uc3QgY2hh
ciAqbmFtZSwgZ3J1Yl9kaXNrX3QgZGlzaykKIAkgICAgewogCSAgICAgIGdydWJfZnJlZSAoc2Nz
aSk7CiAJICAgICAgZ3J1Yl9kcHJpbnRmICgic2NzaSIsICJpbnF1aXJ5IGZhaWxlZFxuIik7Ci0J
ICAgICAgcmV0dXJuIGdydWJfZXJybm87CisJICByZXR1cm4gZXJyOwogCSAgICB9CiAKIAkgIGdy
dWJfZHByaW50ZiAoInNjc2kiLCAiaW5xdWlyeTogZGV2dHlwZT0weCUwMnggcmVtb3ZhYmxlPSVk
XG4iLApAQCAtMzA2LDcgKzMwNyw2IEBAIGdydWJfc2NzaV9vcGVuIChjb25zdCBjaGFyICpuYW1l
LCBncnViX2Rpc2tfdCBkaXNrKQogCiAJICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIAl9Ci0gICAg
fQogCiAgIGdydWJfZnJlZSAoc2NzaSk7CiAKZGlmZiAtLWdpdCBhL2Rpc2svdXNibXMuYyBiL2Rp
c2svdXNibXMuYwppbmRleCAzYzdlYmFmLi5mNjdmOTE4IDEwMDY0NAotLS0gYS9kaXNrL3VzYm1z
LmMKKysrIGIvZGlzay91c2Jtcy5jCkBAIC0yMjYsNyArMjI2LDcgQEAgZ3J1Yl91c2Jtc190cmFu
c2ZlciAoc3RydWN0IGdydWJfc2NzaSAqc2NzaSwgZ3J1Yl9zaXplX3QgY21kc2l6ZSwgY2hhciAq
Y21kLAogCiAgcmV0cnk6CiAgIGlmIChyZXRyeWNudCA9PSAwKQotICAgIHJldHVybiBlcnI7Cisg
ICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lPLCAiVVNCIE1hc3MgU3RvcmFnZSBzdGFs
bGVkIik7CiAKICAgLyogU2V0dXAgdGhlIHJlcXVlc3QuICAqLwogICBncnViX21lbXNldCAoJmNi
dywgMCwgc2l6ZW9mIChjYncpKTsKQEAgLTI0Niw2ICsyNDYsNyBAQCBncnViX3VzYm1zX3RyYW5z
ZmVyIChzdHJ1Y3QgZ3J1Yl9zY3NpICpzY3NpLCBncnViX3NpemVfdCBjbWRzaXplLCBjaGFyICpj
bWQsCiAgICAgICBpZiAoZXJyID09IEdSVUJfVVNCX0VSUl9TVEFMTCkKIAl7CiAJICBncnViX3Vz
Yl9jbGVhcl9oYWx0IChkZXYtPmRldiwgZGV2LT5vdXQtPmVuZHBfYWRkcik7CisJICByZXRyeWNu
dC0tOwogCSAgZ290byByZXRyeTsKIAl9CiAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfSU8sICJVU0IgTWFzcyBTdG9yYWdlIHJlcXVlc3QgZmFpbGVkIik7OwpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL3VzYi5oIGIvaW5jbHVkZS9ncnViL3VzYi5oCmluZGV4IDhkZDNiNmUuLmQ2
ZDlhM2UgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi91c2IuaAorKysgYi9pbmNsdWRlL2dydWIv
dXNiLmgKQEAgLTIwNCw0ICsyMDQsOSBAQCBncnViX3VzYl9nZXRfY29uZmlnX2ludGVyZmFjZSAo
c3RydWN0IGdydWJfdXNiX2Rlc2NfY29uZmlnICpjb25maWcpCiAgIHJldHVybiBpbnRlcmY7CiB9
CiAKKyNpZmRlZiBHUlVCX1VUSUwKK2dydWJfZXJyX3QgZ3J1Yl9saWJ1c2JfaW5pdCAodm9pZCk7
CitncnViX2Vycl90IGdydWJfbGlidXNiX2ZpbmkgKHZvaWQpOworI2VuZGlmCisKICNlbmRpZiAv
KiBHUlVCX1VTQl9IICovCmRpZmYgLS1naXQgYS91dGlsL2dydWItZW11LmMgYi91dGlsL2dydWIt
ZW11LmMKaW5kZXggYzEzM2RiZS4uMjYyMWQxOCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWVtdS5j
CisrKyBiL3V0aWwvZ3J1Yi1lbXUuYwpAQCAtMzksNiArMzksMTAgQEAKIAogI2luY2x1ZGUgPGdy
dWJfZW11X2luaXQuaD4KIAorI2lmIEhBVkVfVVNCX0gKKyNpbmNsdWRlIDxncnViL3VzYi5oPgor
I2VuZGlmCisKIC8qIFVzZWQgZm9yIGdvaW5nIGJhY2sgdG8gdGhlIG1haW4gZnVuY3Rpb24uICAq
Lwogam1wX2J1ZiBtYWluX2VudjsKIApAQCAtMjIzLDYgKzIyNywxMCBAQCBtYWluIChpbnQgYXJn
YywgY2hhciAqYXJndltdKQogICBpZiAoc2V0am1wIChtYWluX2VudikgPT0gMCkKICAgICBncnVi
X21haW4gKCk7CiAKKyNpZiBIQVZFX1VTQl9ICisgIGdydWJfbGlidXNiX2ZpbmkgKCk7CisjZW5k
aWYKKwogICBncnViX2ZpbmlfYWxsICgpOwogCiAgIGdydWJfbWFjaGluZV9maW5pICgpOwpkaWZm
IC0tZ2l0IGEvdXRpbC91c2IuYyBiL3V0aWwvdXNiLmMKaW5kZXggZTFkOGM3MS4uNGNhMWMxMCAx
MDA2NDQKLS0tIGEvdXRpbC91c2IuYworKysgYi91dGlsL3VzYi5jCkBAIC01MSw2ICs1MSw3IEBA
IGdydWJfbGlidXNiX2RldmljZXMgKHZvaWQpCiAgICAgICBmb3IgKHVzYmRldiA9IGJ1cy0+ZGV2
aWNlczsgdXNiZGV2OyB1c2JkZXYgPSB1c2JkZXYtPm5leHQpCiAJewogCSAgc3RydWN0IHVzYl9k
ZXZpY2VfZGVzY3JpcHRvciAqZGVzYyA9ICZ1c2JkZXYtPmRlc2NyaXB0b3I7CisJICBncnViX2Vy
cl90IGVycjsKIAogCSAgaWYgKCEgZGVzYy0+YmNkVVNCKQogCSAgICBjb250aW51ZTsKQEAgLTYy
LDcgKzYzLDkgQEAgZ3J1Yl9saWJ1c2JfZGV2aWNlcyAodm9pZCkKIAkgIGRldi0+ZGF0YSA9IHVz
YmRldjsKIAogCSAgLyogRmlsbCBpbiBhbGwgZGVzY3JpcHRvcnMuICAqLwotCSAgZ3J1Yl91c2Jf
ZGV2aWNlX2luaXRpYWxpemUgKGRldik7CisJICBlcnIgPSBncnViX3VzYl9kZXZpY2VfaW5pdGlh
bGl6ZSAoZGV2KTsKKwkgIGlmIChlcnIpCisJICAgIGNvbnRpbnVlOwogCiAJICAvKiBSZWdpc3Rl
ciB0aGUgZGV2aWNlLiAgKi8KIAkgIGdydWJfdXNiX2RldnNbbGFzdCsrXSA9IGRldjsK
--0016e6dee96e15cdeb046cb4c383--


