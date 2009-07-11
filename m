Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPV6z-0006Y1-Bd
	for mharc-grub-devel@gnu.org; Sat, 11 Jul 2009 01:27:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPV6v-0006VA-Hc
	for grub-devel@gnu.org; Sat, 11 Jul 2009 01:26:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPV6q-0006Pj-Dy
	for grub-devel@gnu.org; Sat, 11 Jul 2009 01:26:56 -0400
Received: from [199.232.76.173] (port=54084 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPV6q-0006PT-4r
	for grub-devel@gnu.org; Sat, 11 Jul 2009 01:26:52 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:44858)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MPV6p-0000ob-I4
	for grub-devel@gnu.org; Sat, 11 Jul 2009 01:26:51 -0400
Received: by pxi31 with SMTP id 31so916976pxi.14
	for <grub-devel@gnu.org>; Fri, 10 Jul 2009 22:26:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=qC600uV/fkm+5cNpLn9C4Ynk2QNl1igPNpbb8juOGnE=;
	b=jFd/tlROCifuzN18Q6hvgCs4f+D8Cn7Spm6KY3tGAV9wpjsOJRO2Nt/pmP7CXHm2K1
	mujntGiWjAQ/HrGMSJpNBYU6JyZiI7IsDWqqXBO78bcR80H+z4P80EoBvo/PadpGi0S6
	PL2Rf4FF7bgiCV8yALxFg9xbBqS6dOhaj5pqE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=hmyBlARb+qiXIszybxlaFAStQ0veyY5qmmvZVV2bJuD/rqFYtqtjAK8jiERUa9PZ24
	+OZIO2mlZztpLwKFeHN7YbPv8WAkhM1MPPY4Vqo+T8RioG0WOkD1aAbelb6SC048Tpux
	P9YsDqI6Y+n4EZgZQ1JzrMtXYv2ACICpSyn1E=
MIME-Version: 1.0
Received: by 10.115.54.7 with SMTP id g7mr4405448wak.147.1247290010461; Fri, 
	10 Jul 2009 22:26:50 -0700 (PDT)
Date: Sat, 11 Jul 2009 13:26:50 +0800
Message-ID: <ca0f59980907102226h4bbd0efby609982fe117e1e15@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00163645759401676c046e6756cf
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] hidemenu fix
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
X-List-Received-Date: Sat, 11 Jul 2009 05:26:57 -0000

--00163645759401676c046e6756cf
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

This patch moves the screen init code from reader to menu, so that
hidemenu would work as before. A minor side effect is that if grub.cfg
is not found, the "GNU GRUB" header would not be printed, but I guess
this is not an issue.

-- 
Bean

--00163645759401676c046e6756cf
Content-Type: text/x-patch; charset=US-ASCII; name="hidemenu.diff"
Content-Disposition: attachment; filename="hidemenu.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fwzvyx260

