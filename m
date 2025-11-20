Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A958BCF9C7A
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 18:42:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM9bl-0004uQ-9f; Thu, 20 Nov 2025 13:42:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9bj-0004uE-R7
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:42:15 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9bh-0007Qs-Uz
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:42:15 -0500
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-882390f7952so11956666d6.3
 for <grub-devel@gnu.org>; Thu, 20 Nov 2025 10:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763664132;
 x=1764268932; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=aViVe9Gu5UwcnUr1EX2txtXSX/aRF8xLkTggwKrsQf4=;
 b=BBYGM6e76hTp0U6VWEQVJzX1bINNqN3fNeIn+k7Ahkhisg7Hvzm+5SgF/4JCwB0qCc
 NaDnSA6P348GHW/pdmwbEAKdgBrVw3iUoTUYAGGMLss84CF1Bj2YRskVco+BONfWNIGd
 LGr/86DOmcY9XYHSP859NP8J6tdeVTsjt1ethkYDdxlif/O31MtHziLN3gQGPzHmzjq0
 hn0fxUW3bccPPK8zdp0H/wT95L3uE68brSpMM32/Bl4DPFebwrXcnjyV8tasZ9MCKUgt
 4dcFWkFSubegd+TPWYKUTRNtYnPpR41UrdN3Cq5keqytL0GHUmGXt0r42IprJ2wbf6Sf
 84Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763664132; x=1764268932;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=aViVe9Gu5UwcnUr1EX2txtXSX/aRF8xLkTggwKrsQf4=;
 b=maXDcrDk5ez1+s4S0fClJ/t50P4IGA7iCfUacWI3si/Hjvu+OYfAp+bprhBdxBcj6o
 mW8nxFVEQNof+DOeG/D6bHr8CuYPBjDrAGFB37xtOgilP2hnihLwyAw/T+RKD7Ov52OA
 /Pb91+2whXBY+8Bp7ZqpajSgbOIiZZEQlhD+DVtV9TvYTEeQ2I64D92EimUZiURSQh66
 KZEIEgsDd7sw63O/ZOFbRbF0kma+PPWqR0HTzykHvOhCh1Gt8EB6FBFJOy7Q3v+Hdw83
 +IdtldhUTkFGW+tj+1FwTp30z0jNtyDNCrRdS7IxdSoAdYw/ZGYKUFrp30POAw8ffAeZ
 boMQ==
X-Gm-Message-State: AOJu0Yy7/oGZ+YFY0AttYEt5KQswwutO7HTFjxgehOeP1+JcRENPUDFW
 rpYvEsgqHb+880fOSsiBIDeBweZSrZAVv21jk+Y8Um5kgIGhnQgH/awpAKnK5+pLLbsoRx3zLaZ
 1dDA=
X-Gm-Gg: ASbGnctED4eqvO7E9JfyZBVB/LbNM0+JYsLiRP5NIPop+vW17DHDAbWOFudTY2umqSQ
 ErMdRVFfGoMNZ9JC5Hbzjm9mgRl2D9jPM8K/EyfqjZvb6GTf69hhjB7u9HqEqzpLQuiD0kuLHSl
 2O6R1CqV2qa2xVFWahTVUgbkVr4tC3EjQJVGS34yng2b+yEBj3MKGkGImQyOiJSeDljVnLlgT47
 S7edcvj/otwd+tDm8UbltX79b0CGECfrvs6tv6tJlGevKLP/vZCqNwPLMr0phco/qrDcaypFwRe
 tBibBGBy/Mkr0QwaioqZDZtzUywrW3PtA2Z4R8JWXcA4eokJXkzycmzbzTXUkoJJhchKBWnIB6R
 ds/ECgps4v1dUkDZgHkV1f25Nrdb5Rn/VQTm08Lu3ieP/arq1i1lxgRG3HlJgZ9HndduGT4ZZSu
 +lvVgeFBIydfdbdwCpH2kohSarICJzkQ==
X-Google-Smtp-Source: AGHT+IFBzSA5N2xtmCQnxAllA6rIN6C+hqCiCTi8pvQ0NoRkmIRsFKh6hKAPxfy+OtwyT9AmvXEABA==
X-Received: by 2002:a05:6214:5f09:b0:880:4b27:1888 with SMTP id
 6a1803df08f44-8846dfb0461mr57411716d6.3.1763664132382; 
 Thu, 20 Nov 2025 10:42:12 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-8846e47161esm22843766d6.20.2025.11.20.10.42.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Nov 2025 10:42:12 -0800 (PST)
