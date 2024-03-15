Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29778C54E67
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 18:53:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlCgQ-0005Zq-6o; Fri, 15 Mar 2024 14:53:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlCgO-0005Zh-OR
 for grub-devel@gnu.org; Fri, 15 Mar 2024 14:53:32 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlCgN-0004D7-71
 for grub-devel@gnu.org; Fri, 15 Mar 2024 14:53:32 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2d208be133bso33638771fa.2
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 11:53:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710528809; x=1711133609; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=wMhiFDyoWJNFbo4cSFIKqZ/GawVrvENyG+Q7mjw9To4=;
 b=ZVfDoyadMUNlC5S0PaYapkj5dRgn8Q/dDBu4mcSxWCvcNIkaPZ9FOopCC3u44TeReL
 dKOzV5VUP28YrMxaurZMdP1Nl//h50ZkjqB5HzG84rlRia3l2XKwvIUx/FL3uTLdCw5i
 hrrbZPbTYlOOEUyWt+xWrTAyJa4tX6BJ3bp7IQbjMnlgbVY3ktBW77M69t9BqPcybB9J
 PRoOh009GuB5T93J5PGeK3PGm8CbYmTeA5jUh29gmF59Ye2RpdLBOna8e3VQprPgp3oI
 v+TgbyoVAn8ne0AAVR/XeS/2+/ksRb7sN8v7ct2+FD8sE8jv8WHtQI95rfpGEfox6LI/
 hzuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710528809; x=1711133609;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wMhiFDyoWJNFbo4cSFIKqZ/GawVrvENyG+Q7mjw9To4=;
 b=HRf00LoVJDLqbpSOajf5PqAkF/mTKuYCm8UCHWN63T1YpDAWJ1b5gjMQZMEh9tb5ip
 Ov6EhCB6HeJrikGDBR7So8v/GC9FNhbcVaqJo+iK7vZ1U6l3SMn5g8ZQr62G9apr9BDE
 4ovT8KlyCM5hWz6RgOBOuoZ/kQlpNT3sjszGAEKbN7STbCO72nd1NCSVUYxgyokAEuXY
 LuvwAxWGMZaD20+ra9dYBOldl/e0FxBmV3Z0p9M2dZnVQe3Q7l3R8IvOpWptRiAH/fBG
 Ek9VTRy0Q1SXWG/d12AdsnaGJtDT0mPmjFMBT8MV45nBHpUlEcLUglfdI1f38MKoYqK4
 HvWw==
X-Gm-Message-State: AOJu0YyWCL0cixa0KHjksVt7OpUMYtpVG5BwlqZ0ea0+8tcks/gLZg1y
 LTbkW/G22VbjTh+fcyTIkByxs89vG/MVmSmzpl26vjCZz8qSbFvsM71WH+84LMt/kp5i2FZxF7T
 gtA0GJIVOCExsiOcTCfXmKDKg9Vyl0BPdIacri8d/
X-Google-Smtp-Source: AGHT+IG7PfhVZ/70DHu7bqd9xG+T9lGlg1IENJn5yEDGAbFs4n0Xj5AihrdxZ3uhWV/drgErG0OpnIeik+Mc1kOg2ws=
X-Received: by 2002:a2e:8605:0:b0:2d3:ca91:c357 with SMTP id
 a5-20020a2e8605000000b002d3ca91c357mr2761205lji.15.1710528808531; Fri, 15 Mar
 2024 11:53:28 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Mar 2024 21:53:17 +0300
Message-ID: <CAEaD8JNhO9RtzNLaFjQiYU+pmXOoA3Myf+z1hbQq3d_=cFav1Q@mail.gmail.com>
Subject: [PATCH v2] MULTIBOOT: Fix handling of errors in broken aout-kludge
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000002cd980613b78680"
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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

--00000000000002cd980613b78680
Content-Type: text/plain; charset="UTF-8"

Current code in some codepaths neither discards nor reports
errors. Properly surface the error

While on it split 2 cases of unrelated variables both named err.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--00000000000002cd980613b78680
Content-Type: application/octet-stream; 
	name="0001-MULTIBOOT-Fix-handling-of-errors-in-broken-aout-klud.patch"
Content-Disposition: attachment; 
	filename="0001-MULTIBOOT-Fix-handling-of-errors-in-broken-aout-klud.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_ltt0oh980>
X-Attachment-Id: f_ltt0oh980

