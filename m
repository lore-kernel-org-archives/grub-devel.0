Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5B8CFC7115C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 06:44:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUJqR-0007Sk-WE; Wed, 25 Jun 2025 02:42:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqK-0007QK-6y
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:48 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqC-0007OZ-68
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:47 -0400
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-ad891bb0957so212646466b.3
 for <grub-devel@gnu.org>; Tue, 24 Jun 2025 23:42:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750833758; x=1751438558; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=uBueGDriZMBGkjmu40Nj+3fDQBgWbCNfyx4WnKYErB4=;
 b=M0VDa6yQVBXfunawsGk9MUmDs7TBdhOPfCrFAqcnQP0SAKoGwD6mdERs8Fj7L+lX20
 NhKdPPDANhvFV6WQFH959yYHK9XDrrDmwUhw/gtwCb7+mjLK5UT/cQ657TBnv6h+e4cH
 kpXoMceacLnFfM5ihvVIQTQkuv7do1tgHRqd0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750833758; x=1751438558;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=uBueGDriZMBGkjmu40Nj+3fDQBgWbCNfyx4WnKYErB4=;
 b=UeqSpPRN4O9VIPlgeP2H8r5gK9+gWcCp3OOeZBKoXeG92lWElu0ZcG9Fbl3dqWgH+K
 FpJnbfs1Be1FSyp9TITW1rMMjCpugYeUizR+x/g/e/mGgApZL1s7eGuK2IlQGgGouAXG
 2M393L6XSIF0nV9SeWmIx8AOkWJdbf863aRC3bLZKm21u/eVbrX4DMdsOmGwCUrBfghc
 4Aw5ilJ6LNw97Xf7G10CRgtW/qSZUdGy5NjezIKmdA3jOfgjXH3Q/S1r/WJsu4M+Z59p
 tLdMMcyPzaNMGznh3xeSg2UnOMuI+v4CNcOx0dGDCEEqzahJl9s6gDsBUYBfOiDS8JWX
 /R2w==
X-Gm-Message-State: AOJu0YyOujAH/LgDF0gzhxGqbFEvQTcsd6dMCNBXUubPbz5gIg0TSxmt
 hMTNrAR2wmT+x6vVOgjyvuiukmx7q26dhUCRx2dMWBv8WvbDnqhAjw94tA+E5KCp44SwM1R7Sma
 IzmDeBfT7qg==
X-Gm-Gg: ASbGncvBNt9WnkWIjxXu9h4wzeIivSIPUvChO1BqL7i1O8J02XkS60jUttellVq1ZRo
 vitfm44bLXB8lHbjvPCE81DgITQMpBFhQkaqFjRCdIILUvCGAtpaRuEqpeWXJ2rEYcR17iN/60y
 RmAZclkgMQdAKa2/NXn9j87B8CJaMa4RN7GPIJMpRkNNU0H/8yzTKkuTNmb5Z4NYTkuDHwDSx4C
 3+L01kkoinAhxfPPDu8xHrXVqpSua6FSBaPC0tb1gqeSL7GSGu+swomGOta0T7RZV8QRJGZr+Xx
 Vn4AmPto47Hsj7vxzrpRq1FZkPtPhywOAYGp1tPqW2TpQtoTJ5PO7wJ814yGt0TfEh1oNfXsL2F
 +MjhC0sM5xbRinBffzU4NfEurfQ==
X-Google-Smtp-Source: AGHT+IGL+KUty4PhUuvuX4OEEi5aLa3yW62XdIs+D1a+uFXiwpdwLUNAe0Qanawhp5zE/tnR89GPrw==
X-Received: by 2002:a17:907:db15:b0:ade:31bf:6119 with SMTP id
 a640c23a62f3a-ae0bebe9b2dmr193588066b.12.1750833757803; 
 Tue, 24 Jun 2025 23:42:37 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ae0a1f704ecsm302430666b.97.2025.06.24.23.42.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Jun 2025 23:42:37 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v3 4/6] loader/efi/linux: Use proper type for "len" variable
Date: Wed, 25 Jun 2025 07:42:25 +0100
Message-ID: <20250625064229.17960-4-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625064229.17960-1-frediano.ziglio@cloud.com>
References: <20250625064229.17960-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

QWx0aG91Z2ggdGhlIGxlbmd0aCBzaG91bGQgbm90IGV4Y2VlZCAyXjMxIGdydWJfc2l6ZV90IGlz
IG1vcmUKc3VpdGFibGUgZm9yIHRoYXQgdmFyaWFibGUuICJsZW4iIGlzIHVzZWQgdG8gY29tcHV0
ZSB0aGUgc2l6ZQpvZiBidWZmZXJzIHdoaWNoIGluIEMgaXMgYSBzaXplX3QsIG5vdCBhIGludC4g
SXQgaXMgdXNlZApmb3IgR1JVQl9FRklfQllURVNfVE9fUEFHRVMgd2hpY2ggZXhwZWN0cyB1bnNp
Z25lZCB2YWx1ZXMuCkl0IGlzIGFzc2lnbmVkIHRvIGxvYWRfb3B0aW9uc19zaXplIHdoaWNoIGlz
IHVuc2lnbmVkLCBub3Qgc2lnbmVkLgoKU2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxm
cmVkaWFuby56aWdsaW9AY2xvdWQuY29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4
LmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvbGludXguYwppbmRleCA1YmVmY2U0ZDcuLjNiNWM0ZWQxNyAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9s
aW51eC5jCkBAIC0xOTAsNyArMTkwLDcgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdl
IChncnViX2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogICBncnVi
X2VmaV9ib290X3NlcnZpY2VzX3QgKmI7CiAgIGdydWJfZWZpX3N0YXR1c190IHN0YXR1czsKICAg
Z3J1Yl9lZmlfbG9hZGVkX2ltYWdlX3QgKmxvYWRlZF9pbWFnZTsKLSAgaW50IGxlbjsKKyAgZ3J1
Yl9zaXplX3QgbGVuOwogCiAgIG1lbXBhdGggPSBncnViX21hbGxvYyAoMiAqIHNpemVvZiAoZ3J1
Yl9lZmlfbWVtb3J5X21hcHBlZF9kZXZpY2VfcGF0aF90KSk7CiAgIGlmICghbWVtcGF0aCkKLS0g
CjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
