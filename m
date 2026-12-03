Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B938A606AC48
	for <grub-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7fsJfyF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xZ8LO-00036f-UQ; Thu, 03 Dec 2026 10:03:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1xZ8LM-00036G-R9
 for grub-devel@gnu.org; Thu, 03 Dec 2026 10:03:32 -0500
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1xZ8LJ-0000h4-JP
 for grub-devel@gnu.org; Thu, 03 Dec 2026 10:03:32 -0500
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-53664f25cd5so18347651cf.2
 for <grub-devel@gnu.org>; Thu, 03 Dec 2026 07:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310208; cv=none;
 d=google.com; s=arc-20260327;
 b=K1kOghx0uPjgJgKU+/19nMLXkCQ3QXvQquh1AeF5UV4iVoLPywnhUoDVZw4/y7JuVU
 86LJBbJxjR12N7zGZ07o4ISrt2zYGRt/HOPImwC75IBB6zel5OjD5ERY1X/E1NGgQ8mY
 nqFhTY10z57MXh9RS5FRkOjfjbl6K4hY6+NJOnYGnx/BzbO1cU5Lb330UudJ3iCt9c6E
 YH/dKWiG0pWqxdUei0Y0pPAyJKu/cRpmReBArEhUODxmoRRsUqj3gs3iVsiLyh28OVb8
 sMuy/wHCfMgNqGuGaACJbZcTgheDcDdDgnZnEzCNoXtBYBoSUyWtmBMzlol2jDliMQ5s
 xhjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=DD7RD8t17dWcTdxOx50A49AHPs5nZ0oXCw6wjFP23Kk=;
 fh=kmj3M/7Xd/lptCbLYbqALVsmHjPpObSJMocmGAt1fcc=;
 b=q3uVH57o+UCl9boNK3bj2t5e+k9QTvLx2lCP0Iu89Do/1sHvRzuq0kRU3p9vIN5PkM
 574Z0tEEYjSx56gmSBcfOHwpJ6AIe9Gq4Dh32NEuYy3Cv785AE+ouAE7IuxvFT47sPET
 0qNooIKRy3zXvN1ZJohRG51rVTBAFNBAWsQYQ+4OAwV7LPkKGaIzz+ViqkUyFj9RTBCO
 glDHu77LYc0FKPHinB0nNRTBBJiT265mkg3bvPQmasw+uvmN45nDnoFXi951OQ6xkINZ
 7BuX2LxDR3gcy235CAIqjWTbcIQAxJcZcR9AlkqJegHwBPfsT6h2Zm00vnqb8e7E//8h
 Cp7g==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796310208; x=1796915008; darn=gnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DD7RD8t17dWcTdxOx50A49AHPs5nZ0oXCw6wjFP23Kk=;
 b=o7fsJfyF2LoHhxmYgD2fFTMs6pyS4ON4VZtRMKGQwg9qTaMnS0c81M8LETQpl2f4v5
 UZLSNMg5/NykXqJ8uGXjmacxcH3Ickxmho4YxHMECengE/50tqYOHRePfQGUfXhHGIvp
 b3XOIuXiw3Hq/4PovPuUoPIJzVjW7EW0X8/HfILVmlc7RUKRGnPaU/vzFK29U9NlrYGX
 jPXQOwCTaCkw2CM04Ud1pwlqXZsyDbic40yOiMjQgeeOI19ZSfPFYSWaAbWyV9CZNdGs
 fP1ZsJzP5Rsg+LcDFlz/EOMGunlp3hVA2S1fPqRZTNbokXzspZ8doitvprcdjlhK2VkI
 EuWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796310208; x=1796915008;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DD7RD8t17dWcTdxOx50A49AHPs5nZ0oXCw6wjFP23Kk=;
 b=ih5qDIKDZg0oMbkIZdzmbWWpMmEHg4YbamGaljTGRJqjbQO3yQsD32lyYkm0A0jDwm
 1+HIVQyC0q1uTLljNzQfpggBqqR1Qs69LhNQAm2xrIxQk9XF+R/fLC28WQAOB8mFP8yX
 52WZGFohnLEh64qL1uFWBxEXDOTeTzRXCzEgPE1++pV5bso9a9EKoUc8sagEmwq69Lo4
 7IkAOQbDXNU5I3f4IrWzjPhzgOehwh+oFt8Pud9VqJFXSVWnyGK7j1jFRnn2OURzH8Mr
 LkRe6gZQABdaDmrMUmbOgUWYwjM87zVOoHvkUWsCapy3IJsI2VhBIELo9c1CLPPNYt7h
 8yyQ==
