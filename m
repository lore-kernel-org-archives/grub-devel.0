Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B100CC83F09
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 19:26:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZDwk-0004jQ-L8; Tue, 08 Jul 2025 15:25:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZBM8-0005rJ-MH
 for grub-devel@gnu.org; Tue, 08 Jul 2025 12:40:28 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZBKj-0000Ai-Lh
 for grub-devel@gnu.org; Tue, 08 Jul 2025 12:39:24 -0400
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-60bfcada295so7477511a12.1
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 09:35:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1751992510; x=1752597310; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8EACRSgALyU9BLrK89RfcjBkOu2v8GQfB5kksq4ukK8=;
 b=TPqws/dUnYkI3j7uZH2qzZLgIqcv7hIoLKx/kDF++biUCPPrsUJKv4zb0VKqYg1eEo
 yghwtg8+ZxQMe4E2TjQSfbc/7EFsWzTzLEU+h/za6eLJAMgsePCRdrLPNoc71JgMXI1C
 S4vSJRteqAGNB014V4KK9nLzK5VWUnpSr/FCU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751992510; x=1752597310;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8EACRSgALyU9BLrK89RfcjBkOu2v8GQfB5kksq4ukK8=;
 b=cKTCxQ4RIB06EBhT1hoBsmFBCK7pceepaLHQVdclwrJZJubSvUA7J1AxRxLUNT9PT5
 tbY8GE4YI2v/ysGLp+QXOUSpq5VbZuEDro32wkyRBen/fKVGAYnOShQhFlzsxPhsPrtG
 PyjeFgbS0uJSMtoU55kweqNZ6BOEvqR0bRSaj5x/ROJhPPHQu2vM0Z81JsQ1AzJq9OLb
 vhvj5zAvVtu6fqmc4CnF1u5zMQGGizSkjy/neEN/flucPoZcnOUeDIBDb2YAvRWZQOGt
 ksGa19IVWD8I0tMc5lgWiJn4GuMQc3dWZd+d72/D00B5zHWmBOY7y85kTBGIu0F8N52b
 Pz+g==
X-Gm-Message-State: AOJu0YzdSXE5sBJ2hJhdJydRcOSdP6+0zhs4Q4cXMn0qu6wSugwZOlGM
 xtggDNG5iahUZOPwH9ePjORVmR87/Uxqpzi344lLK8ok05qP9P2QcXsUh1gKp39C5ajTpNAQEiS
 UvvIdxNWarw==
X-Gm-Gg: ASbGncsKiqGPJe6UH1ACEYxoESkkhERMQ0UMlYNRkKmBU39v7QA7KM9bCbFzowDW/EQ
 9USr2WDvXG6Gt4mEgC/PjgCUWpYE/cpMEy5A3BENU3SC9YHF3NUT1eWZlYk5/W5GP7NM/5lGVIi
 zHcbUK2k4Yv4op5Z165t5rUgaEYVLIRYTh9ovSuib1aGHVayzScN+XV24EYd5w+QPeJiNBZ/d6u
 yCThxa5b78bFsfVTqwBuyAGm7rj5cJNo/6aERRKu4TWsgguGzdC1MbkxvC64m449NJ3n3m68d4i
 lR3qSbvyRshXdYA9YLhAh9YlRB+aBQexRGUycf1NWUwX1PLd1yCXZ53ui4ARGOaO/3D+nNI6cKy
 F/Ks1KNm4dYzs+iAmINJLf7Ie16lH5Q==
X-Google-Smtp-Source: AGHT+IFK0nQo7ZGR0H1HLFr51KG2j7yfEmASxDoa5bGl0Jk0uF37W6czRLGseDTyVIObSgWdXAaQtg==
X-Received: by 2002:a05:6000:4011:b0:3a4:c8c1:aed8 with SMTP id
 ffacd0b85a97d-3b49703d898mr12997346f8f.39.1751971433266; 
 Tue, 08 Jul 2025 03:43:53 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b470caa1a2sm12440085f8f.42.2025.07.08.03.43.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 03:43:52 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [RFC PATCH 5/5] arm64/xen: Allows to use kernel command line from
 first module
Date: Tue,  8 Jul 2025 11:43:37 +0100
Message-ID: <20250708104340.20020-6-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250708104340.20020-1-frediano.ziglio@cloud.com>
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x52d.google.com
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

