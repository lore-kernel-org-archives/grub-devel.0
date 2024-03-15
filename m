Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E45EC54E67
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 18:43:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlCWq-0003UK-Bj; Fri, 15 Mar 2024 14:43:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlCWo-0003U4-NW
 for grub-devel@gnu.org; Fri, 15 Mar 2024 14:43:38 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlCWn-0002Nj-8e
 for grub-devel@gnu.org; Fri, 15 Mar 2024 14:43:38 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2d476d7972aso33103251fa.1
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 11:43:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710528215; x=1711133015; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=6SlBg+pgxrACOpzj015miq/numAvBcMjMYW4Cz9O9+c=;
 b=cLGoFs6hy8jZ5SYSr8aUM7H9VQVFOHK6DFI5MheNxkRl7oOnYUb2oAKkSZ/DrLtoMJ
 OUXNAPSkHREjj+XUFgtjqif1Li1+oD7H3HUU3OL3zaavpAG+DhkrhXEbZgEA2CTpkZ2+
 nAknag56l8H7zpFOHl0tVjDI6E/2jhJr0/Sjfwf16g4x6gPgthv2Pb2iu3x9W96RhU80
 f5tMyuYF+k/cOkNHk16Z2/OLVQmNVduBRCSMMbBZjfluO93MipS4zoCmwDTtZzqcIUga
 83wI0XgyjFmeT2Qc+cQSHIuCOvpJ8KPR23g/7ESws2TO/3x03QxxXimtNvWv7fdOEW67
 65tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710528215; x=1711133015;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=6SlBg+pgxrACOpzj015miq/numAvBcMjMYW4Cz9O9+c=;
 b=CA2g7b3LZXCYjLBcBgcZU1q+FXAe0FwBEq+hEXongslbxFBTEc54pDL1Gddgmnu96M
 5bruX9NzItrmWJaFq/8EB1wtZ+KBNZZzs30+Zr7GePNU6BE7sttdT73GySWSVnYK3egL
 0nxeja4pAuXUZmaZ4kiSTF4ugg15Smg/ZSlp70TCTURz6glK8+fBgP3wFdlS3EDiTUHc
 eUaYVmJqj+qxhCGoifIRGIZqf1DfNJlvHJZMc+XvIp2mjDUj9JZj0Gy4czX5Gkkm4ANI
 HEzYbl6OnkWjWSi54SoYySu5/co8ZcdH1z3i1oE16VvkE2NJfSNP4V6NH3FYMJmj0geN
 4ihQ==
X-Gm-Message-State: AOJu0YzRnsE6/ItEiu53+0IdWHSbdslwfhDkdyR4LjX38G3VBEHbuPQM
 KrvWUzq7u7iI2Z49VkgI6ecezpToVAHU7/TvvyV0tK5vnnXAdLOYIBf4QAMXZxOVcikqHuvaRrK
 ElaOncMNK/fgXbqQyyd4GhQwxYnVtSbU3SD5kdiGy
X-Google-Smtp-Source: AGHT+IHdyjDryAHeJyE/edC1TOzM7QtHr7LyTHLBWcRAADdcYYSYClaNVRovm7eO0Wl5v5wi0w0PakV25nlUSlExVwU=
X-Received: by 2002:a2e:88d6:0:b0:2d4:529c:f490 with SMTP id
 a22-20020a2e88d6000000b002d4529cf490mr3981036ljk.35.1710528214562; Fri, 15
 Mar 2024 11:43:34 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Mar 2024 21:43:22 +0300
Message-ID: <CAEaD8JPpGcAaHa0ZpS_tifNDjbRBO6BOQzu135kh+MYq0eUVAA@mail.gmail.com>
Subject: [PATCH] STACK_PROTECTOR: Support symbols emitted by windows compiler
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000009b90a40613b76278"
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000009b90a40613b76278
Content-Type: text/plain; charset="UTF-8"

stack protector needs symbols with just one underscore in C
name unlike unix variant that needs double underscore.
Supply both symbols for simplicity

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000009b90a40613b76278
Content-Type: application/octet-stream; 
	name="0001-STACK_PROTECTOR-Support-symbols-emitted-by-windows-c.patch"
Content-Disposition: attachment; 
	filename="0001-STACK_PROTECTOR-Support-symbols-emitted-by-windows-c.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_ltt0bq520>
X-Attachment-Id: f_ltt0bq520

