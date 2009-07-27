Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVZEe-0005jk-1F
	for mharc-grub-devel@gnu.org; Mon, 27 Jul 2009 19:04:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVZEb-0005in-Rg
	for grub-devel@gnu.org; Mon, 27 Jul 2009 19:03:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVZEX-0005gF-Fx
	for grub-devel@gnu.org; Mon, 27 Jul 2009 19:03:57 -0400
Received: from [199.232.76.173] (port=52062 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVZEX-0005g0-0L
	for grub-devel@gnu.org; Mon, 27 Jul 2009 19:03:53 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:47400)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVZEW-0006mc-6K
	for grub-devel@gnu.org; Mon, 27 Jul 2009 19:03:52 -0400
Received: by bwz17 with SMTP id 17so2368132bwz.42
	for <grub-devel@gnu.org>; Mon, 27 Jul 2009 16:03:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=/u31JGO5XqLO7TftwhHhKNtkBOp45WrBwgCzrPskQHQ=;
	b=mBmFkhrbSsR0ki0SFFEIAdRO+P/i3qV9QsI73I9+Za301IcXqPHmypiwMo/pPhlyR4
	f+M71IxBN8HVh01XN0gfkZprZGWKe1ZugWG6Mpa7nTBAQwer1GRvA8gYxIurK6W2ubqU
	UmSwvlHpNcm+EGU85M6We1NNgSE8X6F0Js+7M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=G+6dsnxeqr/iRrjzmm8whOuhaojgwBW+p80xmxYnt1d1jaeWqc9PbDtfVuIpcXppyi
	YEm+il/nlc1JDR26r2wQ+SzhCzZOWfrt/JWcrzDszZrRGkr5M9vYqQPaVbpcaDNq4Gkt
	FSjlcwPx67DlCh0dYlCONg1EtKwGhq2TgXM8Y=
MIME-Version: 1.0
Received: by 10.204.55.201 with SMTP id v9mr3572512bkg.54.1248735831192; Mon, 
	27 Jul 2009 16:03:51 -0700 (PDT)
Date: Tue, 28 Jul 2009 01:03:51 +0200
Message-ID: <d7ead6de0907271603w4d9c231cwf72c1cae16f9b64a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5a70fa2f458046fb7f710
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Fix CPUID documentation and return values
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
X-List-Received-Date: Mon, 27 Jul 2009 23:03:58 -0000

