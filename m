Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8A5B10ED674
	for <grub-devel@archiver.kernel.org>; Fri, 27 Mar 2026 13:58:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w67hQ-0003KD-KA; Fri, 27 Mar 2026 09:58:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mike.malyshev@gmail.com>)
 id 1w65M3-0002cb-O1
 for grub-devel@gnu.org; Fri, 27 Mar 2026 07:27:55 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mike.malyshev@gmail.com>)
 id 1w65M2-0003dA-3X
 for grub-devel@gnu.org; Fri, 27 Mar 2026 07:27:55 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-486fba7ce4cso20667945e9.3
 for <grub-devel@gnu.org>; Fri, 27 Mar 2026 04:27:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20251104; t=1774610872; x=1775215672; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=iPWecu+bm8rRPhNY2x0m1FTELR6EkDDW2uXh6L+iMmg=;
 b=rB02WZ62Wo/n5iWxk/d5j2uqrqPp1TkmUFE+gcf2dNSq5yWHnYgPXyJmZaL5F22DS7
 n6/+LQwyRZEXuZqqH1RlwgytZzYY/jXHeWVoe0YjOtaQeWzuvOrn1xW3mo1j1VCELwmw
 hN9n7vGtxkohxRHsMGFFXXnvjjxVXdMhscaI00k2qpSQvbqMr/yWmNKW8yE8Rog47JqG
 qYVqU2udLlHX9bzgDsKtVUa7WFajq/LkOgd6+gENetLy5Ryyj42CUA+gvJiwmYQJQcY8
 Go0/HsDA3hmdDeDi6Opo+51Ixr3Y9PNSLwv3UOisyi0Hh7hT3QRqqCAHRuCl42KpWiks
 jFDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1774610872; x=1775215672;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=iPWecu+bm8rRPhNY2x0m1FTELR6EkDDW2uXh6L+iMmg=;
 b=UWyDCgBd9joPHxAC+EYqLwZ1JGOMtimwOdPF+gFv8bI8yjkAj7DkbDK6s/t9p0x4Ky
 A4/7eq0F3iFuAMiDqL41EHhunhxVGaC9JGQ5BCHv69O9tSEhVSz0lSSo6qRtXn5r3Nu+
 rPqRq5S0ZTTwbMfcJ49tUKltLo/x2KmCeRuKiYmCbHi8gxjAUPeTmmjlc5P9IzTuJN3u
 QQIqyYEoB8xKSD8K4NoKBuE2mHoRbw0Yh8VRsmacwYAI+dNBbIF+6di2kzYczGDDrNqX
 u8mxfo/DkmMhNj0JIitG83l09LdSgeFyT9ItwvhBE0EEQGsk+EihtHIeWNtGxx7wDRoa
 ck6g==
X-Gm-Message-State: AOJu0YzwpezeokK+i2EUgRirhfQhNQX5iqI/rYKHYQ501D1Bc15Miub1
 Xe/LLw2mARVT9L4VfrB9e/bpdIN2BeYgwLaclzTZKFvO6dgmS/IAB0eC4odjBg==
X-Gm-Gg: ATEYQzzBPwqHGxG72ps39+lKSK4ir3XMifKIwh8TgDu1i1Mv5488JvZ4FjZVWac1dIX
 iLKfnp4ZfDRb6pnXOAsqNV+Hgbbmra5B9v/ulo75yTJ5hqjosLW0BysY+8IwbufVgjmbIYSdqPL
 nEEou9HzRCn/n+R8pS3AKtt8g/5tpODHgvWJFxK+aZNmEHUdyWxh9vfutxbiPkmLcdFvd5XhGpW
 QqtzdqULoV1jKgatW7U2QKA+TngwuQcvh9Dj0XZUgYqAD06z5+EEFFVkjF5lMRteibumkcz7pBL
 +weGAmX/x6fCW7O9AyleqOdi31wjY9Ut28qf8kLCCz6mkLsSi5ro/m/VykseFVGuRadJhVb+KUO
 rbUh8+Qf44EM87U7R5bxc/zPkUMMSjuT7Lc2FVJ0YkHiB//2OaT6mpLSd/G1CB5pF8X1cizCck2
 DL5Z7Py7H1mLRF905qbEydCxKHSoLf
X-Received: by 2002:a05:600c:a016:b0:483:64b4:79da with SMTP id
 5b1f17b1804b1-48727ef153cmr32313115e9.26.1774610871590; 
 Fri, 27 Mar 2026 04:27:51 -0700 (PDT)
