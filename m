Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 61B30C25B10
	for <grub-devel@archiver.kernel.org>; Mon, 13 May 2024 07:07:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s6Plr-0005Fi-OZ; Mon, 13 May 2024 03:06:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s6PlU-0005Eq-1r
 for grub-devel@gnu.org; Mon, 13 May 2024 03:06:32 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s6PlR-00027u-MI
 for grub-devel@gnu.org; Mon, 13 May 2024 03:06:27 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2e3fa13f018so49235471fa.3
 for <grub-devel@gnu.org>; Mon, 13 May 2024 00:06:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1715583982; x=1716188782; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=ngSgjcgctPXInLz/IiROwi+uiG/bIv1cqQb6YCtcv0Q=;
 b=IEVWmOnoOXqe3t1Ffk0HwMzlT1KZ1bzHFemACWTHv1nG6Pa4U/wrBESXRpk9oJXJ57
 x23NcWdbSh+1J+I09kUBKa1q+ax6e4dQrwCjdn1+LW8ZYVn1k7rRjrxzlvElcB58l1Kx
 v72a7vrnH/eJ9Zz4Ri1D1dJuOuUS3ppgA9zsYuzVdsNpirj8ZTq7rOS40+yw2Y1A+P4/
 3k9s8L/IdRMe9f0l/J0Lx1jDVwwlLYlSqaZvneT3xJ+2Uw/lToFv6im8nnwm00omzGmL
 gPkv/bDkVRgr0LGVJz/uAl/JpRvhWlk1DL9+yGX3/6kezlV+SzqXcWQleZGNhr5cVZuN
 5zRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715583982; x=1716188782;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ngSgjcgctPXInLz/IiROwi+uiG/bIv1cqQb6YCtcv0Q=;
 b=uYYJvMYKTzkQHwcbZ160m6XGx7gEufFGnuRl9wus3Jhxjg1fS5ae7cTxEXQurdwYVG
 sKsobyHNHw8Scn4Uewo7QAptU4mL9Ov0GiSfhNTgX6A9Kgl1jHaNBaxAt3LLwazlBarN
 hvlZHXAGtDAyqAmw2NNzgDHWNyrMZ1CrggaZgFItWv/+ZiO7go3rnsaffZU9IbXFyn8s
 E/soqHnUT00OsZHQi47/WEgyhdk+9uVHUa5E2bkpr+nxJSJWIYlUiNzww/W/ed2lA829
 MlQ9D1vOPxTHT2fgN+4VhpMc2SyvlGBcEtomVGZl/LD+80V1PCKmxM+3YnT6LR3xWcWu
 knOQ==
X-Gm-Message-State: AOJu0YylV98EVrtJHIboN4N1Vf4Rl8bXDqqCIgV/skGuMfHh+8/ZibjW
 qfUKq1as73V9rnGnpyHYpEv2K/SYti419YmdPLuNhFv0ojYHD/kLrMcq+LqpbLoR1g1CFixL4bD
 S
X-Google-Smtp-Source: AGHT+IEQwwJwTD+BzZypjizUtH89IvEum3ZLJ35SzpcL9s8D6OQtTDPZU28CRvA2aW2uyWEDmovFhw==
X-Received: by 2002:a2e:701:0:b0:2e5:374b:bf00 with SMTP id
 38308e7fff4ca-2e5374bbf6fmr47660781fa.33.1715583982558; 
 Mon, 13 May 2024 00:06:22 -0700 (PDT)
Received: from GaryLaptop (111-240-139-253.dynamic-ip.hinet.net.
 [111.240.139.253]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1ef0bad634asm72465095ad.87.2024.05.13.00.06.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 May 2024 00:06:21 -0700 (PDT)
Date: Mon, 13 May 2024 15:06:06 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v15 12/20] cryptodisk: Support key protectors
Message-ID: <20240513070606.giv4kjmnaku2aypz@GaryLaptop>
References: <20240510063508.22265-1-glin@suse.com>
 <20240510063508.22265-13-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240510063508.22265-13-glin@suse.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXkgMTAsIDIwMjQgYXQgMDI6MzU6MDBQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+Cj4gCj4g
QWRkIGEgbmV3IHBhcmFtZXRlciB0byBjcnlwdG9tb3VudCB0byBzdXBwb3J0IHRoZSBrZXkgcHJv
dGVjdG9ycyBmcmFtZXdvcms6IC1QLgo+IFRoZSBwYXJhbWV0ZXIgaXMgdXNlZCB0byBhdXRvbWF0
aWNhbGx5IHJldHJpZXZlIGEga2V5IGZyb20gc3BlY2lmaWVkIGtleQo+IHByb3RlY3RvcnMuIFRo
ZSBwYXJhbWV0ZXIgbWF5IGJlIHJlcGVhdGVkIHRvIHNwZWNpZnkgYW55IG51bWJlciBvZiBrZXkK
PiBwcm90ZWN0b3JzLiBUaGVzZSBhcmUgdHJpZWQgaW4gb3JkZXIgdW50aWwgb25lIHByb3ZpZGVz
IGEgdXNhYmxlIGtleSBmb3IgYW55Cj4gZ2l2ZW4gZGlzay4KPiAKSSdtIGF3YXJlIG9mIHRoZSBj
b25mbGljdCBiZXR3ZWVuIHRoaXMgcGF0Y2ggYW5kIHdpdGggbGF0ZXN0IG1hc3RlcgpicmFuY2gu
IFdpbGwgcmViYXNlIHRoZSB3aG9sZSBwYXRjaCBzZXQgYW5kIHNlbmQgYSBuZXcgdmVyc2lvbi4K
CkdhcnkgTGluCgo+IFNpZ25lZC1vZmYtYnk6IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5t
aWNyb3NvZnQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNl
LmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiBSZXZpZXdl
ZC1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KPiBSZXZp
ZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