RnJvbSBjNWUwMDU3Y2Q4ZjI3OTBkZGY4NDUwMDZjMjgyNWZlZGQyYjBlYmY1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCAyNyBKYW4gMjAyNCAwMTo0NDoyNCArMDMwMApTdWJqZWN0OiBbUEFUQ0hd
IFNUQUNLX1BST1RFQ1RPUjogU3VwcG9ydCBzeW1ib2xzIGVtaXR0ZWQgYnkgd2luZG93cyBjb21w
aWxlcgoKc3RhY2sgcHJvdGVjdG9yIG5lZWRzIHN5bWJvbHMgd2l0aCBqdXN0IG9uZSB1bmRlcnNj
b3JlIGluIEMKbmFtZSB1bmxpa2UgdW5peCB2YXJpYW50IHRoYXQgbmVlZHMgZG91YmxlIHVuZGVy
c2NvcmUuClN1cHBseSBib3RoIHN5bWJvbHMgZm9yIHNpbXBsaWNpdHkKClNpZ25lZC1vZmYtYnk6
IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9r
ZXJuL2VmaS9pbml0LmMgICAgICB8IDExICsrKysrKysrKystCiBpbmNsdWRlL2dydWIvc3RhY2tf
cHJvdGVjdG9yLmggfCAgMiArKwogMiBmaWxlcyBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyBiL2dy
dWItY29yZS9rZXJuL2VmaS9pbml0LmMKaW5kZXggNmM1NGFmNmU3Li44M2Q3ZWI4YjQgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZp
L2luaXQuYwpAQCAtNDcsNiArNDcsNyBAQCBzdGF0aWMgZ3J1Yl9lZmlfdWludDhfdCBzdGFja19j
aGtfZ3VhcmRfYnVmWzMyXTsKIAogLyogSW5pdGlhbGl6ZSBjYW5hcnkgaW4gY2FzZSB0aGVyZSBp
cyBubyBSTkcgcHJvdG9jb2wuICovCiBncnViX2FkZHJfdCBfX3N0YWNrX2Noa19ndWFyZCA9IChn
cnViX2FkZHJfdCkgR1JVQl9TVEFDS19QUk9URUNUT1JfSU5JVDsKK2dydWJfYWRkcl90IF9zdGFj
a19jaGtfZ3VhcmQgPSAoZ3J1Yl9hZGRyX3QpIEdSVUJfU1RBQ0tfUFJPVEVDVE9SX0lOSVQ7CiAK
IHZvaWQgX19hdHRyaWJ1dGVfXyAoKG5vcmV0dXJuKSkKIF9fc3RhY2tfY2hrX2ZhaWwgKHZvaWQp
CkBAIC03Nyw2ICs3OCwxMiBAQCBfX3N0YWNrX2Noa19mYWlsICh2b2lkKQogICB3aGlsZSAoMSk7
CiB9CiAKK3ZvaWQgX19hdHRyaWJ1dGVfXyAoKG5vcmV0dXJuKSkKK19zdGFja19jaGtfZmFpbCAo
dm9pZCkKK3sKKyAgX19zdGFja19jaGtfZmFpbCAoKTsKK30KKwogc3RhdGljIHZvaWQKIHN0YWNr
X3Byb3RlY3Rvcl9pbml0ICh2b2lkKQogewpAQCAtOTAsOCArOTcsMTAgQEAgc3RhY2tfcHJvdGVj
dG9yX2luaXQgKHZvaWQpCiAKICAgICAgIHN0YXR1cyA9IHJuZy0+Z2V0X3JuZyAocm5nLCBOVUxM
LCBzaXplb2YgKHN0YWNrX2Noa19ndWFyZF9idWYpLAogCQkJICAgICBzdGFja19jaGtfZ3VhcmRf
YnVmKTsKLSAgICAgIGlmIChzdGF0dXMgPT0gR1JVQl9FRklfU1VDQ0VTUykKKyAgICAgIGlmIChz
dGF0dXMgPT0gR1JVQl9FRklfU1VDQ0VTUykgewogCWdydWJfbWVtY3B5ICgmX19zdGFja19jaGtf
Z3VhcmQsIHN0YWNrX2Noa19ndWFyZF9idWYsIHNpemVvZiAoX19zdGFja19jaGtfZ3VhcmQpKTsK
KwlncnViX21lbWNweSAoJl9zdGFja19jaGtfZ3VhcmQsIHN0YWNrX2Noa19ndWFyZF9idWYsIHNp
emVvZiAoX3N0YWNrX2Noa19ndWFyZCkpOworICAgICAgfQogICAgIH0KIH0KICNlbHNlCmRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvc3RhY2tfcHJvdGVjdG9yLmggYi9pbmNsdWRlL2dydWIvc3Rh
Y2tfcHJvdGVjdG9yLmgKaW5kZXggYzg4ZGMwMGI1Li40OTJkZGFlNjMgMTAwNjQ0Ci0tLSBhL2lu
Y2x1ZGUvZ3J1Yi9zdGFja19wcm90ZWN0b3IuaAorKysgYi9pbmNsdWRlL2dydWIvc3RhY2tfcHJv
dGVjdG9yLmgKQEAgLTI1LDYgKzI1LDggQEAKICNpZmRlZiBHUlVCX1NUQUNLX1BST1RFQ1RPUgog
ZXh0ZXJuIGdydWJfYWRkcl90IEVYUE9SVF9WQVIgKF9fc3RhY2tfY2hrX2d1YXJkKTsKIGV4dGVy
biB2b2lkIF9fYXR0cmlidXRlX18gKChub3JldHVybikpIEVYUE9SVF9GVU5DIChfX3N0YWNrX2No
a19mYWlsKSAodm9pZCk7CitleHRlcm4gZ3J1Yl9hZGRyX3QgRVhQT1JUX1ZBUiAoX3N0YWNrX2No
a19ndWFyZCk7CitleHRlcm4gdm9pZCBfX2F0dHJpYnV0ZV9fICgobm9yZXR1cm4pKSBFWFBPUlRf
RlVOQyAoX3N0YWNrX2Noa19mYWlsKSAodm9pZCk7CiAjZW5kaWYKIAogI2VuZGlmIC8qIEdSVUJf
U1RBQ0tfUFJPVEVDVE9SX0ggKi8KLS0gCjIuMzkuMgoK
--0000000000009b90a40613b76278
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000009b90a40613b76278--

