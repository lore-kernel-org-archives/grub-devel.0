Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3DE3CC36014
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 23:07:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0Tec-0005hg-WE; Thu, 03 Apr 2025 19:07:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TeJ-0005OL-5r
 for grub-devel@gnu.org; Thu, 03 Apr 2025 19:07:03 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TeG-0003D2-2a
 for grub-devel@gnu.org; Thu, 03 Apr 2025 19:07:02 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-54954fa61c9so1719725e87.1
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 16:06:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743721618; x=1744326418; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=guMSgyh5ATiOnutjFibO8ONDnNdFvp7vbKAOj+7dw59OB/TtxTPBPMxzRbz8UNfhMw
 zlCI1G6MQZh/OsCh8+r8ljj+YXSQERqWHABW+OG6v541WVK45LThLlmTvEdUXqDpxhcE
 wceSQcskIQTegg0g/qlwNE5qyI5ECGyVVPVytqIKD1g9ME614kz+8Hy0rGS5HlwJaKtd
 5DUm7exn18s1A2RR096i07HRmA1oHDhIQ4/ixJbLMtOjMRpmd0GoC0hT3gDfQnwnnlk7
 DBBy73RgH9lLyOkiOJE3MT8jWawATb6xR2T6IvIig9cCo86fS+7XbkX49RQKq5jY4A6C
 TbNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743721618; x=1744326418;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=L4fO1DlQMSoZsOrmxXeJiR+N5N0F2i80GYfQ9cEZZJ9C8yJ2F5Y31vtoQG9mRIp+jB
 bR+IpX8dEiejLqgOxfctRRS4nf7Y8o9MS1vP6df9IqwO6fEoDQwSvEvUXYQegzXQSays
 P5Gxcvshdyu3n+LVy772gnOG4ZzRaVHxYSSydqabeXWTTr7v5YmVo3CWEPHqV0s3kKeP
 0k0/H95ktoxO7hgwvQQPsqfr+nkhgj2hhLF+VRBanORcfKokBvFr6x2RUent24g8qHje
 rfhZnDEGQBBOWaXjXMpFfNxvwTMY47BEWs+Q7Klme7ybhTEl0OWSXM0SSwGVzRvQzIMy
 sPTw==
X-Gm-Message-State: AOJu0YxGmIkVkdf3z+ZagPahKeTfuFJo8lM95kwgErdtX4leNl/JCaxq
 TWUFFGcqtQcrAUZEDfex2K+njIxLGX26MSogIwToxXfjzJMVEygbGmITFt3n
X-Gm-Gg: ASbGncuAMBk5fj/yElsoTKJcauZEZ48H3dnMK0EA7NxuRUl7hgHGFut8RIsbM3vay00
 CJlMkRC1Yp9tNdTTclke8Y1OWvCeXzKv1Vhh1uPQUxlQevHq4f3Dlose85la+YtrokoaTtr+WEo
 +uyV9kk3ncflCdwBQZEFZqG2LNczblc1W63lspFHNh7NwlOk42C9UbWpF2mv5KXYX2wvBbZG4if
 f/b2aKUR77NHsjTgH92mVSaHeWJkNAiBR6LudEPfLMKO3AkGRJdWo6xBpkmdB/4/5LZE7ZkbFZ8
 k9bN7bO31GXIhHhuzc5YVw3hIhEntulYxfZbPMNI86ejrpY=
X-Google-Smtp-Source: AGHT+IEVV7cuRY4NgIuhgu9A3quOnrthpV9Q0iQf11wP5tkyxKdqfC9BTXSnTMlko+1Hu7/Tkd0vdQ==
X-Received: by 2002:a05:6512:3d8e:b0:54c:a49:d3ec with SMTP id
 2adb3069b0e04-54c2276b1d6mr257956e87.1.1743721617842; 
 Thu, 03 Apr 2025 16:06:57 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54c1e5c1ac8sm275131e87.66.2025.04.03.16.06.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Apr 2025 16:06:56 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v8 7/9] libgcrypt: Fix coverity warnings