Received: from build-server.. ([62.96.37.222])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-48722c957b9sm142944095e9.8.2026.03.27.04.27.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 27 Mar 2026 04:27:51 -0700 (PDT)
From: mike.malyshev@gmail.com
To: grub-devel@gnu.org
Cc: Mikhail Malyshev <mike.malyshev@gmail.com>
Subject: [PATCH] tpm: include EFI status code in "unknown TPM error" message
Date: Fri, 27 Mar 2026 11:27:50 +0000
Message-ID: <20260327112750.3704422-1-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=mike.malyshev@gmail.com; helo=mail-wm1-x32e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 27 Mar 2026 09:57:55 -0400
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTWlraGFpbCBNYWx5c2hldiA8bWlrZS5tYWx5c2hldkBnbWFpbC5jb20+CgpXaGVuIGdy
dWJfZWZpX2xvZ19ldmVudF9zdGF0dXMoKSBlbmNvdW50ZXJzIGFuIEVGSSBzdGF0dXMgY29kZSB0
aGF0CmRvZXNuJ3QgbWF0Y2ggYW55IGtub3duIGNhc2UsIGl0IHByaW50cyB0aGUgdW5oZWxwZnVs
IGdlbmVyaWMgInVua25vd24KVFBNIGVycm9yIiBtZXNzYWdlLCBtYWtpbmcgcm9vdCBjYXVzZSBh
bmFseXNpcyBpbXBvc3NpYmxlLgoKVGhpcyB3YXMgb2JzZXJ2ZWQgb24gRGVsbCBSNjMwIHNlcnZl
cnMgYm9vdGluZyBFVkUgT1MsIHdoZXJlIHRoZSBib290CnByb2Nlc3MgZ2V0cyBzdHVjayBhdCB0
aGUgInVua25vd24gVFBNIGVycm9yIiBwcm9tcHQgYWZ0ZXIgYSBoYXJkd2FyZQp3YXRjaGRvZyBy
ZXNldC4gVGhlIHdhdGNoZG9nIHBlcmZvcm1zIGEgaGFyZCByZXNldCB3aXRob3V0IGFsbG93aW5n
IHRoZQpUUE0gdG8gY2xlYW5seSBzaHV0IGRvd24sIGxlYXZpbmcgdGhlIFRQTSBpbiBhbiB1bmV4
cGVjdGVkIHN0YXRlIG9uCnRoZSBuZXh0IGJvb3QgdGhhdCByZXR1cm5zIGFuIEVGSSBzdGF0dXMg
Y29kZSBvdXRzaWRlIHRoZSBoYW5kbGVkIHNldC4KCkluY2x1ZGUgdGhlIHJhdyBFRkkgc3RhdHVz
IHZhbHVlIGluIGhleCBzbyB0aGUgYWN0dWFsIGNvZGUgaXMgdmlzaWJsZQppbiB0aGUgR1JVQiBv
dXRwdXQsIGVuYWJsaW5nIHByb3BlciBkaWFnbm9zaXMuCgpTaWduZWQtb2ZmLWJ5OiBNaWtoYWls
IE1hbHlzaGV2IDxtaWtlLm1hbHlzaGV2QGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFu
ZHMvZWZpL3RwbS5jIHwgMyArKy0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYwppbmRleCAxYzQ5MDY0MDMuLjZjMWFlNTdhOCAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYworKysgYi9ncnViLWNvcmUv
Y29tbWFuZHMvZWZpL3RwbS5jCkBAIC0xNDksNyArMTQ5LDggQEAgZ3J1Yl9lZmlfbG9nX2V2ZW50
X3N0YXR1cyAoZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzKQogICAgIGNhc2UgR1JVQl9FRklfTk9U
X0ZPVU5EOgogICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX1VOS05PV05fREVWSUNF
LCBOXygiVFBNIHVuYXZhaWxhYmxlIikpOwogICAgIGRlZmF1bHQ6Ci0gICAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoZ3J1Yl9pc190cG1fZmFpbF9mYXRhbCAoKSA/IEdSVUJfRVJSX1VOS05PV05fREVW
SUNFIDogR1JVQl9FUlJfTk9ORSwgTl8oInVua25vd24gVFBNIGVycm9yIikpOworICAgICAgcmV0
dXJuIGdydWJfZXJyb3IgKGdydWJfaXNfdHBtX2ZhaWxfZmF0YWwgKCkgPyBHUlVCX0VSUl9VTktO
T1dOX0RFVklDRSA6IEdSVUJfRVJSX05PTkUsCisJCQkgInVua25vd24gVFBNIGVycm9yOiAweCVs
eCIsICh1bnNpZ25lZCBsb25nKSBzdGF0dXMpOwogICAgIH0KIH0KIAotLSAKMi40My4wCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