RnJvbSA4MGQ3MjU0MmFiMWY3MGQxOTczZWIxMjdiN2M2OTM4NzUzOGY0NTI0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCAyNyBKYW4gMjAyNCAwMTo0Njo1NiArMDMwMApTdWJqZWN0OiBbUEFUQ0hd
IE1VTFRJQk9PVDogRml4IGhhbmRsaW5nIG9mIGVycm9ycyBpbiBicm9rZW4gYW91dC1rbHVkZ2UK
CkN1cnJlbnQgY29kZSBpbiBzb21lIGNvZGVwYXRocyBuZWl0aGVyIGRpc2NhcmRzIG5vciByZXBv
cnRzCmVycm9ycy4gUHJvcGVybHkgc3VyZmFjZSB0aGUgZXJyb3IKCldoaWxlIG9uIGl0IHNwbGl0
IDIgY2FzZXMgb2YgdW5yZWxhdGVkIHZhcmlhYmxlcyBib3RoIG5hbWVkIGVyci4KClNpZ25lZC1v
ZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWIt
Y29yZS9sb2FkZXIvaTM4Ni9tdWx0aWJvb3RfbWJpLmMgfCA5ICsrKysrKy0tLQogMSBmaWxlIGNo
YW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbG9hZGVyL2kzODYvbXVsdGlib290X21iaS5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2
L211bHRpYm9vdF9tYmkuYwppbmRleCBmYWU1ZDZmYjguLmJkYWY2N2FkMCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2xvYWRlci9pMzg2L211bHRpYm9vdF9tYmkuYworKysgYi9ncnViLWNvcmUvbG9h
ZGVyL2kzODYvbXVsdGlib290X21iaS5jCkBAIC02OSw3ICs2OSw2IEBAIHN0YXRpYyBncnViX2Vy
cl90CiBsb2FkX2tlcm5lbCAoZ3J1Yl9maWxlX3QgZmlsZSwgY29uc3QgY2hhciAqZmlsZW5hbWUs
CiAJICAgICBjaGFyICpidWZmZXIsIHN0cnVjdCBtdWx0aWJvb3RfaGVhZGVyICpoZWFkZXIpCiB7
Ci0gIGdydWJfZXJyX3QgZXJyOwogICBtYmlfbG9hZF9kYXRhX3QgbWxkOwogCiAgIG1sZC5maWxl
ID0gZmlsZTsKQEAgLTgxLDEyICs4MCwxNSBAQCBsb2FkX2tlcm5lbCAoZ3J1Yl9maWxlX3QgZmls
ZSwgY29uc3QgY2hhciAqZmlsZW5hbWUsCiAKICAgaWYgKGdydWJfbXVsdGlib290X3F1aXJrcyAm
IEdSVUJfTVVMVElCT09UX1FVSVJLX0JBRF9LTFVER0UpCiAgICAgewotICAgICAgZXJyID0gZ3J1
Yl9tdWx0aWJvb3RfbG9hZF9lbGYgKCZtbGQpOworICAgICAgZ3J1Yl9lcnJfdCBlcnIgPSBncnVi
X211bHRpYm9vdF9sb2FkX2VsZiAoJm1sZCk7CisKICAgICAgIGlmIChlcnIgPT0gR1JVQl9FUlJf
Tk9ORSkgewogCXJldHVybiBHUlVCX0VSUl9OT05FOwogICAgICAgfQogICAgICAgaWYgKGVyciA9
PSBHUlVCX0VSUl9VTktOT1dOX09TICYmIChoZWFkZXItPmZsYWdzICYgTVVMVElCT09UX0FPVVRf
S0xVREdFKSkKLQlncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwlncnViX2Vycm5vID0gZXJy
ID0gR1JVQl9FUlJfTk9ORTsKKyAgICAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKwlyZXR1
cm4gZXJyOwogICAgIH0KICAgaWYgKGhlYWRlci0+ZmxhZ3MgJiBNVUxUSUJPT1RfQU9VVF9LTFVE
R0UpCiAgICAgewpAQCAtOTcsNiArOTksNyBAQCBsb2FkX2tlcm5lbCAoZ3J1Yl9maWxlX3QgZmls
ZSwgY29uc3QgY2hhciAqZmlsZW5hbWUsCiAgICAgICBncnViX3NpemVfdCBjb2RlX3NpemU7CiAg
ICAgICB2b2lkICpzb3VyY2U7CiAgICAgICBncnViX3JlbG9jYXRvcl9jaHVua190IGNoOworICAg
ICAgZ3J1Yl9lcnJfdCBlcnI7CiAKICAgICAgIGlmIChoZWFkZXItPmJzc19lbmRfYWRkcikKIAlj
b2RlX3NpemUgPSAoaGVhZGVyLT5ic3NfZW5kX2FkZHIgLSBoZWFkZXItPmxvYWRfYWRkcik7Ci0t
IAoyLjM5LjIKCg==
--00000000000002cd980613b78680
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000002cd980613b78680--

