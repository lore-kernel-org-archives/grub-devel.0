Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OsrAc-0001eY-DS
	for mharc-grub-devel@gnu.org; Tue, 07 Sep 2010 01:56:38 -0400
Received: from [140.186.70.92] (port=33730 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OsrAY-0001eL-OQ
	for grub-devel@gnu.org; Tue, 07 Sep 2010 01:56:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OsrAX-0003vf-JC
	for grub-devel@gnu.org; Tue, 07 Sep 2010 01:56:34 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:37529)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OsrAX-0003vW-An
	for grub-devel@gnu.org; Tue, 07 Sep 2010 01:56:33 -0400
Received: by eyh5 with SMTP id 5so2597522eyh.0
	for <grub-devel@gnu.org>; Mon, 06 Sep 2010 22:56:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=cG2+XK7EedNVnsCCdc43gYIenqzPuFnastyrm1ieg2Y=;
	b=lq81Kt4ihvGLT2q7rxvbx85Et4hRZVhf1MnRKPyefdYn64VFPbD10tHoxqLri5ZyuG
	onYXUSHNiM4EAiGLPgTaDnI3fyAgbFPEJOgx3L0j3Y5FChL3AL1wMCheSt+jXRAzGQIl
	36lL/COLTZPbe96GSvzHaxbSKpQcUMyxtaJxQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=NAJZRkfy9RIkFAPHTEyoq+miBweISve3CXIjOXl218hRy+uy40mJx1n96yDQPEQqVY
	pDfaT9igr037oj1T9RETGXBs6axXdU4x9IKM6tHRI++G+6lf4C35aw/dmZEQJThyKJeo
	o2XgHhUPi+KECTxkLngJPvaYKz/Y6uVBMPhaw=
Received: by 10.213.19.18 with SMTP id y18mr851041eba.55.1283838992293; Mon,
	06 Sep 2010 22:56:32 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.14.127.67 with HTTP; Mon, 6 Sep 2010 22:56:12 -0700 (PDT)
From: BVK Chaitanya <bvk.groups@gmail.com>
Date: Tue, 7 Sep 2010 11:26:12 +0530
Message-ID: <AANLkTikfbw_EZZGP6G_WoFOhLRv+VFwqGMLr43XHey=D@mail.gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174bdfe215a23c048fa50f5c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Catch syntax errors in grub-mkconfig before installing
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
X-List-Received-Date: Tue, 07 Sep 2010 05:56:36 -0000

--0015174bdfe215a23c048fa50f5c
Content-Type: text/plain; charset=ISO-8859-1

Hi,


Attached patch adds long pending feature:  Use grub-script-check tool
to detect any syntax errors in generated config files (by
grub-mkconfig) before copying it to the destination.




bvk.chaitanya

--0015174bdfe215a23c048fa50f5c
Content-Type: text/x-diff; charset=US-ASCII; name="check-mkconfig.patch"
Content-Disposition: attachment; filename="check-mkconfig.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gdsc9k4a0

PT09IG1vZGlmaWVkIGZpbGUgJ3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbicKLS0tIHV0aWwvZ3J1Yi1t
a2NvbmZpZy5pbgkyMDEwLTA2LTI5IDE1OjIwOjQ5ICswMDAwCisrKyB1dGlsL2dydWItbWtjb25m
aWcuaW4JMjAxMC0wOS0wNyAwNTo0NDo0NyArMDAwMApAQCAtMzE0LDggKzMxNCwxNSBAQAogZG9u
ZQogCiBpZiB0ZXN0ICJ4JHtncnViX2NmZ30iICE9ICJ4IiA7IHRoZW4KLSAgIyBub25lIG9mIHRo
ZSBjaGlsZHJlbiBhYm9ydGVkIHdpdGggZXJyb3IsIGluc3RhbGwgdGhlIG5ldyBncnViLmNmZwot
ICBtdiAtZiAke2dydWJfY2ZnfS5uZXcgJHtncnViX2NmZ30KKyAgaWYgISBncnViLXNjcmlwdC1j
aGVjayAke2dydWJfY2ZnfS5uZXcgMj4vZGV2L251bGw7IHRoZW4KKyAgICBlY2hvICJTeW50YXgg
ZXJyb3JzIGFyZSBkZXRlY3RlZCBpbiBnZW5lcmF0ZWQgR1JVQiBjb25maWcgZmlsZS4iID4mMgor
ICAgIGVjaG8gIkVuc3VyZSB0aGF0IHRoZXJlIGFyZSBubyBlcnJvcnMgaW4gL2V0Yy9kZWZhdWx0
L2dydWIiID4mMgorICAgIGVjaG8gImFuZCAvZXRjL2dydWIuZC8qIGZpbGVzIG9yIHBsZWFzZSBm
aWxlIGEgYnVnIHJlcG9ydCB3aXRoIiA+JjIKKyAgICBlY2hvICIke2dydWJfY2ZnfS5uZXcgZmls
ZSBhdHRhY2hlZC4iID4mMgorICBlbHNlCisgICAgIyBub25lIG9mIHRoZSBjaGlsZHJlbiBhYm9y
dGVkIHdpdGggZXJyb3IsIGluc3RhbGwgdGhlIG5ldyBncnViLmNmZworICAgIG12IC1mICR7Z3J1
Yl9jZmd9Lm5ldyAke2dydWJfY2ZnfQorICBmaQogZmkKIAogZWNobyAiZG9uZSIgPiYyCgo=
--0015174bdfe215a23c048fa50f5c--