Date: Thu, 20 Nov 2025 12:42:02 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH v3 2/4] bootstrap: Migrate linguas.sh into bootstrap.conf
Message-ID: <20251120124202.77c05654@crass-HP-ZBook-15-G2>
In-Reply-To: <20251119213419.so4rxvyji2xaqffq@tomti.i.net-space.pl>
References: <cover.1763581254.git.development@efficientek.com>
 <6b6fed0beba3687551c7cba49a1d4a5a7679cf10.1763581254.git.development@efficientek.com>
 <20251119213419.so4rxvyji2xaqffq@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gV2VkLCAxOSBOb3YgMjAyNSAyMjozNDoxOSArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBXZWQsIE5vdiAxOSwgMjAyNSBhdCAwMTo0OToxOVBN
IC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IEJvb3RzdHJhcCBoYXMgaW5mcnVzdHJ1
Y3R1cmUgZm9yIGRvd25sb2FkaW5nL3VwZGF0aW5nIHByb2plY3QgcG8gZmlsZXMKPiA+IGFuZCBn
ZW5lcmF0aW5nIHRoZSBMSU5HVUFTIGZpbGUuIEl0IHVzZXMgd2dldCBpbnN0ZWFkIG9mIHJzeW5j
LCBidXQKPiAKPiBCb3RoIHdnZXQgYW5kIHJzeW5jIGFyZSBtaXNzaW5nIGZyb20gSU5TVEFMTCBm
aWxlLiBDb3VsZCB5b3UgYWRkIHRoZW0gdGhlcmU/Cj4gSWYgeW91IGRvIHRoYXQgeW91IGNhbiBh
ZGQgbXkgUkIgdG8gYWxsIHBhdGNoIGZyb20gdGhpcyBzZXJpZXMuCgpJIHRoaW5rIEkgc2hvdWxk
IG5vdCBhZGQgdGhlIHJzeW5jIGFzIGEgcmVxdWlyZW1lbnQgbm93IHRoYXQgdGhlCnBhdGNoZXMg
dXNlIHRoZSBib290c3RyYXAgY29kZSBmb3IgZG93bmxvYWRpbmcgdHJhbnNsYXRpb25zLiBJdAph
cHBlYXJzIHRoYXQgdGhlIG9ubHkgcGxhY2Ugd2hlcmUgcnN5bmMgbWlnaHQgYmUgdXNlZCBpcyBp
bgpnbnVsaWIvYnVpbGQtYXV4L2dudS13ZWItZG9jLXVwZGF0ZSwgd2hpY2ggeW91IG1pZ2h0IGJl
IHVzaW5nIHRvIHVwZGF0ZQp0aGUgZG9jdW1lbnRhdGlvbiBvbiBnbnUub3JnLiBDdXJyZW50bHks
IEkgZG9uJ3QgdGhpbmsgd2UgaGF2ZSBhIHBsYWNlCnRvIGRvY3VtZW50IHJlcXVpcmVtZW50cyBu
ZWVkZWQgYnkgcHJvamVjdCBtYWludGFpbmVycy4gSWYgd2Ugd2FudCB0bwpkb2N1bWVudCB0aGF0
IGl0IHNob3VsZCBiZSBpbiBhIHNlcGFyYXRlIHNlcmllcy4KCk9mIGNvdXJzZSByc3luYyBpcyBz
dGlsbCB1c2VkIGluIHRoZSwgbm93IGRlcHJlY2lhdGVkLCBsaW5ndWFzLnNoLCBidXQKdXNlcnMg
c2hvdWxkIG5vdCBiZSB1c2luZyB0aGF0LiBJIGxlZnQgbGluZ3Vhcy5zaCBhcyBhIGZhbGxiYWNr
IGluIHRoZQp1bmxpa2VseSBjYXNlIHRoYXQgdGhlcmUncyBzb21lIGVkZ2UgY2FzZSB3aGVyZSBp
dCBtaWdodCBiZSBuZWVkZWQuIEkKd291bGQgc2F5IGFmdGVyIHRoZSByZWxlYXNlIHdlIHNob3Vs
ZCByZW1vdmUgdGhhdCBmaWxlLgoKR2xlbm4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
