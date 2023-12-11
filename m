Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A414FC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:41:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWEQ-0004j4-SV; Sun, 10 Dec 2023 21:41:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWEQ-0004iw-0x
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:41:18 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWEL-0006Sw-5k
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:41:17 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-5c1a75a4b6cso1940931a12.2
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262471; x=1702867271; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=dPmFdZJX+r44OaUpKTCeCaJU/ZYltn/Y1P7EQSHP9TY=;
 b=H5HrfACqZBqIWKVQDCmpEUdtnqzBUy1LN8m6EYA/3N0j93wXgMxShTiuTqX6ToGCTn
 EztEXHG7ZyVv+HXMFdGXFNzX8NinOWrJpbTI7U4FBCYKISbmP1nOnPiJHbV39hpCNFH4
 T41GST/58DM64yKtECs9WB7zz9R1Dh+ktimsfXTl0LBSlvQi4mfmjytCRNNGy/qW/Dz0
 Xw9qwSvqILg+r9AdvQ6STOCe7JpQ4xqzFmNJu8/Ejfu6vv5AbRat5lntab8dYse4JwM3
 Ld4rYbPM04q+MNmDkBVLCB4RVxwbQBMMfSlhXANw3AutezECShh9ES7qSORFKdrZ0jUT
 W2jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262471; x=1702867271;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=dPmFdZJX+r44OaUpKTCeCaJU/ZYltn/Y1P7EQSHP9TY=;
 b=TW9kZrAEvFE7L+9BAPHTPWBpceZC4pv/UjnpXi/ur+7BzIMRn5TYO+SU3lHPVLHRmK
 ne6nJ5a/hPm6ix/+Fu4OmwRZ25/VypPVOksa5hHE1/QwIf2KkIX8BlwUOX2AIGe2OkQt
 3Vp/nGnJaYyKGtuydjPloqLcwKpmxfORwLmlVrFJ1x9VGaNZfPKrcmNDnlqciSxF2eLI
 ECkuonxiiEjXfLpgPMPx3g9+IS+1km7bDzIJseNfDWXch4tozPzJC8VGJRX12L8Ov1gm
 7lupREvsM0XaxuV13sUh0st/nz2i3LyO3TMLiVnHh3EjekwJDcelMPgzEPXbC6AZxtfp
 /c9g==
X-Gm-Message-State: AOJu0Yw3P3SUsSmokcaxC7FCND6QxHiZshsr2eZDZo7C3BdEP0tBygbw
 VM2Zoccs00ECG7PgO0WQHSrRKw7DdnFMrzuj53s5EmZEOUZQAPVa
X-Google-Smtp-Source: AGHT+IGruWhKpk0+4FV1foqZTDwfOv1w7dpH5GelP/1hOsCflJvKMgxpc5p8ac7+bhr1PrbPsJrQoBxOMM3BJzidEjI=
X-Received: by 2002:a05:6a20:8f14:b0:18c:15ec:3058 with SMTP id
 b20-20020a056a208f1400b0018c15ec3058mr1601574pzk.4.1702262471234; Sun, 10 Dec
 2023 18:41:11 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:40:58 +0100
Message-ID: <CAEaD8JPbh-R9ZFAj3ZCaMpSzBqQkxeHfSnL_NGq+XE7Hamu0Wg@mail.gmail.com>
Subject: [PATCH 06/14] bsd/hostdisk: Fix NetBSD compilation
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000e9af73060c32dd5f"
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x529.google.com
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

--000000000000e9af73060c32dd5f
Content-Type: text/plain; charset="UTF-8"

Wrong function and variable name cause a stupid compilation error on NetBSD
and OpenBSD. Only NetBSD and OpenBSD use this file. No other platform is
affected

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--000000000000e9af73060c32dd5f
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0006-bsd-hostdisk-Fix-NetBSD-compilation.patch"
Content-Disposition: attachment; 
	filename="0006-bsd-hostdisk-Fix-NetBSD-compilation.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b45jg0>
X-Attachment-Id: f_lq0b45jg0

