Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94FD8EE7FF4
	for <grub-devel@archiver.kernel.org>; Mon, 11 Sep 2023 13:36:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qfh5G-0005Bw-GM; Mon, 11 Sep 2023 09:36:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anthony.perard@cloud.com>)
 id 1qfh5D-0005BO-QF
 for grub-devel@gnu.org; Mon, 11 Sep 2023 09:36:07 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anthony.perard@cloud.com>)
 id 1qfh58-0007B8-MY
 for grub-devel@gnu.org; Mon, 11 Sep 2023 09:36:07 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-401d2e11dacso34853225e9.0
 for <grub-devel@gnu.org>; Mon, 11 Sep 2023 06:36:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1694439361; x=1695044161; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=0gxQ6w2wUj+BcpV3cpxumLUfQKzbyWBe3gnCFvPYEho=;
 b=Ov1NokzBdHHzeoRJhAp9X+Z5Rf9Q6fAXUdiHeIbRiqlpCuUTcNqdTfEecl2Wn4KRMB
 FDVPVyfQLNqO4lPxgY2uk2pcFgyt/HLqyY32vrWjRQqeWqLyOz86lqFQfIGkbijEUv6R
 ao5qasLoB8ObzmG8DNLyO/tXzk7P7gt+J9cyw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694439361; x=1695044161;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0gxQ6w2wUj+BcpV3cpxumLUfQKzbyWBe3gnCFvPYEho=;
 b=esbuA8ySGI4VadExWbSw2LgDeH3PqW9GbaNZtPiQhtGEMZTqs+k0qqDpJqIjxs1kjD
 JHKPPxQWWzvxqKyc654RkaLng1mh57ZcK7VPVfw+ChWUAff291aV935xq33CGhyebNcn
 NQ+SBcKt/nxTPlD+i7Szl1BTU1JxTGweSJtjNt3vUwO6s+VeiScFO1cfGoA1hUvsQ3L7
 /KlYlKFV4AHwVMh4a8Jl5V7eB72zrErWGzeLttXgM5yOpdT8Twt0i12ACqBIDuOuDo8j
 icSLFBqWOJdTmZnDa+/svvTZGnLCKyARbK3PKVy7iv7Sm+TMb/GKIVTMpXrMc0pfSXuF
 tS9A==
X-Gm-Message-State: AOJu0YxqmC4AQ24JCSBEqtFzyP7IVQgMTa2ac/IspyQsi3ul41dTIgdd
 bse1MEoiCFCVK9nJrkqjUAEUug==
X-Google-Smtp-Source: AGHT+IHhtMVGZkh9qCqNOYbtmca5yEhLDdW41H1FMeE6N+xnzHZDmWEZYFho7sZC4DBGwCuchGXuzQ==
X-Received: by 2002:a5d:4dc5:0:b0:319:6e54:a49b with SMTP id
 f5-20020a5d4dc5000000b003196e54a49bmr9961414wru.7.1694439360648; 
 Mon, 11 Sep 2023 06:36:00 -0700 (PDT)
Received: from perard.uk.xensource.com (default-46-102-197-194.interdsl.co.uk.
 [46.102.197.194]) by smtp.gmail.com with ESMTPSA id
 y11-20020adfd08b000000b003140fff4f75sm10015912wrh.17.2023.09.11.06.35.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 11 Sep 2023 06:36:00 -0700 (PDT)
Date: Mon, 11 Sep 2023 14:35:59 +0100
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] templates/linux_xen: Fix XSM entries generation
Message-ID: <d642143e-cc8c-4c60-87f0-bac2c0230b7e@perard>
References: <20230815140053.54547-1-anthony.perard@citrix.com>
 <20230831174652.6ytmbpnhwyhjjf6r@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230831174652.6ytmbpnhwyhjjf6r@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=anthony.perard@cloud.com; helo=mail-wm1-x332.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, HEADER_FROM_DIFFERENT_DOMAINS=0.249,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Anthony PERARD via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Anthony PERARD <anthony.perard@citrix.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBdWcgMzEsIDIwMjMgYXQgMDc6NDY6NTJQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgQXVnIDE1LCAyMDIzIGF0IDAzOjAwOjUzUE0gKzAxMDAsIEFudGhvbnkg
UEVSQVJEIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gSXQgdHVybnMgb3V0IHRoYXQgc2V0dGlu
ZyAkeGVuX3ZlcnNpb24gaW4gbGludXhfZW50cnlfeHNtKCkgb3ZlcnJpZGUKPiA+ICR4ZW5fdmVy
c2lvbiBpbiB0aGUgbG9vcCBvdmVyICR4ZW5fbGlzdC4gVGhpcyBtZWFucyB0aGF0IG9ubHkgb25l
Cj4gCj4gcy94ZW5fbGlzdC9yZXZlcnNlX3NvcnRlZF94ZW5fbGlzdC8/Cj4gCj4gSSBleHBlY3Qg
eW91IGJhc2VkIHlvdXIgcGF0Y2ggb24gZWFybGllciB2ZXJzaW9uIG9mIHRoZSBHUlVCIHdoaWNo
IHVzZWQKPiAkeGVuX2xpc3QgaW4gZmFjdC4gRGlkIG5vdCB5b3U/IEFuZCB0aGlzIGJyaW5ncyBh
bm90aGVyIHF1ZXN0aW9uLgoKWWVzLCBJJ3ZlIGRldmVsb3BlZCB0aGlzIHBhdGNoIGZvciB0aGUg
dmVyc2lvbiBpbiBEZWJpYW4gQm9va3dvcm0uCgo+IElzIHRoaXMgcGF0Y2hlZCBiYXNlZCBvbiBs
YXRlc3QgR1JVQiBnaXQgbWFzdGVyIGJyYW5jaD8KClllcywgSSd2ZSByZWJhc2VkIHRoZSBwYXRj
aCBvbiB0aGUgZ2l0IHRyZWUgYmVmb3JlIHNlbmRpbmcgaXQuCgo+ID4gZW50cnkgcGVyIFhlbiB2
ZXJzaW9uIGlzIGdvaW5nIHRvIGVuYWJsZSBYU00sIGJ1dCBhbGwgZnVydGhlciBlbnRyaWVzCj4g
PiBhcmUgZ29pbmcgdG8gaGF2ZSAiKFhTTSBlbmFibGVkKSIgaW4gdGhlaXIgdGl0bGVzIHdpdGhv
dXQgZW5hYmxpbmcKPiA+IFhTTS4KPiA+Cj4gPiBXaGVuIGEgInhlbnBvbGljeS0keGVuX3ZlcnNp
b24iIGZpbGUgd2FzIGZvdW5kIGZvciB0aGUgY3VycmVudAo+ID4gJHhlbl92ZXJzaW9uLCBpdCB3
b3VsZCBiZSBvdmVyd3JpdGUgJHhlbl92ZXJzaW9uIHRvIGFkZCAiKFhTTQo+IAo+IHMvYmUvLwo+
IAo+ID4gZW5hYmxlZCkiIHRvIHRoZSBtZW51IGVudHJ5IHRpdGxlLiBPbmNlIGNoYW5nZSwgdGhl
IG5leHQgY2FsbCB0bwo+IAo+IHMvY2hhbmdlL3VwZGF0ZWQvPwoKU291bmRzIGdvb2QuCgo+ID4g
bGludXhfZW50cnlfeHNtKCkgd291bGQgYWxzbyBoYXZlIHRoaXMgbW9kaWZpZWQgJHhlbl92ZXJz
aW9uIGFuZCB3b3VsZAo+ID4gbG9vayBmb3IgdGhlIGZpbGUgInhlbnBvbGljeS0qKFhTTSBlbmFi
bGVkKSIgYW5kIGZhaWwuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogQW50aG9ueSBQRVJBUkQgPGFu
dGhvbnkucGVyYXJkQGNpdHJpeC5jb20+Cj4gCj4gT3RoZXJ3aXNlIHBhdGNoIExHVE0uLi4KClRo
YW5rcywKCi0tIApBbnRob255IFBFUkFSRAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
