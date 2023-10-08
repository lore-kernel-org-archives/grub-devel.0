Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85446E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:28:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUl1-0004FC-Pu; Sun, 08 Oct 2023 10:27:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUl0-0004F3-3E
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:27:46 -0400
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUky-00072G-HW
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:27:45 -0400
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-5859b06509cso2233358a12.2
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:27:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696775262; x=1697380062; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=LEAwAE+jYidts/17UWGSdjIllPlvlf68fcMe+VAnCN4=;
 b=SntwH7SB5+lUDgWHEnYZMhuw19drzCm1IJE/wzxGh4qoYxGXcu3sMkg/ZtSbpVZ9vY
 hNcpQqTxY0afLqUMXt3xiYbEht0SUgZgy+ybQFVH19qF5PNI3L75h2jp/rkgDt51jQws
 9lv1GUY/CuCjBuIz3mnr3PbY3pBI0BM5wNQBVSrmYuxbpfmd2IgU5LJtLHI0/uJQZXbQ
 QXmdH3dHKWpEHmkOE+zyWErb2ihdAzEmf09wZxfuxBthidSajoPycLz3MSBU33sdzOfO
 a+uBZb8AtGxQ4FsmCJYHeRbawHwhUKDtOm/zN294K64HT++2fRvgbuL/jLtoY8Qs75Z/
 KDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696775262; x=1697380062;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=LEAwAE+jYidts/17UWGSdjIllPlvlf68fcMe+VAnCN4=;
 b=Ic08h5hRqad6Up11FnrWRbRokGrSUcc/JMQLfLI5mp6Qh5QkoQ4U4m0AxYON8YXpVp
 lbNQRERCBueBixeGKcDb0OXjxEPJnlgNDgw4fcBCHuEWaaDKkLeHzqD2HtU/Qg4XId17
 Qkz/J/nFNRDOjfwca0aQLl+QSHKAJzMriT3+8Ze9YKZjqTrpZL6ym824fkGXX9iKzYsu
 0dHBO2rmkhDvarJHJYev7OKZVlGeun4Io+MKlNUOzz+KoEy/3udxMSyB/wRncwoQqHcQ
 jbiIQb6MkZpSabbYqNz1GxxtyFqttfJPNT7GmgkizyeO5ewnOy2a5Hg7vGnVyIycoSS0
 UZOg==
X-Gm-Message-State: AOJu0Yxlql8vsJAdMCK6Z/x3CzTBfW1Puf64w2x1HIi4BiP7pP1ECir/
 PKnH3gnAAGIXQwRO7G87EiDtgdK2xra/ckrjvdUoBiOlfirwJw==
X-Google-Smtp-Source: AGHT+IGoqelww6H7A2Ppf6F97oiFSXAyRVgKiS0lpWKsOZS37vlfU8XnmBZIElytBorNo9NLxiK29MSmNddn2ApyeeA=
X-Received: by 2002:a17:90b:8d:b0:274:e37:ab54 with SMTP id
 bb13-20020a17090b008d00b002740e37ab54mr11300231pjb.28.1696775262347; Sun, 08
 Oct 2023 07:27:42 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:27:30 +0200
Message-ID: <CAEaD8JM3buSEimOPjBGkaHoG=KLijEgMrJzvGOJyvnz1PUAZZg@mail.gmail.com>
Subject: [PATCH 01/01] loader/bsd: Fix loading after unaligned module
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000c6be130607354664"
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x52f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

--000000000000c6be130607354664
Content-Type: multipart/alternative; boundary="000000000000c6be0f0607354662"

--000000000000c6be0f0607354662
Content-Type: text/plain; charset="UTF-8"



--000000000000c6be0f0607354662
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000c6be0f0607354662--

--000000000000c6be130607354664
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0001-loader-bsd-Fix-loading-after-unaligned-module.patch"
Content-Disposition: attachment; 
	filename="0001-loader-bsd-Fix-loading-after-unaligned-module.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0faf83b310630a0a1>
X-Attachment-Id: 18b0faf83b310630a0a1

