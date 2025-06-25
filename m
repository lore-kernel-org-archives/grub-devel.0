Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0EC33C7115C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:44:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUQP6-0004jw-9y; Wed, 25 Jun 2025 09:43:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP3-0004is-T2
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:06 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQOz-0001G3-AN
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:03 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-60c51860bf5so1070219a12.1
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:43:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750858979; x=1751463779; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wb/CUXJBi0G//PVFeiEZNB9KVJG/tkfNUfiWgXtTuII=;
 b=HkFrxJckgUoknQ3f4bHD+E8ctN8ADZ623ejNaUjRy19t/2YI9IYPKV2QNsigB2efu9
 0V/AxjOnhAdWc6ZPDfUKEzIRa3S6aDzfzOmn+rU3nA0XwgJD/xQtLVFgRqzLkTNWdmdL
 Tl8wDIYy3vRujDp4anv3PbLk9uMAJiMgtQqFs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750858979; x=1751463779;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=wb/CUXJBi0G//PVFeiEZNB9KVJG/tkfNUfiWgXtTuII=;
 b=jb90kBt21flWLw4ygs8q6rfAN3t85UDt44bLwDQeAvuPwno+hpDY52Z3zHtpP16hiS
 X2NvcBUjEgWZsFjpWUENgFKv2PK9NgZP7B1nqsiuSfGMq9w2eQ6fIihmx50yltUQpZLg
 6aGME1FUV+apuaHER4p8wJojznWaAnG2E8QHJ2QacgOmgZ1KxWeX+U7nhL0WrgAX8eaX
 bDASmt2b0EqA/BE1GWgboeNzozmYLLsqQW2lItDfYA2T3w23Wtn1QYS6nu2XKxbOS6Uu
 tSWTdZk51hBpfZ25wewFaFI2f2NTveFHvhsRexUbKpM2e6SBkclUQJ1ircevYZbDZcj5
 rt5Q==
X-Gm-Message-State: AOJu0YyjG46xvid30/9FmeQ/+ZjvMmImb5mV5al4VDIFxRr7sHmyoaYS
 r5bxP2vv741E11tmou5Emp7Zwoe8EpLL6ALQVHbG3AyPV88LQ7NUp+kEyCRYmwFakdZUlGLO7NQ
 ZJ3Jf+U4=
X-Gm-Gg: ASbGncvw5kqb3oIVGxm/MrojXCHvYJd8NxeypguF4Er4/y3yBa9DU0SAAIUAaPiXogI
 7YPC+O5T68t6lBzh1L91bzlqrypy1UW0wZ6FwSeTVRFQPR45yEqpI9szAmFrVhSf8Yyr845o5xM
 Paicqe7is/+5HePdb025e+OyMlkxgFIhB3HufV256sxTPr9wX5hqmvE9FcPstBW9mTQGo4iWmQv
 i9PFrC/MEPzirLMLb/PuI1SsWCI/F8YpwBnYrGG8n3Ze/OwfT5GCSFAUD4ADoEoTLu0VjqKLv1M
 1+D98QPAZd/OS82Jfj09WwY5YOqyqwZnbRlgITstCy1ecB9xcGiYUI1/gwnMoiiV2v0hkL3uj9I
 VnRjvrYDUuklQkYKFIYCGHDev/w==
X-Google-Smtp-Source: AGHT+IHj5yITJ+3aVVZsQTLICJP9Gq5tLaDX+BSmC//okMiYedxQbCuwFUGQPtSENvR4bUdoLnXqag==
X-Received: by 2002:a05:6402:254a:b0:5f3:f04b:5663 with SMTP id
 4fb4d7f45d1cf-60c4dd6d85emr2591950a12.24.1750858979324; 
 Wed, 25 Jun 2025 06:42:59 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-60c2f4682e0sm2595047a12.46.2025.06.25.06.42.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Jun 2025 06:42:59 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v4 3/6] loader/efi/linux: Do not pass excessive size for
 source string