ZGlmZiAtLWdpdCBhL2tlcm4vcmVzY3VlX3JlYWRlci5jIGIva2Vybi9yZXNjdWVfcmVhZGVyLmMK
aW5kZXggMmEwNmYzZi4uMGI3MzhkMSAxMDA2NDQKLS0tIGEva2Vybi9yZXNjdWVfcmVhZGVyLmMK
KysrIGIva2Vybi9yZXNjdWVfcmVhZGVyLmMKQEAgLTI2LDEzICsyNiw2IEBACiAKIHN0YXRpYyBj
aGFyIGxpbmVidWZbR1JVQl9SRVNDVUVfQlVGX1NJWkVdOwogCi1zdGF0aWMgZ3J1Yl9lcnJfdAot
Z3J1Yl9yZXNjdWVfaW5pdCAodm9pZCkKLXsKLSAgZ3J1Yl9wcmludGYgKCJFbnRlcmluZyByZXNj
dWUgbW9kZS4uLlxuIik7Ci0gIHJldHVybiAwOwotfQotCiAvKiBQcm9tcHQgdG8gaW5wdXQgYSBj
b21tYW5kIGFuZCByZWFkIHRoZSBsaW5lLiAgKi8KIHN0YXRpYyBncnViX2Vycl90CiBncnViX3Jl
c2N1ZV9yZWFkX2xpbmUgKGNoYXIgKipsaW5lLCBpbnQgY29udCkKQEAgLTc3LDcgKzcwLDYgQEAg
Z3J1Yl9yZXNjdWVfcmVhZF9saW5lIChjaGFyICoqbGluZSwgaW50IGNvbnQpCiBzdGF0aWMgc3Ry
dWN0IGdydWJfcmVhZGVyIGdydWJfcmVzY3VlX3JlYWRlciA9CiAgIHsKICAgICAubmFtZSA9ICJy
ZXNjdWUiLAotICAgIC5pbml0ID0gZ3J1Yl9yZXNjdWVfaW5pdCwKICAgICAucmVhZF9saW5lID0g
Z3J1Yl9yZXNjdWVfcmVhZF9saW5lCiAgIH07CiAKZGlmZiAtLWdpdCBhL25vcm1hbC9tYWluLmMg
Yi9ub3JtYWwvbWFpbi5jCmluZGV4IDdmNjMzNmUuLjg0ZTI1ZjkgMTAwNjQ0Ci0tLSBhL25vcm1h
bC9tYWluLmMKKysrIGIvbm9ybWFsL21haW4uYwpAQCAtNDc0LDE0ICs0NzQsNyBAQCBncnViX2Nt
ZGxpbmVfcnVuIChpbnQgbmVzdGVkKQogICBncnViX3JlYWRlcl90IHJlYWRlciA9IGdydWJfcmVh
ZGVyX2dldF9jdXJyZW50ICgpOwogCiAgIHJlYWRlcl9uZXN0ZWQgPSBuZXN0ZWQ7Ci0gIGlmIChy
ZWFkZXItPmluaXQpCi0gICAgcmVhZGVyLT5pbml0ICgpOwotICBncnViX3JlYWRlcl9sb29wICgw
KTsKLX0KIAotc3RhdGljIGdydWJfZXJyX3QKLWdydWJfbm9ybWFsX3JlYWRlcl9pbml0ICh2b2lk
KQotewogICBncnViX25vcm1hbF9pbml0X3BhZ2UgKCk7CiAgIGdydWJfc2V0Y3Vyc29yICgxKTsK
IApAQCAtNDkxLDcgKzQ4NCw3IEBAIGdydWJfbm9ybWFsX3JlYWRlcl9pbml0ICh2b2lkKQogICAg
ZGV2aWNlL2ZpbGUgY29tcGxldGlvbnMuJXMgXVxuXG4iLAogCSAgICAgICByZWFkZXJfbmVzdGVk
ID8gIiBFU0MgYXQgYW55IHRpbWUgZXhpdHMuIiA6ICIiKTsKIAotICByZXR1cm4gMDsKKyAgZ3J1
Yl9yZWFkZXJfbG9vcCAoMCk7CiB9CiAKIHN0YXRpYyBjaGFyIGNtZGxpbmVbR1JVQl9NQVhfQ01E
TElORV07CkBAIC01MjQsNyArNTE3LDYgQEAgZ3J1Yl9ub3JtYWxfcmVhZF9saW5lIChjaGFyICoq
bGluZSwgaW50IGNvbnQpCiBzdGF0aWMgc3RydWN0IGdydWJfcmVhZGVyIGdydWJfbm9ybWFsX3Jl
YWRlciA9CiAgIHsKICAgICAubmFtZSA9ICJub3JtYWwiLAotICAgIC5pbml0ID0gZ3J1Yl9ub3Jt
YWxfcmVhZGVyX2luaXQsCiAgICAgLnJlYWRfbGluZSA9IGdydWJfbm9ybWFsX3JlYWRfbGluZQog
ICB9OwogCg==
--00163645759401676c046e6756cf--


