Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWuw6-0000bx-8W
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 12:26:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWuw4-0000ZI-Ql
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:26:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWuw0-0000SQ-R2
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:26:24 -0400
Received: from [199.232.76.173] (port=40449 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWuw0-0000SB-Kx
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:26:20 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:37998)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWuw0-0003FJ-6X
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:26:20 -0400
Received: by fxm26 with SMTP id 26so188081fxm.42
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 09:26:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=u0H5XP2RjgAbG29GMUVB9foh+2V7Qyw3gHeRN3rGZ2Y=;
	b=Q+qmtoMeMcaX+AI7arUtBn0sdLDx8HtFRAaFgVGYUu3dHf2fRqDC100p9TO+bYUmJr
	FtWxj3QPtcFpi59e/r7mj0vdIDKuf5DqZ/sArk5dc9F8HIg1u/yQnQEZtJy+SwLZY4kc
	euSzalUeMEbu6sU8vdyLo6xNzby0BhzbkKnmg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=nIOrqpU3JdluoLSG52MXuVqxJzMOk5luqGDoyeuiOlgWMKa+JLUoEx1EQ+b/zNVJM1
	BKIvAtzdCRuFsSwYP/w80B3DsY5usUJFY3r0nwt+bCTcjqikkCzwZPzW220LkiAJk7oC
	GFAvm10F1ya8fDIZlrkpqGfjJoR6IbTOux0SM=
MIME-Version: 1.0
Received: by 10.204.103.12 with SMTP id i12mr3015147bko.192.1249057579432; 
	Fri, 31 Jul 2009 09:26:19 -0700 (PDT)
Date: Fri, 31 Jul 2009 18:26:19 +0200
Message-ID: <d7ead6de0907310926q7edb2e96ue0ab4d571f7ca7cf@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a3d4537bf3047002e190
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Fix hexdump not to duplicate code with kern/partition.c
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
X-List-Received-Date: Fri, 31 Jul 2009 16:26:25 -0000

--001636c5a3d4537bf3047002e190
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Splitted from nested partition patch

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5a3d4537bf3047002e190
Content-Type: text/plain; charset=US-ASCII; name="hexdump.diff"
Content-Disposition: attachment; filename="hexdump.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxt4ma6s0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBlNTUzODI4Li5lOTg3YWY2
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOCBAQAor
MjAwOS0wNi0wOCAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiBjb21tYW5kcy9oZXhkdW1wLmMgKGdydWJfY21kX2hleGR1bXApOiBVc2UgZ3J1Yl9kaXNrX3Jl
YWQgaW5zdGVhZAorCW9mIGhvbWVncm93biBjb2RlLgorCiAyMDA5LTA3LTMxICBWbGFkaW1pciBT
ZXJiaW5lbmtvICA8cGhjb2RlckBnbWFpbC5jb20+CiAKIAkqIHBhcnRtYXAvcGMuYyAocGNfcGFy
dGl0aW9uX21hcF9pdGVyYXRlKTogQ2hlY2sgdGhhdCBib290IGZsYWdzIGFyZQpkaWZmIC0tZ2l0
IGEvY29tbWFuZHMvaGV4ZHVtcC5jIGIvY29tbWFuZHMvaGV4ZHVtcC5jCmluZGV4IDBlNTYwYzAu
LmY1OWJhMzYgMTAwNjQ0Ci0tLSBhL2NvbW1hbmRzL2hleGR1bXAuYworKysgYi9jb21tYW5kcy9o
ZXhkdW1wLmMKQEAgLTIyLDcgKzIyLDYgQEAKICNpbmNsdWRlIDxncnViL2Rpc2suaD4KICNpbmNs
dWRlIDxncnViL21pc2MuaD4KICNpbmNsdWRlIDxncnViL2d6aW8uaD4KLSNpbmNsdWRlIDxncnVi
L3BhcnRpdGlvbi5oPgogI2luY2x1ZGUgPGdydWIvbGliL2hleGR1bXAuaD4KICNpbmNsdWRlIDxn
cnViL2V4dGNtZC5oPgogCkBAIC02MiwyNSArNjEsMjAgQEAgZ3J1Yl9jbWRfaGV4ZHVtcCAoZ3J1
Yl9leHRjbWRfdCBjbWQsIGludCBhcmdjLCBjaGFyICoqYXJncykKICAgICAgIGlmICghIGRpc2sp
CiAgICAgICAgIHJldHVybiAwOwogCi0gICAgICBpZiAoZGlzay0+cGFydGl0aW9uKQotICAgICAg
ICBza2lwICs9IGdydWJfcGFydGl0aW9uX2dldF9zdGFydCAoZGlzay0+cGFydGl0aW9uKSA8PCBH
UlVCX0RJU0tfU0VDVE9SX0JJVFM7Ci0KICAgICAgIHNlY3RvciA9IChza2lwID4+IChHUlVCX0RJ
U0tfU0VDVE9SX0JJVFMgKyAyKSkgKiA0OwogICAgICAgb2ZzID0gc2tpcCAmIChHUlVCX0RJU0tf
U0VDVE9SX1NJWkUgKiA0IC0gMSk7CiAgICAgICB3aGlsZSAobGVuZ3RoKQogICAgICAgICB7Ci0g
ICAgICAgICAgZ3J1Yl9zaXplX3QgbGVuLCBuOworICAgICAgICAgIGdydWJfc2l6ZV90IGxlbjsK
IAogICAgICAgICAgIGxlbiA9IGxlbmd0aDsKLSAgICAgICAgICBpZiAob2ZzICsgbGVuID4gc2l6
ZW9mIChidWYpKQotICAgICAgICAgICAgbGVuID0gc2l6ZW9mIChidWYpIC0gb2ZzOworICAgICAg
ICAgIGlmIChsZW4gPiBzaXplb2YgKGJ1ZikpCisgICAgICAgICAgICBsZW4gPSBzaXplb2YgKGJ1
Zik7CiAKLSAgICAgICAgICBuID0gKChvZnMgKyBsZW4gKyBHUlVCX0RJU0tfU0VDVE9SX1NJWkUg
LSAxKQotICAgICAgICAgICAgICAgPj4gR1JVQl9ESVNLX1NFQ1RPUl9CSVRTKTsKLSAgICAgICAg
ICBpZiAoZGlzay0+ZGV2LT5yZWFkIChkaXNrLCBzZWN0b3IsIG4sIGJ1ZikpCisgICAgICAgICAg
aWYgKGdydWJfZGlza19yZWFkIChkaXNrLCBzZWN0b3IsIG9mcywgbGVuLCBidWYpKQogICAgICAg
ICAgICAgYnJlYWs7CiAKLSAgICAgICAgICBoZXhkdW1wIChza2lwLCAmYnVmW29mc10sIGxlbik7
CisgICAgICAgICAgaGV4ZHVtcCAoc2tpcCwgYnVmLCBsZW4pOwogCiAgICAgICAgICAgb2ZzID0g
MDsKICAgICAgICAgICBza2lwICs9IGxlbjsK
--001636c5a3d4537bf3047002e190--