Date: Wed, 25 Jun 2025 14:42:40 +0100
Message-ID: <20250625134245.36800-4-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625134245.36800-1-frediano.ziglio@cloud.com>
References: <20250625134245.36800-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHNpemUgcGFzc2VkIHRvIGdydWJfdXRmOF90b191dGYxNiBmb3IgdGhlIHNvdXJjZSBzdHJp
bmcgaXMKdXNlZCBhcyBhIGxpbWl0IGZvciB0aGUgc3RyaW5nIGlmIE5VTCBjaGFyYWN0ZXIgaXMg
bm90IGVuY291bnRlcmVkCmhvd2V2ZXIgbGVuLCB3aGljaCBpcyBzdHJsZW4oc3JjKSoyKzIgaXMg
c3VyZWx5IGdyZWF0ZXIgdGhhbgpzdHJsZW4oc3JjKS4KUGFzcyB0aGUgZXhhY3QgY29ycmVjdCBs
ZW5ndGguCgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0Bj
bG91ZC5jb20+Ci0tLQpDaGFuZ2VzIHNpbmNlIHYzOgotIHBhc3MgZXhhY3Qgc2l6ZSwgbm90IC0x
LgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCA2ICsrKystLQogMSBmaWxlIGNo
YW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwpp
bmRleCBiYTI2OGVjY2IuLjM4ZDUyNDNmZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9l
ZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCkBAIC0xOTEsNiAr
MTkxLDcgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIChncnViX2FkZHJfdCBhZGRy
LCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogICBncnViX2VmaV9zdGF0dXNfdCBzdGF0
dXM7CiAgIGdydWJfZWZpX2xvYWRlZF9pbWFnZV90ICpsb2FkZWRfaW1hZ2U7CiAgIGludCBsZW47
CisgIGdydWJfc2l6ZV90IGFyZ3NfbGVuOwogCiAgIG1lbXBhdGggPSBncnViX21hbGxvYyAoMiAq
IHNpemVvZiAoZ3J1Yl9lZmlfbWVtb3J5X21hcHBlZF9kZXZpY2VfcGF0aF90KSk7CiAgIGlmICgh
bWVtcGF0aCkKQEAgLTIyMyw3ICsyMjQsOCBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1h
Z2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgICAg
ICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRklSTVdBUkUsICJtaXNzaW5nIGxvYWRlZF9pbWFn
ZSBwcm90byIpOwogICAgICAgZ290byB1bmxvYWQ7CiAgICAgfQotICBsZW4gPSAoZ3J1Yl9zdHJs
ZW4gKGFyZ3MpICsgMSkgKiBzaXplb2YgKGdydWJfZWZpX2NoYXIxNl90KTsKKyAgYXJnc19sZW4g
PSBncnViX3N0cmxlbiAoYXJncyk7CisgIGxlbiA9IChhcmdzX2xlbiArIDEpICogc2l6ZW9mIChn
cnViX2VmaV9jaGFyMTZfdCk7CiAgIGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zID0KICAgICBn
cnViX2VmaV9hbGxvY2F0ZV9hbnlfcGFnZXMgKEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsZW4p
KTsKICAgaWYgKCFsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucykKQEAgLTIzMSw3ICsyMzMsNyBA
QCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJf
c2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAKICAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNf
c2l6ZSA9CiAgICAgMiAqIGdydWJfdXRmOF90b191dGYxNiAobG9hZGVkX2ltYWdlLT5sb2FkX29w
dGlvbnMsIGxlbiwKLQkJCSAgICAoZ3J1Yl91aW50OF90ICopIGFyZ3MsIGxlbiwgTlVMTCk7CisJ
CQkgICAgKGdydWJfdWludDhfdCAqKSBhcmdzLCBhcmdzX2xlbiwgTlVMTCk7CiAKICAgZ3J1Yl9k
cHJpbnRmICgibGludXgiLCAic3RhcnRpbmcgaW1hZ2UgJXBcbiIsIGltYWdlX2hhbmRsZSk7CiAg
IHN0YXR1cyA9IGItPnN0YXJ0X2ltYWdlIChpbWFnZV9oYW5kbGUsIDAsIE5VTEwpOwotLSAKMi40
OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
