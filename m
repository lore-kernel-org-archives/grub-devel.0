Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4F73C27C4F
	for <grub-devel@archiver.kernel.org>; Thu, 13 Jun 2024 08:09:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHfW8-0004S4-IQ; Thu, 13 Jun 2024 04:09:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sHfW6-0004Ok-G9
 for grub-devel@gnu.org; Thu, 13 Jun 2024 04:09:06 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sHfW3-0000Au-Qu
 for grub-devel@gnu.org; Thu, 13 Jun 2024 04:09:06 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2eaae2a6dc1so12050741fa.0
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 01:09:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718266141; x=1718870941; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=ZGHpf2nmCXnniYaKYidq0RcJRGLe0dO03RbCbRziDwM=;
 b=gbFhtFHQuVaUEtcCzQo3DeZcyZqB/BwYvRiNxyYBgItQVStEYo+DqLZ/ijuZijlKPu
 4M/ufBeC5t9mc9y14dwCeSKjSSjzlvfM/N+ug2csRogj2NxjoMwbfqzGynBEiaHsYHtC
 lJrHYWN4f5jHDQ525pACGVdrI+i3H/PAQcbcyMTEmnjD2AzvPzRGT0n3YOX1+i1G4rT7
 UCQnH8AYTDaN4jV7zN+TSPRUh5pkUlS7WRu90yO37mq4puWYtjAlhe925+BsXLnDfNza
 e8P0v+eXehxTI4/pmqGtiPjdgfJdWyhucQjjUnwhysqqQ5b2hdL0LRuHt9VKD5y4nxg+
 ReiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718266141; x=1718870941;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZGHpf2nmCXnniYaKYidq0RcJRGLe0dO03RbCbRziDwM=;
 b=GLOfxvMGSbqz29fAKtpBoFxWbpcoTAXAE7N6SjBUYAsGQXkJtMdJrd4qNoH7RfT6H0
 zz7E20PlYKUWC28RRmFUEQCdCCzU09rOn9Ehx/8SOgZs34eh9hcwXZoaQQD+wb1knSQ4
 3JkHatSGSRwQrFgS0OXupbW6M9RRJsdrJLKN8DEziUQXVkgXD4cJ7RrC6fa8LNwgsvbp
 xEtZc+YrQwjYvAvDYHV3ehmrfj8JWF56J2L1adV8jGiA8gg4NKxci9gmKbm+dy3VPDnH
 AgaNsErmUqQs5kkZcabcy7auIB/ygtUEQZVVSEQdkcA+Wfjm+X9WSrDqed/Wyeqve+fP
 BVSA==
X-Gm-Message-State: AOJu0Yz6NaVqvmsqIIBNN/fmnP6xskh2cVheoFQVLGDlodw+3J03Bf1R
 PgrFFNhEdddMC7Y6Yt0cICpqDTEYMc95051w+mKSsVpNPjumixHXCC0XRYHr8bg=
X-Google-Smtp-Source: AGHT+IFxQr6KOXwAVUkGx/CZxe56Q3m7Tnl3en79KJJPgx4JPOAZX1T5x+vcSGVXWjAMwsbCnxZrFw==
X-Received: by 2002:a2e:8e8d:0:b0:2eb:eb96:c07d with SMTP id
 38308e7fff4ca-2ebfc9b45a5mr31384811fa.14.1718266140554; 
 Thu, 13 Jun 2024 01:09:00 -0700 (PDT)
Received: from GaryLaptop (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-6fedcf36b9esm617214a12.19.2024.06.13.01.08.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jun 2024 01:09:00 -0700 (PDT)
Date: Thu, 13 Jun 2024 16:08:54 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v16 03/20] libtasn1: disable code not needed in grub
Message-ID: <20240613080854.gbimvep3baeuuyug@GaryLaptop>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-4-glin@suse.com>
 <ZmCByGqqnTX5rocX@tomti.i.net-space.pl>
 <20240607030731.6uhmo37emosamrro@GaryLaptop>
 <ZmMV3iX3UsG9AD3o@tomti.i.net-space.pl>
 <20240611071056.sicgcjp55b4znvot@GaryLaptop>
 <20240612161012.6yauszhvbctz3zal@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612161012.6yauszhvbctz3zal@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22c;
 envelope-from=glin@suse.com; helo=mail-lj1-x22c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDY6MTA6MTJQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgSnVuIDExLCAyMDI0IGF0IDAzOjEwOjU2UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gT24gRnJpLCBKdW4gMDcsIDIwMjQgYXQgMDQ6MTQ6
NTRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gPiBPbiBGcmksIEp1biAwNywgMjAy
NCBhdCAxMTowNzozMUFNICswODAwLCBHYXJ5IExpbiB3cm90ZToKPiA+ID4gPiBPbiBXZWQsIEp1
biAwNSwgMjAyNCBhdCAwNToxODozMlBNICswMjAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gPiA+
ID4gPiBPbiBXZWQsIE1heSAxNSwgMjAyNCBhdCAwMTowNjo1NVBNICswODAwLCBHYXJ5IExpbiB3
cm90ZToKPiA+ID4gPiA+ID4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4g
PiA+ID4gPiA+Cj4gPiA+ID4gPiA+IFdlIGRvbid0IGV4cGVjdCB0byBiZSBhYmxlIHRvIHdyaXRl
IEFTTi4xLCBvbmx5IHJlYWQgaXQsCj4gPiA+ID4gPiA+IHNvIHdlIGNhbiBkaXNhYmxlIHNvbWUg
Y29kZS4KPiA+ID4gPiA+ID4KPiA+ID4gPiA+ID4gRG8gdGhhdCB3aXRoICNpZiAwLyNlbmRpZiwg
cmF0aGVyIHRoYW4gZGVsZXRpb24uIFRoaXMgbWVhbnMKPiA+ID4gPiA+ID4gdGhhdCB0aGUgZGlm
ZmVyZW5jZSBiZXR3ZWVuIHVwc3RyZWFtIGFuZCBncnViIGlzIHNtYWxsZXIsCj4gPiA+ID4gPiA+
IHdoaWNoIHNob3VsZCBtYWtlIHVwZGF0aW5nIGxpYnRhc24xIGVhc2llciBpbiB0aGUgZnV0dXJl
Lgo+ID4gPiA+ID4gPgo+ID4gPiA+ID4gPiBXaXRoIHRoZXNlIGV4Y2x1c2lvbnMgd2UgYWxzbyBh
dm9pZCB0aGUgbmVlZCBmb3IgbWlubWF4LmgsCj4gPiA+ID4gPiA+IHdoaWNoIGlzIGNvbnZlbmll
bnQgYmVjYXVzZSBpdCBtZWFucyB3ZSBkb24ndCBoYXZlIHRvCj4gPiA+ID4gPiA+IGltcG9ydCBp
dCBmcm9tIGdudWxpYi4KPiA+ID4gPiA+Cj4gPiA+ID4gPiBUaGlzIGFuZCB0d28gZm9sbG93aW5n
IHBhdGNoZXMgc2hvdWxkIGJlIHB1dCBpbiBzZXBhcmF0ZSBmaWxlcyBpbiB0aGUKPiA+ID4gPiA+
IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcyBkaXJlY3RvcnkuIFRoZSBnbnVsaWIgaXMg
Z29vZCBleGFtcGxlCj4gPiA+ID4gPiBob3cgaXQgc2hvdWxkIGJlIGRvbmUuCj4gPiA+ID4gPgo+
ID4gPiA+IFRob3NlIHBhdGNoZXMgYXJlIGFkZGVkIHRvIGxpYnRhc24xLXBhdGNoZXMgaW4gYW5v
dGhlciBwYXRjaCB3aXRoIHRoZQo+ID4gPiA+IHRpdGxlICJsaWJ0YXNuMTogQWRkIHRoZSBkb2N1
bWVudGF0aW9uIiB3aGljaCBtZW50aW9ucyBob3cgbGlidGFzbjEgaXMKPiA+ID4gPiB1cGRhdGVk
Lgo+ID4gPgo+ID4gPiBPSywgdGhlbiB1c2UgdGhlbSBhcyBnbnVsaWIgZG9lcy4gT2YgY291cnNl
IGFkZCB0aGUgcGF0Y2hlcyBvbmUgYnkgb25lCj4gPiA+IHRvIHRoZSBHUlVCIHNvdXJjZSBjb2Rl
Lgo+ID4gPgo+ID4gRG9lcyBpdCBtZWFuIHRoYXQgSSBzaG91bGQgdXNlIGJvb3RzdHJhcCB0byBj
aGVjayBvdXQgbGlidGFzbjEgYW5kIHRoZW4KPiA+IGFwcGx5IHRoZSBwYXRjaGVzPwo+IAo+IE5v
LCBmb3IgdGltZSBiZWluZyBpdCBpcyBlbm91Z2ggdG8gaGF2ZSBzdGF0aWMgbGlidGFzbjEgd2l0
aCB0aGUgcGF0Y2hlcwo+IGFwcGxpZWQgb24gdG9wIG9mIHRoYXQgbGliIGR1cmluZyBib290c3Ry
YXAgcnVuLgo+IApHb3QgaXQuIEknbGwgdXBkYXRlIGJvb3RzdHJhcCBvciBhdXRvZ2VuLnNoIHRv
IGFwcGx5IHRoZSBwYXRjaGVzLgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