Date: Fri,  4 Apr 2025 02:05:09 +0300
Message-ID: <20250403230630.3572282-8-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250403230630.3572282-1-phcoder@gmail.com>
References: <20250403230630.3572282-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogLi4uL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2ggIHwgMjAgKysr
KysrKysrKwogLi4uL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19zZXhwX2ZyZWUucGF0Y2ggIHwg
MzcgKysrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCA1NyBpbnNlcnRpb25zKCsp
CiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19t
cGl1dGlsX2FsbG9jLnBhdGNoCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJn
Y3J5cHQtcGF0Y2hlcy8wM19zZXhwX2ZyZWUucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2ggYi9ncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2gKbmV3IGZpbGUgbW9k
ZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi43MDE0ZjgyN2QKLS0tIC9kZXYvbnVsbAorKysgYi9n
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2gKQEAg
LTAsMCArMSwyMCBAQAorRml4IE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZSBpbiBjYXNlIG9mIGZh
aWxlZCBhbGxvYworCitDSUQjIDM2OTAwMQorCitTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJi
aW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KKworZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIv
bGliZ2NyeXB0L21waS9tcGl1dGlsLmMgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9tcGkvbXBp
dXRpbC5jCitpbmRleCAzYTM3MjM3NGYuLmRjNTNkYjA5ZCAxMDA2NDQKKy0tLSBhL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL21waXV0aWwuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHQtZ3J1Yi9tcGkvbXBpdXRpbC5jCitAQCAtNDMyLDYgKzQzMiw5IEBAIF9nY3J5X21w
aV9hbGxvY19saWtlKCBnY3J5X21waV90IGEgKQorIAlpbnQgbiA9IChhLT5zaWduKzcpLzg7Cisg
CXZvaWQgKnAgPSBfZ2NyeV9pc19zZWN1cmUoYS0+ZCk/IHh0cnltYWxsb2Nfc2VjdXJlIChuKQor
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDogeHRyeW1hbGxvYyAobik7
CisrCWlmICggIXAgKSB7CisrICAgICAgICAgICAgX2djcnlfZmF0YWxfZXJyb3IgKEdQR19FUlJf
RU5PTUVNLCBOVUxMKTsKKysJfQorIAltZW1jcHkoIHAsIGEtPmQsIG4gKTsKKyAJYiA9IG1waV9z
ZXRfb3BhcXVlKCBOVUxMLCBwLCBhLT5zaWduICk7CisgICAgIH0KZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDNfc2V4cF9mcmVlLnBhdGNoIGIvZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19zZXhwX2ZyZWUucGF0Y2gKbmV3IGZpbGUgbW9kZSAx
MDA2NDQKaW5kZXggMDAwMDAwMDAwLi4zMzU1MmVmNTQKLS0tIC9kZXYvbnVsbAorKysgYi9ncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX3NleHBfZnJlZS5wYXRjaApAQCAtMCwwICsx
LDM3IEBACitzZXhwOiBBZGQgbWlzc2luZyBmcmVlIG9uIGVycm9yIHBhdGgKKworQ0lEIyA1NDE0
NzUKKworU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5j
b20+CisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9zcmMvc2V4cC5jIGIv
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQvc3JjL3NleHAuYworaW5kZXggZDE1ZjFhNzkwLi4yNTA1
NTlmNzUgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYy9zZXhw
LmMKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjL3NleHAuYworQEAgLTEx
NTcsNiArMTE1NywxNyBAQCBkb192c2V4cF9zc2NhbiAoZ2NyeV9zZXhwX3QgKnJldHNleHAsIHNp
emVfdCAqZXJyb2ZmLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIH0gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKKyAgICAgICAgICAgICAgICAgICAg
ICAgIH0gd2hpbGUgKDApCisgCisrI2RlZmluZSBNQUtFX1NQQUNFX0VYVFJBX0NMRUFOVVAobiwg
Y2xlYW51cCkgIGRvIHsJCQkJXAorKyAgICAgICAgICAgICAgICAgICAgICAgICAgICBncGdfZXJy
X2NvZGVfdCBfbXNfZXJyID0gbWFrZV9zcGFjZSAoJmMsIChuKSk7IFwKKysgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgaWYgKF9tc19lcnIpICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBcCisrICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgZXJyID0gX21zX2VycjsgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKKysgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICplcnJvZmYgPSBwIC0gYnVmZmVyOyAgICAgICAg
ICAgICAgICAgICAgICBcCisrCQkJCWNsZWFudXA7CQkJCSAgIFwKKysgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGdvdG8gbGVhdmU7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBcCisrICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfSAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgXAorKyAgICAgICAgICAgICAgICAgICAgICAgfSB3aGls
ZSAoMCkKKysKKyAgIC8qIFRoZSBTVE9SRV9MRU4gbWFjcm8gaXMgdXNlZCB0byBzdG9yZSB0aGUg
bGVuZ3RoIE4gYXQgYnVmZmVyIFAuICovCisgI2RlZmluZSBTVE9SRV9MRU4ocCxuKSBkbyB7CQkJ
CQkJICAgXAorIAkJCSAgICBEQVRBTEVOIGFzaG9ydCA9IChuKTsJCQkgICBcCitAQCAtMTM2OCw3
ICsxMzc5LDcgQEAgZG9fdnNleHBfc3NjYW4gKGdjcnlfc2V4cF90ICpyZXRzZXhwLCBzaXplX3Qg
KmVycm9mZiwKKyAgICAgICAgICAgICAgICAgICBnb3RvIGxlYXZlOworICAgICAgICAgICAgICAg
ICB9CisgCistICAgICAgICAgICAgICBNQUtFX1NQQUNFIChkYXRhbGVuKTsKKysgICAgICAgICAg
ICAgIE1BS0VfU1BBQ0VfRVhUUkFfQ0xFQU5VUCAoZGF0YWxlbiwgeGZyZWUgKGI2NGJ1ZikpOwor
ICAgICAgICAgICAgICAgKmMucG9zKysgPSBTVF9EQVRBOworICAgICAgICAgICAgICAgU1RPUkVf
TEVOIChjLnBvcywgZGF0YWxlbik7CisgICAgICAgICAgICAgICBmb3IgKGkgPSAwOyBpIDwgZGF0
YWxlbjsgaSsrKQotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
