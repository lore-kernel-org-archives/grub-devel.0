Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbcnE-0006aq-NJ
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 12:04:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbcnD-0006Z3-0d
	for grub-devel@gnu.org; Thu, 13 Aug 2009 12:04:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mbcn8-0006Wl-6y
	for grub-devel@gnu.org; Thu, 13 Aug 2009 12:04:42 -0400
Received: from [199.232.76.173] (port=36838 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mbcn7-0006Wg-Vh
	for grub-devel@gnu.org; Thu, 13 Aug 2009 12:04:38 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:42995)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mbcn7-0001UK-G2
	for grub-devel@gnu.org; Thu, 13 Aug 2009 12:04:37 -0400
Received: by fxm1 with SMTP id 1so670057fxm.31
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 09:04:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=DlZD/JnZl6ik/EFoeM5GJjltwcXoWpRKp2OXABLqvmg=;
	b=eZENjvD5ATD+gCcfYnDlPK96tmCu/IVMPV9ynAuXmRLQdi5m9lSVVvALGitWMKu1pK
	aM2otNtOoFOnhX9tnxQaIqkKFvVuIgJSuPO5jic2wD28lSdQFnKBkIAnDFhtQoOaTH/y
	pm8XxhXD4dfkcmv6/Ts806Om+vNPLt0Bdthtk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=sFEIb3FX2PvNZsL6y8kxJoJa+P5w/hzzM7GMZuDzrFJKcF7cZtfrqeK5rPauAqLR0t
	2G/ucZN79i85FM09VR5BRDd43Xr9TTwiGhfAqI0OcNt0+sdczQf/sMmWd0FyN/3fpnJt
	PAS5OqF1ElnTTKVhv8MBWH1GlNyTMH4CHq3t4=
MIME-Version: 1.0
Received: by 10.204.78.195 with SMTP id m3mr283803bkk.150.1250179475144; Thu, 
	13 Aug 2009 09:04:35 -0700 (PDT)
Date: Thu, 13 Aug 2009 18:04:35 +0200
Message-ID: <d7ead6de0908130904k5962ca12i75607a0b589ee6f9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485f7921885816504710817c7
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 2/2] Handle group offsets in UFS1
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
X-List-Received-Date: Thu, 13 Aug 2009 16:04:43 -0000

--001485f7921885816504710817c7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001485f7921885816504710817c7
Content-Type: application/octet-stream; name=ufsfix
Content-Disposition: attachment; filename=ufsfix
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fybokwcr0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA4ZTEzNzc1Li5iZTJlY2Ew
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTIgQEAK
IDIwMDktMDgtMTMgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CUhhbmRsZSBncm91cCBvZmZzZXQgb24gVUZTMS4KKworCSogZnMvdWZzLmMgKGdydWJfdWZzX3Ni
bG9jayk6IE5ldyBmaWVsZCAnY3lsZ19tYXNrJy4KKwkoZ3J1Yl91ZnNfcmVhZF9pbm9kZSkgWyFN
T0RFX1VGUzJdOiBoYW5kbGUgY3lsZ19vZmZzZXQgYW5kIGN5bGdfbWFzay4KKwkKKzIwMDktMDgt
MTMgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKwogCVNwbGl0IHVm
cy5tb2QgaW50byB1ZnMxLm1vZCBhbmQgdWZzMi5tb2QuCiAKIAkqIGNvbmYvY29tbW9uLnJtayAo
Z3J1Yl9wcm9iZV9TT1VSQ0VTKTogQWRkIGZzL3VmczIuYy4KZGlmZiAtLWdpdCBhL2ZzL3Vmcy5j
IGIvZnMvdWZzLmMKaW5kZXggN2YyNTRhZi4uMTM3MjdmOCAxMDA2NDQKLS0tIGEvZnMvdWZzLmMK
KysrIGIvZnMvdWZzLmMKQEAgLTg4LDcgKzg4LDcgQEAgc3RydWN0IGdydWJfdWZzX3NibG9jawog
CiAgIC8qIFRoZSBzdGFydCBvZiB0aGUgY3lsaW5kZXIgZ3JvdXAuICAqLwogICBncnViX3VpbnQz
Ml90IGN5bGdfb2Zmc2V0OwotICBncnViX3VpbnQ4X3QgdW51c2VkM1s0XTsKKyAgZ3J1Yl91aW50
MzJfdCBjeWxnX21hc2s7CiAKICAgZ3J1Yl91aW50MzJfdCBtdGltZTsKICAgZ3J1Yl91aW50OF90
IHVudXNlZDRbMTJdOwpAQCAtMzYwLDYgKzM2MCwxMSBAQCBncnViX3Vmc19yZWFkX2lub2RlIChz
dHJ1Y3QgZ3J1Yl91ZnNfZGF0YSAqZGF0YSwgaW50IGlubywgY2hhciAqaW5vZGUpCiAgIC8qIFRo
ZSBmaXJzdCBibG9jayBvZiB0aGUgZ3JvdXAuICAqLwogICBpbnQgZ3JwYmxrID0gZ3JvdXAgKiAo
Z3J1Yl9sZV90b19jcHUzMiAoc2Jsb2NrLT5mcmFnc19wZXJfZ3JvdXApKTsKIAorI2lmbmRlZiBN
T0RFX1VGUzIKKyAgZ3JwYmxrICs9IGdydWJfbGVfdG9fY3B1MzIgKHNibG9jay0+Y3lsZ19vZmZz
ZXQpCisgICAgKiAoZ3JvdXAgJiAofmdydWJfbGVfdG9fY3B1MzIgKHNibG9jay0+Y3lsZ19tYXNr
KSkpOworI2VuZGlmCisKICAgaWYgKCFpbm9kZSkKICAgICB7CiAgICAgICBpbm9kZSA9IChjaGFy
ICopICZkYXRhLT5pbm9kZTsK
--001485f7921885816504710817c7--


