Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50BFCC54E64
	for <grub-devel@archiver.kernel.org>; Thu, 28 Mar 2024 14:56:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rprAL-0007ZI-Hm; Thu, 28 Mar 2024 10:55:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprAJ-0007Yx-78
 for grub-devel@gnu.org; Thu, 28 Mar 2024 10:55:39 -0400
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprAG-0007B7-Kd
 for grub-devel@gnu.org; Thu, 28 Mar 2024 10:55:38 -0400
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-1e0f0398553so10605315ad.3
 for <grub-devel@gnu.org>; Thu, 28 Mar 2024 07:55:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1711637733; x=1712242533; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=K4dvk8w3d+6JK9U1hnjQ4WvRHX869epVOTVo2c+h1QE=;
 b=AQ6JXgBblA0+A5DXUD7pMPgVl6D4Y0WmJpnxom4gka3tTTSptDzZog/u4cpzTPHfOR
 7nLWKMnmilEFmfFgOTAkiuEZvTwmi1BaD/vgbfvvm4kcKBd8TWVCeyu7EI8x1Qm4kFCt
 ZUjWwubGRFiZZcW+wUAzBWaFwQh7ngh2Vpq5s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1711637733; x=1712242533;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=K4dvk8w3d+6JK9U1hnjQ4WvRHX869epVOTVo2c+h1QE=;
 b=meImh3+WoISS62eLC7C1MhlSN/74lqDmmf0hTfw4t8BCHRjLou0x9oA2eedjTGRU1i
 YVqTPMwNu+HqnfRljhwkocnaZmI8yvrmdKdHkq0dSNKsVb9Jht3+mI+El6NrgOcwXsIa
 jnRq5r765n4XOD9o60URhzByYAKk+WYue9qapMnB2s11qWsikgmZScPv9OOsM0vV+aTz
 F7noWeuDkIm2ExWKWZ+xrm7DqvXphPGDpN396vpNvmKY3IAfJI8eTVKGbG8CmtEV8Nhi
 Kt39RD+LnqjLR2z6i4F049cW3XSmc8KBR/pmT1cLJbk8WUkvO82DxZnxjsOubftu2SoH
 Wviw==
X-Gm-Message-State: AOJu0YyCCsQuYm6CJ/kftIaQ3S73465MUKnAE0y0N3BAavOjoAYkw4iD
 wdM8inzVsuBrojIwbXUVAcNbJBY3H9j1HgyuLhqFc9dwvztq3nObPghhld22ipSa6k11IdkShYE
 69HjkvRNZTX0eZPhLDDJ/wzHAGRTGvP+7vVQR1+zCLCNGVj8k7w==
X-Google-Smtp-Source: AGHT+IFj4p3cqEb/7PkUQBjfl85AJSQxYrEXuM0qB5AlVN1pQX4AU38/iaWhGE2EQmScp8P0SUqHrWL62katOtXlMUs=
X-Received: by 2002:a17:902:e549:b0:1e0:b759:fe07 with SMTP id
 n9-20020a170902e54900b001e0b759fe07mr3627524plf.23.1711637732641; Thu, 28 Mar
 2024 07:55:32 -0700 (PDT)
MIME-Version: 1.0
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-8-ross.lagerwall@citrix.com>
 <CAEaD8JOAfQ=fsze+a=+LQRB5Krh+uohCK2bd3adXKwfqyUzTkw@mail.gmail.com>
In-Reply-To: <CAEaD8JOAfQ=fsze+a=+LQRB5Krh+uohCK2bd3adXKwfqyUzTkw@mail.gmail.com>
Date: Thu, 28 Mar 2024 14:55:20 +0000
Message-ID: <CAG7k0Epd9aHkha-3Lw5cSGqDkBgzRrMQ-nmZXCEDMj08Xkj=dA@mail.gmail.com>
Subject: Re: [PATCH 7/7] verifiers: Verify after decompression
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.08,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXIgMTUsIDIwMjQgYXQgNzoyNuKAr0FNIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBWZXJpZnlpbmcgYWZ0ZXIgZGVj
b21wcmVzc2lvbiBpcyBhIGJhZCBzZWN1cml0eSBwcmFjdGljZS4gSXQgcmVsaWVzIG9uIGRlY29t
cHJlc3Npb24gaGF2aW5nIG5vIHNlY3VyaXR5IGhvbGVzLiBHaXZlbiBob3cgY29tcGxleCBkZWNv
bXByZXNzaW9uIGlzLCB0aGlzIGlzIGFsbW9zdCBndWFyYW50ZWVkIHRvIGJlIGZhbHNlLgo+CgpQ
b2ludCB0YWtlbi4uLiBJJ2xsIGRyb3AgdGhpcyBwYXRjaCBhcyBpdCBpcyBub3QgZXNzZW50aWFs
IHRvIHRoZSBnb2FsCm9mIGJvb3RpbmcgU2VjdXJlIEJvb3RpbmcgWGVuIHZpYSBHUlVCLgoKVGhh
bmtzLApSb3NzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