Rm9yIEFSTTY0IGNvbW1hbmQgbGluZXMgYXJlIHBhc3NlZCB1c2luZyBkZXZpY2UgdHJlZSwgZm9y
Cng4Nl82NCB3ZSBuZWVkIHRvIHVzZSBMb2FkT3B0aW9ucyBwdXR0aW5nIGJvdGggWGVuIGFuZCBr
ZXJuZWwKYXJndW1lbnRzLgpPbiB4ODZfNjQgdGhlIExvYWRPcHRpb25zIGlzIGNvbXBvc2VkIGJ5
IDIgcGFydHMsIEVGSSBvcHRpb25zCmFuZCBYZW4gb3B0aW9ucy4gVGhlIFhlbiBvcHRpb25zIGlz
IGNvbXBvc2VkIGJ5IFhlbiBvcHRpb25zIGFuZCwKb3B0aW9uYWxseSwga2VybmVsIG9wdGlvbnMu
CkluIG9yZGVyIHRvIGhhdmUgb3B0aW9ucyBmb3IgYm90aCBYZW4gKHhlbl9oeXBlcnZpc29yKSBh
bmQga2VybmVsCihmaXJzdCB4ZW5fbW9kdWxlKSBjb21wb3NlIHRoZSBjb21tYW5kIGxpbmVzLgoK
U2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29t
PgotLS0KIGdydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYyB8IDI1ICsrKysrKysrKysr
KysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAyNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIGIv
Z3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jCmluZGV4IDY0ZjY4NWRlNi4uYmY2NmRi
M2ViIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMKKysrIGIv
Z3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jCkBAIC0zMDIsNiArMzAyLDI5IEBAIGZh
aWw6CiAKICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lPLCAiZmFpbGVkIHRvIGluc3Rh
bGwvdXBkYXRlIEZEVCIpOwogI2Vsc2UKKyAgY29uc3QgY2hhciAqeGVuX2NtZGxpbmUsICpzdGFy
dCA9ICJwbGFjZWhvbGRlciAtLSAiOworICBjaGFyICpuZXdfY21kbGluZTsKKworICAvKiBDb25j
YXRlbmF0ZSBYZW4gY29tbWFuZCBsaW5lIHdpdGgga2VybmVsIGNvbW1hbmQgbGluZSAqLworICBp
ZiAoIW1vZHVsZV9oZWFkIHx8ICFtb2R1bGVfaGVhZC0+Y21kbGluZSB8fCAhbW9kdWxlX2hlYWQt
PmNtZGxpbmVfc2l6ZSkKKyAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKKworICB4ZW5fY21kbGlu
ZSA9IHhlbl9oeXBlcnZpc29yLT5jbWRsaW5lID8geGVuX2h5cGVydmlzb3ItPmNtZGxpbmUgOiAi
IjsKKyAgaWYgKGdydWJfc3RybmNtcCh4ZW5fY21kbGluZSwgIi0tICIsIDMpID09IDAgfHwKKyAg
ICAgIGdydWJfc3Ryc3RyKHhlbl9jbWRsaW5lLCAiIC0tICIpICE9IE5VTEwpCisgICAgc3RhcnQg
PSAiIjsKKyAgbmV3X2NtZGxpbmUgPQorICAgIGdydWJfeGFzcHJpbnRmICgiJXMlcyAtLSAlcyIs
IHN0YXJ0LCB4ZW5fY21kbGluZSwgbW9kdWxlX2hlYWQtPmNtZGxpbmUpOworICBpZiAoIW5ld19j
bWRsaW5lKQorICAgIHJldHVybiBncnViX2Vycm5vOworCisgIGdydWJfZnJlZSAoeGVuX2h5cGVy
dmlzb3ItPmNtZGxpbmUpOworICBncnViX2ZyZWUgKG1vZHVsZV9oZWFkLT5jbWRsaW5lKTsKKyAg
eGVuX2h5cGVydmlzb3ItPmNtZGxpbmUgPSBuZXdfY21kbGluZTsKKyAgeGVuX2h5cGVydmlzb3It
PmNtZGxpbmVfc2l6ZSA9IGdydWJfc3RybGVuIChuZXdfY21kbGluZSk7CisgIG1vZHVsZV9oZWFk
LT5jbWRsaW5lID0gTlVMTDsKKyAgbW9kdWxlX2hlYWQtPmNtZGxpbmVfc2l6ZSA9IDA7CisKICAg
cmV0dXJuIEdSVUJfRVJSX05PTkU7CiAjZW5kaWYKIH0KQEAgLTUwNyw3ICs1MzAsNyBAQCBncnVi
X2NtZF94ZW5fbW9kdWxlIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXygodW51c2Vk
KSksCiAgIHhlbl9ib290X2JpbmFyeV9sb2FkIChtb2R1bGUsIGZpbGUsIGFyZ2MsIGFyZ3YpOwog
ICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9OT05FKQogICAgIHsKLSAgICAgIGdydWJfbGlz
dF9wdXNoIChHUlVCX0FTX0xJU1RfUCAoJm1vZHVsZV9oZWFkKSwgR1JVQl9BU19MSVNUIChtb2R1
bGUpKTsKKyAgICAgIGdydWJfbGlzdF9hcHBlbmQgKEdSVUJfQVNfTElTVF9QICgmbW9kdWxlX2hl
YWQpLCBHUlVCX0FTX0xJU1QgKG1vZHVsZSkpOwogICAgICAgbGYyX3N0YXJ0ICgmbW9kdWxlLT5s
ZjIpOwogICAgIH0KIAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
