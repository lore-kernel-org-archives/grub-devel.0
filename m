Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeVvR-0000mP-Hh
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2010 12:25:41 -0400
Received: from [140.186.70.92] (port=48993 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeVvP-0000mA-1n
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:25:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OeVvM-0001X0-QZ
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:25:38 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:54886)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OeVvM-0001Wp-F6
	for grub-devel@gnu.org; Thu, 29 Jul 2010 12:25:36 -0400
Received: by wwb34 with SMTP id 34so555508wwb.30
	for <grub-devel@gnu.org>; Thu, 29 Jul 2010 09:25:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=3so+0VUyb6ryODWpxDTsRXxNTD+Pq63h3NDjnqqyHjY=;
	b=KtrsI+hkQcEhnLl+Vk2jzjxH2JK7woZbA+WfZ2KFZQ/Cvs8BzCDd1XEfKyec2Pk6MO
	tfMYl00erOIKk4zp95x9lvV9Hx8eSC2GE/IGWHgq/af+zhhDxaTRQrI3CV2fxkrsDVpV
	O/MWIE8VuAoosGh4O+a0fRznK/EVDAUMfPSrI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=TGubniO9taD8n18RmJbAc9CWbGFXPKWw/Q9Ox37byOghRVMWE+uJqCjjy8OVKuysj1
	OxxkMFf7ISrSNWB0FcKbeDu1lwBsypHbsfQeBANzLOZ6Mk4FScwRPlUqKJAZsTSWZ3ma
	EHrSC/vx/TjI+aTiH0BGXqnxiVTG4Q2Oce8AQ=
MIME-Version: 1.0
Received: by 10.227.141.141 with SMTP id m13mr371783wbu.152.1280420735128; 
	Thu, 29 Jul 2010 09:25:35 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Thu, 29 Jul 2010 09:25:35 -0700 (PDT)
Date: Thu, 29 Jul 2010 18:25:35 +0200
X-Google-Sender-Auth: z9xH7Rt8pMvDtL9mSdWoEUvbGzc
Message-ID: <AANLkTinLC0w1Tvd9fiN2y6QiEiRtPSw032-ZyP6LaP=X@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00163683177614a3ec048c892f8f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] ZFS "(dev)/foo@/" pathnames
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 29 Jul 2010 16:25:40 -0000

--00163683177614a3ec048c892f8f
Content-Type: text/plain; charset=UTF-8

This patch is a proof of concept for solving the ZFS "(dev)/foo@/"
pathname problem at the lowest possible level: a small change in
grub_make_system_path_relative_to_its_root() propagates into
all the places in grub-install and grub-mkconfig that are affected
by the problem.

It factors some of the code in my previous patch, so that it can be
reused to extract the zpool filesystem names.

(It still needs some polish like adding function prototypes)

Comments?

--00163683177614a3ec048c892f8f
Content-Type: text/x-diff; charset=US-ASCII; name="relpath.diff"
Content-Disposition: attachment; filename="relpath.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

