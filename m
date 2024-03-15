Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA35CC54E58
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 19:35:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlDKv-0004WE-Rz; Fri, 15 Mar 2024 15:35:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlDKt-0004UC-Iu
 for grub-devel@gnu.org; Fri, 15 Mar 2024 15:35:23 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlDKr-0002r7-W0
 for grub-devel@gnu.org; Fri, 15 Mar 2024 15:35:23 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-513c8b72b24so2905882e87.3
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 12:35:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710531320; x=1711136120; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=TVpDy15x8cAS9cQwDwjM9Fvb1uO7MJPHzjCM7/kfJe4=;
 b=a4tTqIdpT9TlbwS5elby0Nh8WLyTSZEczT8aGFWMtKG++JhvaRdCWq+o473SsYvYrL
 XXqmUrrCDzg73DYuUjz94V/8WsVJ64YcZo8Bu9tIc/SlaKmoL6dfn9/9nlOWvqiFm7WL
 Iml9Lepov0mFOP47Tq3H9I610kOgIXTJg+ZBVKzfTHlZyLQz9gcUzjaYe4B040dcC9ZN
 lVRNtV4vAOr1HzQOIDS8y4vDwxCD4iS7hUHrhqoEwQN7tU4/Qc2RG2UU779dLQKCUJov
 UnwEgoWZh7IiK7VacVLnZRcQz1getpB85JJYvRlzVjuxvgjTe5jAnEQzwSUYdkGbEu2L
 2Ugg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710531320; x=1711136120;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=TVpDy15x8cAS9cQwDwjM9Fvb1uO7MJPHzjCM7/kfJe4=;
 b=jbHBSBYS+V3a9qR9Q93bark82jUs/GwZD4tt+1whTbQHp8g9bwUq/Twkk4zY2khBxl
 5nKGIdxT34CPG0takYmzUqmL3dYDVT/sD5qmvgPZdRGlS1QCTxiaHgzJLnBGQiJUdkXD
 a36ZJzZQB3eGoezKqSStjAThySbsoZ2N0AiH7/SM5v8FagD7sd2XAsD2JgfSgJPpSumL
 +vzz8ahLXkun8UiWBsjY3FFmHbCHE8gNpcqodYlOEjhmKAgf7o/w6G0lPSC5Zs1HDSbJ
 pPrU90Zy5npp+VzEO0KbRhTlPGK3Q/co86HwrsBrRL/MqUW8//MfrWBu/VyXndZAuBsH
 vfFQ==
X-Gm-Message-State: AOJu0Yx8OSb5wkNA8Yk4TplOTvQai2Yok1G44lTNp5QyWMsq1dr1yUIb
 sCro5j9t2iVEpLCgkWKfUdVJoZ7GfCqyS/7gWvwFE2oEn19taiCm/ySPBFduIrCI6BsrVxrIDEm
 j/O67fX1RilH2oGNAXjoQejuuAheL+3TXXOIDnB18
X-Google-Smtp-Source: AGHT+IF36sDM5Wc5KP5Gtg9RJy1Yukvcmj8naBA13zc1JbCTusluKIQLJkwh3t8ggp3OFky9ypWOLNLCmJ8ffeUsUj0=
X-Received: by 2002:a2e:7015:0:b0:2d4:71e8:5312 with SMTP id
 l21-20020a2e7015000000b002d471e85312mr3877377ljc.23.1710531319364; Fri, 15
 Mar 2024 12:35:19 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Mar 2024 22:35:07 +0300
Message-ID: <CAEaD8JOE7S8sWk_wiXvaFQzNjXa4PnVUy9rGZD9GhcCAfn0T3Q@mail.gmail.com>
Subject: [PATCH] Enable cmos on x86 EFI
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000ab1e420613b81b0b"
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x134.google.com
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

--000000000000ab1e420613b81b0b
Content-Type: text/plain; charset="UTF-8"

CMOS actually exists on most EFI platforms and in some cases used to
store useful data that makes it useful for GRUB to read/write it

As for datetime keep using EFI API and not CMOS

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--000000000000ab1e420613b81b0b
Content-Type: application/octet-stream; 
	name="0001-Enable-cmos-on-x86-EFI.patch"
Content-Disposition: attachment; 
	filename="0001-Enable-cmos-on-x86-EFI.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_ltt26ap30>
X-Attachment-Id: f_ltt26ap30