RnJvbSBmZTUxOTM0ODk2N2M3MDk2ZTRiOTQ2NmZjMzliZDM5M2NkNTgzMTlhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogTW9uLCAxMCBKdWwgMjAyMyAxNzoxNzozNSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDEvMDFdIGxvYWRlci9ic2Q6IEZpeCBsb2FkaW5nIGFmdGVyIHVuYWxpZ25lZCBtb2R1bGUKCkN1
cnJlbnQgY29kZSBpbXBsaWNpdGx5IGFzc3VtZXMgdGhhdCBhbGlnbmluZyBjaHVua19zaXplICsg
Kmtlcm5fZW5kIGlzCnRoZSBzYW1lIGFzIGFsaWduaW5nIG9uIGN1cmxvYWQgd2hpY2ggaXMgbm90
IHRoZSBjYXNlIGJlY2F1c2UKY2h1bmtfc2l6ZSBzdGFydHMgYXQgemVybyBldmVuIGlmICprZXJu
X2VuZCBpcyB1bmFsaWduZWQgYW5kIEFMSUdOX1BBR0UKbW92ZWQgY3VybG9hZCB0byBhbiBhbGln
bmVkIHBvc2l0aW9uIGJ1dCBub3QgKmtlcm5fZW5kICsgY2h1bmtfc2l6ZQoKU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2xvYWRlci9pMzg2L2JzZFhYLmMgfCAyMCArKysrKysrKysrKystLS0tLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xvYWRlci9pMzg2L2JzZFhYLmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkWFgu
YwppbmRleCAwOWQ5MDlmMWIuLmQzZGU4YTI5YiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRl
ci9pMzg2L2JzZFhYLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2JzZFhYLmMKQEAgLTg4
LDEwICs4OCw5IEBAIFNVRkZJWCAoZ3J1Yl9mcmVlYnNkX2xvYWRfZWxmbW9kdWxlX29iaikgKHN0
cnVjdCBncnViX3JlbG9jYXRvciAqcmVsb2NhdG9yLAogICBFbGZfU2hudW0gc2hudW07CiAgIGdy
dWJfYWRkcl90IGN1cmxvYWQsIG1vZHVsZTsKICAgZ3J1Yl9lcnJfdCBlcnI7Ci0gIGdydWJfc2l6
ZV90IGNodW5rX3NpemUgPSAwOwogICB2b2lkICpjaHVua19zcmM7CiAKLSAgY3VybG9hZCA9IG1v
ZHVsZSA9IEFMSUdOX1BBR0UgKCprZXJuX2VuZCk7CisgIG1vZHVsZSA9IEFMSUdOX1BBR0UgKCpr
ZXJuX2VuZCk7CiAKICAgZXJyID0gcmVhZF9oZWFkZXJzIChmaWxlLCBhcmd2WzBdLCAmZSwgJnNo
ZHIpOwogICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCkBAIC0xMDEsNiArMTAwLDggQEAgU1VG
RklYIChncnViX2ZyZWVic2RfbG9hZF9lbGZtb2R1bGVfb2JqKSAoc3RydWN0IGdydWJfcmVsb2Nh
dG9yICpyZWxvY2F0b3IsCiAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKICAgICBnb3RvIG91
dDsKIAorICBjdXJsb2FkID0gbW9kdWxlOworCiAgIGZvciAocyA9IHNoZHI7IHMgPCAoRWxmX1No
ZHIgKikgKChncnViX3VpbnQ4X3QgKikgc2hkciArIHNobnVtICogZS5lX3NoZW50c2l6ZSk7CiAg
ICAgICAgcyA9IChFbGZfU2hkciAqKSAoKGdydWJfdWludDhfdCAqKSBzICsgZS5lX3NoZW50c2l6
ZSkpCiAgICAgewpAQCAtMTA4LDIxICsxMDksMjQgQEAgU1VGRklYIChncnViX2ZyZWVic2RfbG9h
ZF9lbGZtb2R1bGVfb2JqKSAoc3RydWN0IGdydWJfcmVsb2NhdG9yICpyZWxvY2F0b3IsCiAJY29u
dGludWU7CiAKICAgICAgIGlmIChzLT5zaF9hZGRyYWxpZ24pCi0JY2h1bmtfc2l6ZSA9IEFMSUdO
X1VQIChjaHVua19zaXplICsgKmtlcm5fZW5kLCBzLT5zaF9hZGRyYWxpZ24pCi0JICAtICprZXJu
X2VuZDsKKwljdXJsb2FkID0gQUxJR05fVVAgKGN1cmxvYWQsIHMtPnNoX2FkZHJhbGlnbik7CiAK
LSAgICAgIGNodW5rX3NpemUgKz0gcy0+c2hfc2l6ZTsKKyAgICAgIGN1cmxvYWQgKz0gcy0+c2hf
c2l6ZTsKICAgICB9CiAKKyAgKmtlcm5fZW5kID0gQUxJR05fUEFHRSAoY3VybG9hZCk7CisKICAg
ewogICAgIGdydWJfcmVsb2NhdG9yX2NodW5rX3QgY2g7CiAgICAgZXJyID0gZ3J1Yl9yZWxvY2F0
b3JfYWxsb2NfY2h1bmtfYWRkciAocmVsb2NhdG9yLCAmY2gsCi0JCQkJCSAgIG1vZHVsZSwgY2h1
bmtfc2l6ZSk7CisJCQkJCSAgIG1vZHVsZSwgY3VybG9hZCAtIG1vZHVsZSk7CiAgICAgaWYgKGVy
ciAhPSBHUlVCX0VSUl9OT05FKQogICAgICAgZ290byBvdXQ7CiAgICAgY2h1bmtfc3JjID0gZ2V0
X3ZpcnR1YWxfY3VycmVudF9hZGRyZXNzIChjaCk7CiAgIH0KIAorICBjdXJsb2FkID0gbW9kdWxl
OworCiAgIGZvciAocyA9IHNoZHI7IHMgPCAoRWxmX1NoZHIgKikgKChncnViX3VpbnQ4X3QgKikg
c2hkciArIHNobnVtICogZS5lX3NoZW50c2l6ZSk7CiAgICAgICAgcyA9IChFbGZfU2hkciAqKSAo
KGdydWJfdWludDhfdCAqKSBzICsgZS5lX3NoZW50c2l6ZSkpCiAgICAgewpAQCAtMTQxLDEzICsx
NDUsMTMgQEAgU1VGRklYIChncnViX2ZyZWVic2RfbG9hZF9lbGZtb2R1bGVfb2JqKSAoc3RydWN0
IGdydWJfcmVsb2NhdG9yICpyZWxvY2F0b3IsCiAJewogCWRlZmF1bHQ6CiAJY2FzZSBTSFRfUFJP
R0JJVFM6Ci0JICBlcnIgPSBsb2FkIChmaWxlLCBhcmd2WzBdLCAoZ3J1Yl91aW50OF90ICopIGNo
dW5rX3NyYyArIGN1cmxvYWQgLSAqa2Vybl9lbmQsCisJICBlcnIgPSBsb2FkIChmaWxlLCBhcmd2
WzBdLCAoZ3J1Yl91aW50OF90ICopIGNodW5rX3NyYyArIGN1cmxvYWQgLSBtb2R1bGUsCiAJCSAg
ICAgIHMtPnNoX29mZnNldCwgcy0+c2hfc2l6ZSk7CiAJICBpZiAoZXJyICE9IEdSVUJfRVJSX05P
TkUpCiAJICAgIGdvdG8gb3V0OwogCSAgYnJlYWs7CiAJY2FzZSBTSFRfTk9CSVRTOgotCSAgZ3J1
Yl9tZW1zZXQgKChncnViX3VpbnQ4X3QgKikgY2h1bmtfc3JjICsgY3VybG9hZCAtICprZXJuX2Vu
ZCwgMCwKKwkgIGdydWJfbWVtc2V0ICgoZ3J1Yl91aW50OF90ICopIGNodW5rX3NyYyArIGN1cmxv
YWQgLSBtb2R1bGUsIDAsCiAJCSAgICAgICBzLT5zaF9zaXplKTsKIAkgIGJyZWFrOwogCX0KLS0g
CjIuNDIuMAoK
--000000000000c6be130607354664
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000c6be130607354664--