--001636c5a70fa2f458046fb7f710
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. CPUID command currently doesn't return a real grub_err_t and
errors aren't set which doesn't fit in grub2's design.
Addirionally "help cpuid" doesn't give really useful info. So for
future expandability and less confusion I propose the attached patch
partially based on original patch by Robert Millan

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5a70fa2f458046fb7f710
Content-Type: text/plain; charset=US-ASCII; name="cpuid.diff"
Content-Disposition: attachment; filename="cpuid.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxnt11xa0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA3NTJiZGU4Li5hYjc1OGVi
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTIgQEAK
KzIwMDktMDctMjcgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKzIw
MDktMDctMjcgIFJvYmVydCBNaWxsYW4gIDxybWguZ3J1YkBheWJhYnR1LmNvbT4KKworCUZpeCBj
cHVpZCBjb21tYW5kLgorCisJKiBjb21tYW5kcy9pMzg2L2NwdWlkLmMgKG9wdGlvbnMpOiBOZXcg
dmFyaWFibGUuCisJKGdydWJfY21kX2NwdWlkKTogUmV0dXJuIHJlYWwgZXJyb3IuCisJKEdSVUJf
TU9EX0lOSVQoY3B1aWQpKTogRGVjbGFyZSBvcHRpb25zLgorCiAyMDA5LTA3LTI1ICBGZWxpeCBa
aWVsY2tlICA8ZnppZWxja2VAei01MS5kZT4KIAogCSoga2Vybi9maWxlLmMgKGdydWJfZmlsZV9v
cGVuKTogUmV2ZXJ0IHRvIHByZXZpb3VzIGNoZWNrIHdpdGgKZGlmZiAtLWdpdCBhL2NvbW1hbmRz
L2kzODYvY3B1aWQuYyBiL2NvbW1hbmRzL2kzODYvY3B1aWQuYwppbmRleCBiODBiMTRjLi43MWYz
M2VmIDEwMDY0NAotLS0gYS9jb21tYW5kcy9pMzg2L2NwdWlkLmMKKysrIGIvY29tbWFuZHMvaTM4
Ni9jcHVpZC5jCkBAIC0yMywyNSArMjMsMzMgQEAKICNpbmNsdWRlIDxncnViL21tLmg+CiAjaW5j
bHVkZSA8Z3J1Yi9lbnYuaD4KICNpbmNsdWRlIDxncnViL2NvbW1hbmQuaD4KKyNpbmNsdWRlIDxn
cnViL2V4dGNtZC5oPgogCiAjZGVmaW5lIGNwdWlkKG51bSxhLGIsYyxkKSBcCiAgIGFzbSB2b2xh
dGlsZSAoInhjaGdsICUlZWJ4LCAlMTsgY3B1aWQ7IHhjaGdsICUlZWJ4LCAlMSIgXAogCQk6ICI9
YSIgKGEpLCAiPXIiIChiKSwgIj1jIiAoYyksICI9ZCIgKGQpICBcCiAJCTogIjAiIChudW0pKQog
CitzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRpb25zW10gPQorICB7Cisg
ICAgeyJsb25nLW1vZGUiLCAnbCcsIDAsICJjaGVjayBmb3IgbG9uZyBtb2RlIGZsYWcgKGRlZmF1
bHQpIiwgMCwgMH0sCisgICAgezAsIDAsIDAsIDAsIDAsIDB9CisgIH07CisKICNkZWZpbmUgYml0
X0xNICgxIDw8IDI5KQogCiBzdGF0aWMgdW5zaWduZWQgY2hhciBoYXNfbG9uZ21vZGUgPSAwOwog
CiBzdGF0aWMgZ3J1Yl9lcnJfdAotZ3J1Yl9jbWRfY3B1aWQgKHN0cnVjdCBncnViX2NvbW1hbmQg
KmNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCi0JICAgICAgIGludCBhcmdjIF9fYXR0cmli
dXRlX18gKCh1bnVzZWQpKSwKLQkgICAgICAgY2hhciAqKmFyZ3MgX19hdHRyaWJ1dGVfXyAoKHVu
dXNlZCkpKQorZ3J1Yl9jbWRfY3B1aWQgKGdydWJfZXh0Y21kX3QgY21kIF9fYXR0cmlidXRlX18g
KCh1bnVzZWQpKSwKKwkJaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAorCQljaGFy
ICoqYXJncyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCiB7Ci0gIHJldHVybiAhaGFzX2xvbmdt
b2RlOworICByZXR1cm4gaGFzX2xvbmdtb2RlID8gR1JVQl9FUlJfTk9ORQorICAgIDogZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfVEVTVF9GQUlMVVJFLCAiZmFsc2UiKTsKIH0KIAotc3RhdGljIGdydWJf
Y29tbWFuZF90IGNtZDsKK3N0YXRpYyBncnViX2V4dGNtZF90IGNtZDsKIAogR1JVQl9NT0RfSU5J
VChjcHVpZCkKIHsKQEAgLTc4LDExICs4NiwxMSBAQCBHUlVCX01PRF9JTklUKGNwdWlkKQogZG9u
ZToKICNlbmRpZgogCi0gIGNtZCA9IGdydWJfcmVnaXN0ZXJfY29tbWFuZCAoImNwdWlkIiwgZ3J1
Yl9jbWRfY3B1aWQsCi0JCQkgICAgICAgMCwgIkNoZWNrIGZvciBDUFUgZmVhdHVyZXMiKTsKKyAg
Y21kID0gZ3J1Yl9yZWdpc3Rlcl9leHRjbWQgKCJjcHVpZCIsIGdydWJfY21kX2NwdWlkLCBHUlVC
X0NPTU1BTkRfRkxBR19CT1RILAorCQkJICAgICAgImNwdWlkIFstbF0iLCAiQ2hlY2sgZm9yIENQ
VSBmZWF0dXJlcyIsIG9wdGlvbnMpOwogfQogCiBHUlVCX01PRF9GSU5JKGNwdWlkKQogewotICBn
cnViX3VucmVnaXN0ZXJfY29tbWFuZCAoY21kKTsKKyAgZ3J1Yl91bnJlZ2lzdGVyX2V4dGNtZCAo
Y21kKTsKIH0K
--001636c5a70fa2f458046fb7f710--