RnJvbSBiMGQwMzMzMTliNjBiOWUwMDU0NzEyNDA2N2YxZjE1MzQ4ZGI2OTUxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCAxNiBTZXAgMjAyMyAxNDozMDowOCArMDIwMApTdWJqZWN0OiBbUEFUQ0hd
IEVuYWJsZSBjbW9zIG9uIHg4NiBFRkkKCkNNT1MgYWN0dWFsbHkgZXhpc3RzIG9uIG1vc3QgRUZJ
IHBsYXRmb3JtcyBhbmQgaW4gc29tZSBjYXNlcyB1c2VkIHRvCnN0b3JlIHVzZWZ1bCBkYXRhIHRo
YXQgbWFrZXMgaXQgdXNlZnVsIGZvciBHUlVCIHRvIHJlYWQvd3JpdGUgaXQKCkFzIGZvciBkYXRl
dGltZSBrZWVwIHVzaW5nIEVGSSBBUEkgYW5kIG5vdCBDTU9TCgpTaWduZWQtb2ZmLWJ5OiBWbGFk
aW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYgICAgICAgIHwgNCArKysrCiBncnViLWNvcmUvY29tbWFuZHMvaTM4Ni9jbW9z
dGVzdC5jIHwgNiArKystLS0KIGluY2x1ZGUvZ3J1Yi94ODZfNjQvY21vcy5oICAgICAgICAgfCAx
ICsKIDMgZmlsZXMgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQogY3Jl
YXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi94ODZfNjQvY21vcy5oCgpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVm
CmluZGV4IDE1NzE0MjFkNy4uMDA3ZmY2MjhlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC03MTQsMTIg
KzcxNCwxNiBAQCBtb2R1bGUgPSB7CiAgIG5hbWUgPSBjbW9zdGVzdDsKICAgY29tbW9uID0gY29t
bWFuZHMvaTM4Ni9jbW9zdGVzdC5jOwogICBlbmFibGUgPSBjbW9zOworICBlbmFibGUgPSBpMzg2
X2VmaTsKKyAgZW5hYmxlID0geDg2XzY0X2VmaTsKIH07CiAKIG1vZHVsZSA9IHsKICAgbmFtZSA9
IGNtb3NkdW1wOwogICBjb21tb24gPSBjb21tYW5kcy9pMzg2L2Ntb3NkdW1wLmM7CiAgIGVuYWJs
ZSA9IGNtb3M7CisgIGVuYWJsZSA9IGkzODZfZWZpOworICBlbmFibGUgPSB4ODZfNjRfZWZpOwog
fTsKIAogbW9kdWxlID0gewpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvY21v
c3Rlc3QuYyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L2Ntb3N0ZXN0LmMKaW5kZXggOWY2YjU2
YTJmLi4xZjBjNTM0MWQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9pMzg2L2Ntb3N0
ZXN0LmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvY21vc3Rlc3QuYwpAQCAtMTA0LDEz
ICsxMDQsMTMgQEAgc3RhdGljIGdydWJfY29tbWFuZF90IGNtZCwgY21kX2NsZWFuLCBjbWRfc2V0
OwogDAogR1JVQl9NT0RfSU5JVChjbW9zdGVzdCkKIHsKLSAgY21kID0gZ3J1Yl9yZWdpc3Rlcl9j
b21tYW5kICgiY21vc3Rlc3QiLCBncnViX2NtZF9jbW9zdGVzdCwKKyAgY21kID0gZ3J1Yl9yZWdp
c3Rlcl9jb21tYW5kX2xvY2tkb3duICgiY21vc3Rlc3QiLCBncnViX2NtZF9jbW9zdGVzdCwKIAkJ
CSAgICAgICBOXygiQllURTpCSVQiKSwKIAkJCSAgICAgICBOXygiVGVzdCBiaXQgYXQgQllURTpC
SVQgaW4gQ01PUy4iKSk7Ci0gIGNtZF9jbGVhbiA9IGdydWJfcmVnaXN0ZXJfY29tbWFuZCAoImNt
b3NjbGVhbiIsIGdydWJfY21kX2Ntb3NjbGVhbiwKKyAgY21kX2NsZWFuID0gZ3J1Yl9yZWdpc3Rl
cl9jb21tYW5kX2xvY2tkb3duICgiY21vc2NsZWFuIiwgZ3J1Yl9jbWRfY21vc2NsZWFuLAogCQkJ
CSAgICAgTl8oIkJZVEU6QklUIiksCiAJCQkJICAgICBOXygiQ2xlYXIgYml0IGF0IEJZVEU6QklU
IGluIENNT1MuIikpOwotICBjbWRfc2V0ID0gZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kICgiY21vc3Nl
dCIsIGdydWJfY21kX2Ntb3NzZXQsCisgIGNtZF9zZXQgPSBncnViX3JlZ2lzdGVyX2NvbW1hbmRf
bG9ja2Rvd24gKCJjbW9zc2V0IiwgZ3J1Yl9jbWRfY21vc3NldCwKIAkJCQkgICBOXygiQllURTpC
SVQiKSwKIAkJCQkgICAvKiBUUkFOU0xBVE9SUzogQSBiaXQgbWF5IGJlIGVpdGhlciBzZXQgKDEp
IG9yIGNsZWFyICgwKS4gICovCiAJCQkJICAgTl8oIlNldCBiaXQgYXQgQllURTpCSVQgaW4gQ01P
Uy4iKSk7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIveDg2XzY0L2Ntb3MuaCBiL2luY2x1ZGUv
Z3J1Yi94ODZfNjQvY21vcy5oCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4u
MDM3MjJmODA1Ci0tLSAvZGV2L251bGwKKysrIGIvaW5jbHVkZS9ncnViL3g4Nl82NC9jbW9zLmgK
QEAgLTAsMCArMSBAQAorI2luY2x1ZGUgPGdydWIvaTM4Ni9jbW9zLmg+Ci0tIAoyLjM5LjIKCg==
--000000000000ab1e420613b81b0b
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000ab1e420613b81b0b--