RnJvbSBhYmZiNmQyODM0MmRlMjZjZTNlNzUwZjNhNWE0NzcyMjFlZmNkYzYyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMTo0ODoyMCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDYvMTRdIGJzZC9ob3N0ZGlzazogRml4IE5ldEJTRCBjb21waWxhdGlvbgoKV3JvbmcgZnVuY3Rp
b24gYW5kIHZhcmlhYmxlIG5hbWUgY2F1c2UgYSBzdHVwaWQgY29tcGlsYXRpb24gZXJyb3Igb24g
TmV0QlNECmFuZCBPcGVuQlNELiBPbmx5IE5ldEJTRCBhbmQgT3BlbkJTRCB1c2UgdGhpcyBmaWxl
LiBObyBvdGhlciBwbGF0Zm9ybSBpcwphZmZlY3RlZAoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIg
U2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL29zZGVwL2JzZC9o
b3N0ZGlzay5jIHwgOCArKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvYnNkL2hvc3RkaXNr
LmMgYi9ncnViLWNvcmUvb3NkZXAvYnNkL2hvc3RkaXNrLmMKaW5kZXggODkxMTA5NDYyLi4xYTdl
YTk3YjQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9vc2RlcC9ic2QvaG9zdGRpc2suYworKysgYi9n
cnViLWNvcmUvb3NkZXAvYnNkL2hvc3RkaXNrLmMKQEAgLTU2LDYgKzU2LDEwIEBACiAjIGVuZGlm
CiAKICNpZiBkZWZpbmVkKF9fTmV0QlNEX18pCisjIGlmbmRlZiBSQVdfRkxPUFBZX01BSk9SCisj
ICBkZWZpbmUgUkFXX0ZMT1BQWV9NQUpPUgk5CisjIGVuZGlmIC8qICEgUkFXX0ZMT1BQWV9NQUpP
UiAqLworCiAvKiBBZGp1c3QgZGV2aWNlIGRyaXZlciBwYXJhbWV0ZXJzLiAgVGhpcyBmdW5jdGlv
biBzaG91bGQgYmUgY2FsbGVkIGp1c3QKICAgIGFmdGVyIHN1Y2Nlc3NmdWxseSBvcGVuaW5nIHRo
ZSBkZXZpY2UuICBGb3Igbm93LCBpdCBzaW1wbHkgcHJldmVudHMgdGhlCiAgICBmbG9wcHkgZHJp
dmVyIGZyb20gcmV0cnlpbmcgb3BlcmF0aW9ucyBvbiBmYWlsdXJlLCBhcyBvdGhlcndpc2UgdGhl
CkBAIC05Miw3ICs5Niw3IEBAIGdydWJfdXRpbF9mZF9vcGVuIChjb25zdCBjaGFyICpvc19kZXYs
IGludCBmbGFncykKIAogICByZXQgPSBvcGVuIChvc19kZXYsIGZsYWdzLCBTX0lST1RIIHwgU19J
UkdSUCB8IFNfSVJVU1IgfCBTX0lXVVNSKTsKICAgaWYgKHJldCA+PSAwKQotICAgIGNvbmZpZ3Vy
ZV9kZXZpY2VfZHJpdmVyIChmZCk7CisgICAgY29uZmlndXJlX2RldmljZV9kcml2ZXIgKHJldCk7
CiAgIHJldHVybiByZXQ7CiB9CiAKQEAgLTEwNSw3ICsxMDksNyBAQCBncnViX3V0aWxfZ2V0X2Zk
X3NpemVfb3MgKGdydWJfdXRpbF9mZF90IGZkLCBjb25zdCBjaGFyICpuYW1lLCB1bnNpZ25lZCAq
bG9nX3NlYwogICB1bnNpZ25lZCBzZWN0b3Jfc2l6ZSwgbG9nX3NlY3Rvcl9zaXplOwogCiAjaWYg
ZGVmaW5lZChfX05ldEJTRF9fKQotICBncnViX2hvc3RkaXNrX2NvbmZpZ3VyZV9kZXZpY2VfZHJp
dmVyIChmZCk7CisgIGNvbmZpZ3VyZV9kZXZpY2VfZHJpdmVyIChmZCk7CiAjZW5kaWYKIAogICBp
ZiAoaW9jdGwgKGZkLCBESU9DR0RJTkZPLCAmbGFiZWwpID09IC0xKQotLSAKMi4zOS4yCgo=
--000000000000e9af73060c32dd5f
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000e9af73060c32dd5f--

