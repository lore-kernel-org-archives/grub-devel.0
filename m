Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E8058C369A8
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 22:03:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2zyR-0002cG-Ro; Thu, 10 Apr 2025 18:02:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zyK-0002ZP-RT
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:02:08 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2zyI-00044X-S6
 for grub-devel@gnu.org; Thu, 10 Apr 2025 18:02:08 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-43edecbfb94so14163155e9.1
 for <grub-devel@gnu.org>; Thu, 10 Apr 2025 15:02:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744322525; x=1744927325; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=ILk7J5kEljHpLrgS+uVkYAmprdpd+YkXGLWvmMgeuu07Whim73wFu31rkBI1DAURCP
 VNQPteNlx5nxslM7VET6Kj78gkUcd4U4D2Sklxp3GIuf73KGgRAVeWmaBb3ZdmQNRzuK
 Oafpmnu/e1jxPEsbNKTyQEVpfyCWbds6YBzW6FQhnZpXdVuE7lIfYT5B2EjnrYxr7z9O
 7fgnTsK/S/aQCVhXfVJ2En4ti+lc0QbmZwokPnOQYFBHQ4OE8r185q8lcQ9Xb7eCI94j
 cgcHzf63fIg+bOeCqbza4CpMhpwk2L9I3C9LAp2Xsv0tje1YQPJe6clrfFOF2Bi0oO4J
 mziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744322525; x=1744927325;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=t4tLie7lwhKCgObTRcmOBMmKqn+aih5gIUFPTsjSGIs=;
 b=l1CL+tvesXB8kq4hmWDcbHFzbWQLh4P6DzFsH+D+r+H+dE60FRQohKtRpA/qmbo8Jx
 84Ww4qnEv2YHS6UiywIyJI6rw+L2ocrybWFm2bTZ2IyCEpBOEnTuzsXn+/xaz+gZ2TcQ
 I88KubObmGOm7hTZ3VTwSJK9KvbaMwF99Jc/FVGze4AM4BqEG0PbK7gYa09g8KNrLcMw
 +OybTvCFFRMczTGyLjzrdDGvhmnq87pOWLrXpNUUdNFKd12RfMAhFtVdLzdnGHfrtjYr
 /QQpoIE285JP/ktd4A+gVJksa28xQTNKNv9SM/0BLxyg5SeAjshZBSPKqygYQpbMIYRB
 UDfQ==
X-Gm-Message-State: AOJu0YycpGdoXbhCgZD1dJBx0g7D1/vFIOAdNsMHvyKDNgbUq9H7qKkX
 +j0EsUMQ4H2rzNFkd9r0AUNejPOiz+cvTtpCEmBYpsh4nTXdNNzhZeDfsE3k
X-Gm-Gg: ASbGnct1kyqEC312RIWTOtmz1JM0+C+rmlkVSRESZ9xDhdAC+puufDSGWaxMmkb0N7e
 2Ss3Ne3+Q75H8wdYamxsgSMuzVB5kPzM5plQmpYN3MeP7lpiC3IuVzFNQ/iAkI46ix0GVYktLhG
 k/9EkB1TKNP/QyeBRLTrNswQoFgpM1WkSciaWZVnTd+Lal9z+4Rg09DykjoMQb40jel+BcILcmp
 Nv5ntFIZX5ZWABWFr8nYBbww0+CvN6OPboqzZsl4PeiuFN0DZ5KzOpVM0hciWcUxqdlh/dqacm8
 hF3pGslH8oGRiGRN/iSUqcbbXzMk0Mk=
X-Google-Smtp-Source: AGHT+IEvDWM3rzfhaVICfoscl29vYmw8God2xad9zu2VeuqTc66x07rZYDKXslRsrbXpNKG6kV2WKQ==
X-Received: by 2002:a05:600c:348a:b0:43d:aed:f7d0 with SMTP id
 5b1f17b1804b1-43f3a9be478mr1571605e9.28.1744322524855; 
 Thu, 10 Apr 2025 15:02:04 -0700 (PDT)
Received: from localhost ([5.166.19.28]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39eae96407esm150239f8f.17.2025.04.10.15.02.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Apr 2025 15:02:04 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 07/14] libgcrypt: Fix coverity warnings
Date: Thu, 10 Apr 2025 22:00:15 +0000
Message-ID: <20250410220138.3983879-8-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250410220138.3983879-1-phcoder@gmail.com>
References: <20250410220138.3983879-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x332.google.com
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
