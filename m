Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57743C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 18:31:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7fs8-0004mA-NN; Thu, 16 May 2024 14:30:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7fs1-0004hJ-A1
 for grub-devel@gnu.org; Thu, 16 May 2024 14:30:25 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7frt-0000bN-7Z
 for grub-devel@gnu.org; Thu, 16 May 2024 14:30:24 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2e4b90b03a9so12794491fa.1
 for <grub-devel@gnu.org>; Thu, 16 May 2024 11:30:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715884211; x=1716489011; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=angbyBwRj+ihTR6BpN1AF8JKbeY4adQc/vETFv20PdQ=;
 b=kjEhHswSL1D3ynv61Id4KUPrWENGeuwG5XUmQk0n8uwe7CTL3SbdxAxW5UFCQXPDNZ
 NU7ZT4yAoPKLp8557A49Tt4fW1OnzrO9kZcQkjNmvuSka25tFwUIfHvi017pmSbn6YKB
 LAGJvbWDpbAsxARcluwZRHExv1RtvxqpzpNhLp3e46VBekf/svptgjGA1c/FLs09UD6f
 XIGtKH5ghq8lsNJ44LExqPc1jymkZm4x2uzGK1M8CmhdOVEFzW//qe22owLmH9NlGLlz
 9SPM6hgMjHxQ/OQPFTAsCTr61hsM9QmKTxRYZRFRAtqd0kZTy0o2TR7+zujfrdFkOmLI
 Tvqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715884211; x=1716489011;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=angbyBwRj+ihTR6BpN1AF8JKbeY4adQc/vETFv20PdQ=;
 b=lrfaAE/tuxgnHsFkYdXJURUtact6aJxt1LUZcx7ngHRjNZjYaUihVJHG7NE7MqsISg
 EBWifKdcL+siKOelycf4CMmnrSxZhrYxfg++USKBP2CcuHRsA1j59Jb3NNCcoW5wtIPx
 L/sOpS/IsoTSOhfvwg7GO7660kwpGNcfgWgVwMCf8Qliq6JqmUTojt/kmT6WkqH6MlBF
 28y9/PuuQCFC+y3snFOiBPs9UQSf9GtWOryXp+J4GOn8gaBP5obveF/QXDNUSr8/ZL1l
 4eFspFXm7zNG0eFafFRzZUYIIlAot+z/alXsHUg6FrTdzPAG50WzCg+5p5aoDWSaYeLA
 pN6Q==
X-Gm-Message-State: AOJu0YwM6l274OoA7GfKiVQ8llKI6k1N0lSzsu4kjOO3dxoALOQROkTb
 p34obAdqD824HZzbEIKdgRLUJLM1bjmY5MTJYeSE976tJEjU0hLm3CJv6hCVOLVZVWLE45qfsKm
 QQ97FdkGwEhMNOSZ/Z5j+BbBZWuv4S51z1CM=
X-Google-Smtp-Source: AGHT+IGNj8Pqmg0YhEaLfp0OLIm9UAtf5eyqY6x/QeyMEaf5+tME9wMbTN5UVHrbo4ufs3dw9wxQxEpbwnQJ2qaufhY=
X-Received: by 2002:a05:651c:22f:b0:2e2:113c:cbab with SMTP id
 38308e7fff4ca-2e51ff530b0mr156657671fa.21.1715884210893; Thu, 16 May 2024
 11:30:10 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 16 May 2024 21:29:59 +0300
Message-ID: <CAEaD8JMOSF43t9UuCtH8CaqHqdKcRgZwFzw1zKbbo91kJL4=KA@mail.gmail.com>
Subject: [PATCH 0/3] Upgrade to libgcrypt 1.10.3
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyB1cGdyYWRlcyB0byBsaWJnY3J5cHQgMS4xMC4zCkZpcnN0
IG9uZSBqdXN0IGltcG9ydHMgbGliZ2NyeXB0IHRhcmJhbGwgYXMtaXMKU2Vjb25kIG9uZSB1cGRh
dGVzIGltcG9ydCBzY3JpcHQKVGhpcmQgb25lIGFkZCBhIHNtYWxsIGFkanVzdG1lbnRzIHRvIG1h
a2UgaXQgd29yayB3aXRoIEdSVUIgeDY0CgotLSAKUmVnYXJkcwpWbGFkaW1pciAncGhjb2Rlcicg
U2VyYmluZW5rbwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
