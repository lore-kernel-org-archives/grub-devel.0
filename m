Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 950A6C7EE2A
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:44:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUQP6-0004k9-Kx; Wed, 25 Jun 2025 09:43:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP3-0004iw-VB
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:06 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP0-0001GC-Uz
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:04 -0400
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-60c60f7eeaaso258241a12.0
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:43:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750858980; x=1751463780; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=iXOgGR+ZPIhxOH0vsDfvCFVYdK/Y4DYnrIZIfgJU/+E=;
 b=MDKsrnML6YTOsNR2CER4c8U58DGp/pPxznBTRhlLRYXm6FD3nTqK6FhWvvkDTxjk0A
 LRzsaE8HBUdrwwUyTDkuH+QY5XqcuFrXnBm35KNUymKxTTj1NcqctFagzrV0Z6YPCZO/
 h+Raem//aOzFgZFxhaosox+mtdflOq10k5uo0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750858980; x=1751463780;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=iXOgGR+ZPIhxOH0vsDfvCFVYdK/Y4DYnrIZIfgJU/+E=;
 b=EoMSLCcKSo50rieItf/bHpsC9f6nQI9BkFS7wriuBFPCgsjtPfBY0o5BB2Epr6+poL
 RS1OvvYLYYnmkpT2xYfxdHpvKiaHSRRFDFcTiRyJWYsmnUY3rg1lnTy0WuSCQgJJgvoy
 P9evy2rGvnlyo2WSTzGMelLQGedTEJBY/1hBswmY6YZL2rJhneoANbLtIHJFzjJZlZWd
 2b9tNTq43EWnh+KI/oj9PRIFV8Rn512LTAYrWus/rcku3J2wi3ak+vgYBww0DBPiPkzc
 a0wPAZ7ZvOZjfxaSmaV5nXPnULX+6aw7AcqPkr6438UKoH+2M9novlhE8X5Gj9/wlyCs
 fDcw==
X-Gm-Message-State: AOJu0YzhZLKM+s0NJ4kJGCouJWDSfY7tHkZccJtqyRPYucLxAIowrNew
 TkcCYmNAV5YNtnCo2eqg1lEeuyh4vtEo2mISH5ZiL2kdRNHcG0qz6F65u9xm2FsqVqhP8hy+GLf
 D/fAzgPE=
X-Gm-Gg: ASbGncuSJjUYFmPmvEI+2ulqdphur+TO12f0jl22TI/Ks/XnQu0fodOfnBAxlyFqnwV
 rTOeZZ0tPudRq6lnN+y4es5SNaStANqu1tecL3w/nBZjTzHhr9auI8c5gxw7EGWC1zqAVVHprPU
 cn92p8D8ZjPiHlrif1McZ0CIQzi4v+yVw1Kuu7Bq8GGDP3tjRaG0xkSqXC9WDxZnMEF4Zc4bnm+
 mVvDLV4Hm2FDrNWGr3GEgu2w5NerLOzuIKozUEtoI/cKhfo+/DUL1iUeedxB8dTVtP1ZllFDlGs
 wsRwQhVm/pP+CDoJCvqk4apoZbis7xBiiSUJ/eX+Gt/7k1J3XEQdOOXHco/URDbG18IDQedPCaq
 qT644hUEPxudvF39yaZG4XEGZeg==
X-Google-Smtp-Source: AGHT+IGO4+/8a/8eJxJalcqhrXfaM+TXTl2CDJewgk3hJPAJR4Z1Qu0tQ9A9OGqVH+9/PpcJQol+Dw==
X-Received: by 2002:a05:6402:26cf:b0:608:2ea3:6538 with SMTP id
 4fb4d7f45d1cf-60c4de9c02dmr2448765a12.16.1750858979949; 
 Wed, 25 Jun 2025 06:42:59 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-60c2f4682e0sm2595047a12.46.2025.06.25.06.42.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Jun 2025 06:42:59 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v4 4/6] loader/efi/linux: Use proper type for "len" variable
Date: Wed, 25 Jun 2025 14:42:41 +0100
Message-ID: <20250625134245.36800-5-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625134245.36800-1-frediano.ziglio@cloud.com>
References: <20250625134245.36800-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x531.google.com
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
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWx0aG91Z2ggdGhlIGxlbmd0aCBzaG91bGQgbm90IGV4Y2VlZCAyXjMxIGdydWJfc2l6ZV90IGlz
IG1vcmUKc3VpdGFibGUgZm9yIHRoYXQgdmFyaWFibGUuICJsZW4iIGlzIHVzZWQgdG8gY29tcHV0
ZSB0aGUgc2l6ZQpvZiBidWZmZXJzIHdoaWNoIGluIEMgaXMgYSBzaXplX3QsIG5vdCBhIGludC4g
SXQgaXMgdXNlZApmb3IgR1JVQl9FRklfQllURVNfVE9fUEFHRVMgd2hpY2ggZXhwZWN0cyB1bnNp
Z25lZCB2YWx1ZXMuCkl0IGlzIGFzc2lnbmVkIHRvIGxvYWRfb3B0aW9uc19zaXplIHdoaWNoIGlz
IHVuc2lnbmVkLCBub3Qgc2lnbmVkLgoKU2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxm
cmVkaWFuby56aWdsaW9AY2xvdWQuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxka2lw
ZXJAbmV0LXNwYWNlLnBsPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAyICst
CiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkv
bGludXguYwppbmRleCAzOGQ1MjQzZmUuLjIxMTU3OGZlMiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCkBA
IC0xOTAsNyArMTkwLDcgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIChncnViX2Fk
ZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogICBncnViX2VmaV9ib290
X3NlcnZpY2VzX3QgKmI7CiAgIGdydWJfZWZpX3N0YXR1c190IHN0YXR1czsKICAgZ3J1Yl9lZmlf
bG9hZGVkX2ltYWdlX3QgKmxvYWRlZF9pbWFnZTsKLSAgaW50IGxlbjsKKyAgZ3J1Yl9zaXplX3Qg
bGVuOwogICBncnViX3NpemVfdCBhcmdzX2xlbjsKIAogICBtZW1wYXRoID0gZ3J1Yl9tYWxsb2Mg
KDIgKiBzaXplb2YgKGdydWJfZWZpX21lbW9yeV9tYXBwZWRfZGV2aWNlX3BhdGhfdCkpOwotLSAK
Mi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