PT09IG1vZGlmaWVkIGZpbGUgJ2NvbmYvY29tbW9uLnJtaycKLS0tIGNvbmYvY29tbW9uLnJtawky
MDEwLTA3LTA2IDE4OjI3OjU1ICswMDAwCisrKyBjb25mL2NvbW1vbi5ybWsJMjAxMC0wNy0yOSAx
NjowNjo1NSArMDAwMApAQCAtNzgsNyArNzgsOSBAQAogCiAjIEZvciBncnViLW1rcmVscGF0aC4K
IGJpbl9VVElMSVRJRVMgKz0gZ3J1Yi1ta3JlbHBhdGgKLWdydWJfbWtyZWxwYXRoX1NPVVJDRVMg
PSBnbnVsaWIvcHJvZ25hbWUuYyB1dGlsL2dydWItbWtyZWxwYXRoLmMgdXRpbC9taXNjLmMga2Vy
bi9lbXUvbWlzYy5jCitncnViX21rcmVscGF0aF9TT1VSQ0VTID0gZ251bGliL3Byb2duYW1lLmMg
dXRpbC9ncnViLW1rcmVscGF0aC5jIHV0aWwvbWlzYy5jIGtlcm4vZW11L21pc2MuYyBcCisJa2Vy
bi9lbXUvZ2V0cm9vdC5jIGtlcm4vZW11L2hvc3RkaXNrLmMga2Vybi9lcnIuYyBrZXJuL21pc2Mu
YyBrZXJuL2VtdS9tbS5jIFwKKwlrZXJuL2Vudi5jIGtlcm4vdGVybS5jIGtlcm4vZGlzay5jIGtl
cm4vcGFydGl0aW9uLmMKIAogYmluX1VUSUxJVElFUyArPSBncnViLWJpbjJoCiBncnViX2JpbjJo
X1NPVVJDRVMgPSBnbnVsaWIvcHJvZ25hbWUuYyB1dGlsL2JpbjJoLmMKCj09PSBtb2RpZmllZCBm
aWxlICdrZXJuL2VtdS9nZXRyb290LmMnCi0tLSBrZXJuL2VtdS9nZXRyb290LmMJMjAxMC0wNy0y
OSAxNTo0OToyMCArMDAwMAorKysga2Vybi9lbXUvZ2V0cm9vdC5jCTIwMTAtMDctMjkgMTY6MTU6
MjcgKzAwMDAKQEAgLTk3LDcgKzk3LDcgQEAKICAgcmV0dXJuIHBhdGg7CiB9CiAKLXN0YXRpYyBj
aGFyICoKK2NoYXIgKgogZmluZF9tb3VudF9wb2ludF9mcm9tX2RpciAoY29uc3QgY2hhciAqZGly
KQogewogICBzdHJ1Y3Qgc3RhdCBzdDsKQEAgLTIzNiwxNiArMjM2LDEyIEBACiAjaWYgZGVmaW5l
ZChIQVZFX0xJQlpGUykgJiYgZGVmaW5lZChIQVZFX0xJQk5WUEFJUikKIAogLyogWkZTIGhhcyBz
aW1pbGFyIHByb2JsZW1zIHRvIHRob3NlIG9mIGJ0cmZzIChzZWUgYWJvdmUpLiAgKi8KLXN0YXRp
YyBjaGFyICoKLWZpbmRfcm9vdF9kZXZpY2VfZnJvbV9saWJ6ZnMgKGNvbnN0IGNoYXIgKmRpcikK
Kwordm9pZAorZmluZF96cG9vbF9mcm9tX21vdW50X3BvaW50IChjb25zdCBjaGFyICptbnRfcG9p
bnQsIGNoYXIgKipwb29sbmFtZSwgY2hhciAqKnBvb2xmcykKIHsKLSAgY2hhciAqZGV2aWNlOwot
ICBjaGFyICpwb29sbmFtZSA9IE5VTEw7Ci0gIGNoYXIgKnBvb2xmcyA9IE5VTEw7Ci0gIGNoYXIg
Km1udF9wb2ludDsKICAgY2hhciAqc2xhc2g7Ci0KLSAgbW50X3BvaW50ID0gZmluZF9tb3VudF9w
b2ludF9mcm9tX2RpciAoZGlyKTsKKyAgKnBvb2xuYW1lID0gKnBvb2xmcyA9IE5VTEw7CiAKICNp
ZmRlZiBIQVZFX0dFVEZTU1RBVAogICB7CkBAIC0yNjQsNyArMjYwLDcgQEAKICAgICAgIGlmICgh
c3RyY21wIChtbnRbaV0uZl9mc3R5cGVuYW1lLCAiemZzIikKIAkgICYmICFzdHJjbXAgKG1udFtp
XS5mX21udG9ubmFtZSwgbW50X3BvaW50KSkKIAl7Ci0JICBwb29sbmFtZSA9IHhzdHJkdXAgKG1u
dFtpXS5mX21udGZyb21uYW1lKTsKKwkgICpwb29sbmFtZSA9IHhzdHJkdXAgKG1udFtpXS5mX21u
dGZyb21uYW1lKTsKIAkgIGJyZWFrOwogCX0KIApAQCAtMjcyLDE0ICsyNjgsMzMgQEAKICAgfQog
I2VuZGlmCiAKKyAgaWYgKCEgKnBvb2xuYW1lKQorICAgIHJldHVybjsKKworICBzbGFzaCA9IHN0
cmNociAoKnBvb2xuYW1lLCAnLycpOworICBpZiAoc2xhc2gpCisgICAgeworICAgICAgKnNsYXNo
ID0gJ1wwJzsKKyAgICAgICpwb29sZnMgPSB4c3RyZHVwIChzbGFzaCArIDEpOworICAgIH0KKyAg
ZWxzZQorICAgICpwb29sZnMgPSB4c3RyZHVwICgiIik7Cit9CisKK3N0YXRpYyBjaGFyICoKK2Zp
bmRfcm9vdF9kZXZpY2VfZnJvbV9saWJ6ZnMgKGNvbnN0IGNoYXIgKmRpcikKK3sKKyAgY2hhciAq
ZGV2aWNlOworICBjaGFyICpwb29sbmFtZTsKKyAgY2hhciAqcG9vbGZzOworICBjaGFyICptbnRf
cG9pbnQ7CisKKyAgbW50X3BvaW50ID0gZmluZF9tb3VudF9wb2ludF9mcm9tX2RpciAoZGlyKTsK
KyAgZmluZF96cG9vbF9mcm9tX21vdW50X3BvaW50IChtbnRfcG9pbnQsICZwb29sbmFtZSwgJnBv
b2xmcyk7CiAgIGlmICghIHBvb2xuYW1lKQotICAgIHJldHVybiBOVUxMOwotCi0gIHNsYXNoID0g
c3RyY2hyIChwb29sbmFtZSwgJy8nKTsKLSAgaWYgKHNsYXNoKQogICAgIHsKLSAgICAgICpzbGFz
aCA9ICdcMCc7Ci0gICAgICBwb29sZnMgPSBzbGFzaCArIDE7CisgICAgICBmcmVlIChtbnRfcG9p
bnQpOworICAgICAgcmV0dXJuIE5VTEw7CiAgICAgfQogCiAgIHsKQEAgLTMwMCw2ICszMTUsOCBA
QAogICB9CiAKICAgZnJlZSAocG9vbG5hbWUpOworICBpZiAocG9vbGZzKQorICAgIGZyZWUgKHBv
b2xmcyk7CiAKICAgcmV0dXJuIGRldmljZTsKIH0KCj09PSBtb2RpZmllZCBmaWxlICdrZXJuL2Vt
dS9taXNjLmMnCi0tLSBrZXJuL2VtdS9taXNjLmMJMjAxMC0wNi0wNyAyMTo0MTo1NSArMDAwMAor
Kysga2Vybi9lbXUvbWlzYy5jCTIwMTAtMDctMjkgMTY6MTQ6MDIgKzAwMDAKQEAgLTIyNSwxNiAr
MjI1LDI0IEBACiB7CiAgIHN0cnVjdCBzdGF0IHN0OwogICBjaGFyICpwLCAqYnVmLCAqYnVmMiwg
KmJ1ZjM7CisgIGNoYXIgKm1udF9wb2ludCwgKnBvb2xuYW1lID0gTlVMTCwgKnBvb2xmcyA9IE5V
TEwsICpyZXQ7CiAgIHVpbnRwdHJfdCBvZmZzZXQgPSAwOwogICBkZXZfdCBudW07CiAgIHNpemVf
dCBsZW47CiAKICAgLyogY2Fub25pY2FsaXplLiAgKi8KICAgcCA9IGNhbm9uaWNhbGl6ZV9maWxl
X25hbWUgKHBhdGgpOwotCiAgIGlmIChwID09IE5VTEwpCiAgICAgZ3J1Yl91dGlsX2Vycm9yICgi
ZmFpbGVkIHRvIGdldCBjYW5vbmljYWwgcGF0aCBvZiAlcyIsIHBhdGgpOwogCisgIC8qIEZvciBa
RlMgc3ViLXBvb2wgZmlsZXN5c3RlbXMsIGNvdWxkIGJlIGV4dGVuZGVkIHRvIG90aGVycyAoYnRy
ZnM/KS4gICovCisgIG1udF9wb2ludCA9IGZpbmRfbW91bnRfcG9pbnRfZnJvbV9kaXIgKHApOwor
ICBpZiAobW50X3BvaW50KQorICAgIHsKKyAgICAgIGZpbmRfenBvb2xfZnJvbV9tb3VudF9wb2lu
dCAobW50X3BvaW50LCAmcG9vbG5hbWUsICZwb29sZnMpOworICAgICAgZnJlZSAobW50X3BvaW50
KTsKKyAgICB9CisKICAgbGVuID0gc3RybGVuIChwKSArIDE7CiAgIGJ1ZiA9IHhzdHJkdXAgKHAp
OwogICBmcmVlIChwKTsKQEAgLTMxMyw3ICszMjEsMTUgQEAKICAgICAgIGxlbi0tOwogICAgIH0K
IAotICByZXR1cm4gYnVmMzsKKyAgaWYgKHBvb2xmcykKKyAgICB7CisgICAgICByZXQgPSB4YXNw
cmludGYgKCIvJXNAJXMiLCBwb29sZnMsIGJ1ZjMpOworICAgICAgZnJlZSAoYnVmMyk7CisgICAg
fQorICBlbHNlCisgICAgcmV0ID0gYnVmMzsKKworICByZXR1cm4gcmV0OwogfQogCiAjaWZkZWYg
SEFWRV9ERVZJQ0VfTUFQUEVSCgo=
--00163683177614a3ec048c892f8f--