X-Gm-Message-State: APuU4Z/D3MJdGFdWbLEX5UEbH/do2h/ClU2jJqiIkURSkK7xwbTRR3z+
 Q9O/Twm2OOQyMZQuVj5/120kgqaE5Xfnf5A+prSKjYqO/brh2rt7iDLeUf3d6iSR4sEzhoAs9T9
 AY8rIivtmHZvNpcAgriC1QZFy4yu9A727rfjnoSo=
X-Gm-Gg: AZFdTZdTOafPSZOUln9T1hkoakoOt9e2Rr9zW4x0SLCPQfSTJSe9NdT2l/N0/pLBwDY
 hrGd1CSmLWCIpZDXPxnJe7zF/1W98o3W7KikvnoNoWdRGdjFnztgngCkJt8ujmYDNSrRDAy4Uoa
 Es0gVpaA3Z3FIbU3pCp2XIqNpQ/0eBbjmHBl4OEwAUuYoZNcw4+Hn2PezC6FMN/LTKlV//9yvsO
 Wpyt3C3HvEH43a64XH+Seu1dgqR4s6EIwAd8XG8qIKDM+RKfcqS3AGe9Ev7FDGiEV3VzwEOQlJc
 PH2y9bC7bQjAk7fse/dig7dUcFtTREp69dPKoxFJ2AbeZmejEBib6zMRYaf2cK/X58xkiywFqvO
 588EhdEydZzbDfh0MyuBiOcuBGMndk/h4S84NjKx2BwL3Vx02rEbZaZ2E/4Ndn3zMttxdkQ==
X-Received: by 2002:a05:622a:e143:20b0:55d:37a8:9d96 with SMTP id
 d75a77b69052e-55e2a8fee4cmr27080541cf.2.1796310207951; Thu, 03 Dec 2026
 07:03:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFxuw36T+MrRSq-biR1naH1KuWGiW4gVFUKVfh42HZSsx7f3Lw@mail.gmail.com>
In-Reply-To: <CAFxuw36T+MrRSq-biR1naH1KuWGiW4gVFUKVfh42HZSsx7f3Lw@mail.gmail.com>
From: Aaron Rainbolt <arraybolt3@gmail.com>
Date: Thu, 3 Dec 2026 09:03:16 -0600
X-Gm-Features: Aa3M54p5ysuSXiNpElBMD6Y3yXOG4JJqiSQsq7NCwlt34y89Rj-0J9KA8o_wd9c
Message-ID: <CAFfBHfZkknLke91LLzobzpy0KHYM7ZaceYY3BDw6JAGASkbRpA@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BSECURITY=5D_Three_unreported_heap_OOB_vulnerabili?=
 =?UTF-8?Q?ties_in_nilfs2=2Ff2fs=2Ferofs_filesystem_parsers_=E2=80=94_GRUB_2=2E17_d?=
 =?UTF-8?Q?ev_=28commit_7aa28608=29?=
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: distros@vs.openwall.org, secalert@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=arraybolt3@gmail.com; helo=mail-qt1-x82d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-0.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCA4OjE44oCvQU0gc2FraXRoIGxvbWl0aGEgPHNha2l0aGxv
bWl0aGExNkBnbWFpbC5jb20+IHdyb3RlOgoKLi4uIHNuaXAgLi4uCgo+IFdlIHJlcXVlc3QgY29v
cmRpbmF0ZWQgZGlzY2xvc3VyZSBhbmQgQ1ZFIGFzc2lnbm1lbnQgZm9yIGFsbCB0aHJlZSBmaW5k
aW5ncy4KCmdydWItZGV2ZWwgaXMgYSBwdWJsaWMgbWFpbGluZyBsaXN0Li4uCgotLQpBYXJvbgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
