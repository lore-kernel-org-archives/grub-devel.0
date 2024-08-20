Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95793C3DA4A
	for <grub-devel@archiver.kernel.org>; Tue, 20 Aug 2024 07:13:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sgJ2W-0000hB-RT; Tue, 20 Aug 2024 03:12:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sgJ2U-0000gr-U1
 for grub-devel@gnu.org; Tue, 20 Aug 2024 03:12:22 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sgJ2S-0000r6-VA
 for grub-devel@gnu.org; Tue, 20 Aug 2024 03:12:22 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-428e0d18666so40414465e9.3
 for <grub-devel@gnu.org>; Tue, 20 Aug 2024 00:12:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1724137938; x=1724742738; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Ji9WNr2b0R+Tc28EemPGziHxhjaTamlHxatqRLww7oY=;
 b=HOyKlw3Ky0JEot7uFpBNfsEjOcy0FVKq0SkyrjJvyX4yC/3F1DuVyWRLhgFcSjMdM+
 55VqcJ/gNdGK+DNZdJt2wUE4piIEfVfSmEHeaOF4RRU9TMCoKdYzU7TDbMpnZ2xVvMsu
 fuLc2Mkig8E2ltCuKXoR0CErdY0pB7j57lX6I6cNtvDvjr/fM69/l7JGGC4N+I00YDzE
 YfLRm6e8WK6L2wvtKFQ1Z5qicsdaytmz18aQJ29PEHpE1HIaoqt80FOmmzQIeMhOYg/S
 d81K7+sQGZaUpA+9otipGQekTB/Cx2Bx8cBMVqiZKV4eSEeF99tjqEyHP5394rugtHct
 DXyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1724137938; x=1724742738;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ji9WNr2b0R+Tc28EemPGziHxhjaTamlHxatqRLww7oY=;
 b=wCvH8zHwskSRbNx9t7aRpT2ThVaHhgiaPAGujQ+6h+xfA7JazHRHMo57jZeUZaaaK1
 IuNqLd1wwT5ajHNcJH0ALjplM3uYtdGpSExwQHp+F/52NIHimLd8wace8MZYnGglDNhL
 Y+FKnfE4gnfpmIyHQ3QkgQLYRkxXnTxOzKVaLyP1UekmXfG8j7LYwo2fqtYlOwiCEhMn
 +RapeXaGsji5HMKEhLaR633Zw7NhaEHvldIZMWB4rN5LwK8gblWi0Y+05mwH188WxE+W
 jJMIX38W3KaEZXutLr+N8v4akKnP0m8ajMfHeO2kBprITTS2c4Jmie4VGCJfp8cgzzBD
 cc2w==
X-Gm-Message-State: AOJu0Yzzyaj4aIMk1CPKqKhdZQzG9bG4dH7LGv+4xCchijlE2CC2bkbs
 NYY0px+6KFEjyREQbXWwrzTBYEjzm4ROok3xjbftC9A1k6M6r07Eci6JDQoqRzg=
X-Google-Smtp-Source: AGHT+IEgB66x/e5qvs2/5eBa8yGhJ7jVmfmtM5HdCTv4VdWzW28Imr9l45sl8KUdZfhL7QstrZvo8g==
X-Received: by 2002:a5d:69cc:0:b0:368:41e0:16c0 with SMTP id
 ffacd0b85a97d-3719464d461mr9164583f8f.22.1724137937059; 
 Tue, 20 Aug 2024 00:12:17 -0700 (PDT)
Received: from GaryLaptop (111-240-152-199.dynamic-ip.hinet.net.
 [111.240.152.199]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-201f031968esm72291675ad.80.2024.08.20.00.12.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 Aug 2024 00:12:16 -0700 (PDT)
Date: Tue, 20 Aug 2024 15:12:11 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 04/25] libtasn1: use bound-checked _asn1_str_cat()
Message-ID: <20240820071211.lofdj4tw53f3i4yn@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-5-glin@suse.com>
 <20240814154008.biwulzoz6swvz4dz@tomti.i.net-space.pl>
 <20240815061817.7t47ksaynayuxldv@GaryLaptop>
 <20240816104134.xnhh564jcc6uo3kq@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240816104134.xnhh564jcc6uo3kq@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=glin@suse.com; helo=mail-wm1-x334.google.com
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

T24gRnJpLCBBdWcgMTYsIDIwMjQgYXQgMTI6NDE6MzRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgQXVnIDE1LCAyMDI0IGF0IDAyOjE4OjE3UE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gT24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NDA6MDhQTSArMDIwMCwgRGFu
aWVsIEtpcGVyIHdyb3RlOgo+ID4gPiBPbiBGcmksIEp1biAyOCwgMjAyNCBhdCAwNDoxODo0N1BN
ICswODAwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+ID4gPiBSZW1vdmUgX2Fz
bjFfc3RyY2F0KCkgYW5kIHJlcGxhY2Ugc3RyY2F0KCkgd2l0aCB0aGUgYm91bmQtY2hlY2tlZAo+
ID4gPiA+IF9hc24xX3N0cl9jYXQoKSBleGNlcHQgdGhlIG9uZSBpbnNpZGUgX2FzbjFfc3RyX2Nh
dCgpLiBUaGF0IHN0cmNhdAo+ID4gPgo+ID4gPiBzL3N0cmNhdC9zdHJjYXQoKS8KPiA+ID4KPiA+
ID4gPiBpcyByZXBsYWNlZCB3aXRoIHN0cmNweS4KPiA+ID4KPiA+ID4gcy9zdHJjcHkvc3RyY3B5
KCkvCj4gPiA+Cj4gPiBXaWxsIGZpeCB0aGVtIGluIHRoZSBuZXh0IHZlcnNpb24uCj4gPgo+ID4g
PiBUaGlzIGNvbW1pdCBtZXNzYWdlIGFuZCBvbmUgYmVsb3cgbWlzcyBleHBsYW5hdGlvbiB3aHkg
dGhlc2UgY2hhbmdlcyBhcmUKPiA+ID4gbmVlZGVkLgo+ID4gT2ssIEknbGwgYWRkIG1vcmUgZGV0
YWlscyBhYm91dCB0aGUgY2hhbmdlLgo+ID4KPiA+ID4gQW5kIEkgdGhpbmsgdGhpcyBwYXRjaCBz
aG91bGQgYmUgc3BsaXQgaW50byB0d28uLi4KPiA+IFRoZSBjaGFuZ2VzIGFyZSBhbGwgYWJvdXQg
dGhlIHNhbWUgdGhpbmc6IHJlcGxhY2luZyBzdHJjYXQoKSB3aXRoIGEKPiA+IGJvdW5kLWNoZWNr
ZWQgZnVuY3Rpb24uIFdoYXQga2luZCBvZiBzcGxpdHRpbmcgd291ZCB5b3Ugc3VnZ2VzdD8KPiAK
PiBUaGUgc3RyY2F0KCkgYW5kIHN0cmNweSgpIGFyZSB0d28gZGlzdGluY3QgY2hhbmdlcy4gU28s
IGJvdGggYmVncyBmb3IKPiBzZXBhcmF0ZSBwYXRjaGVzLgo+IApHb3QgaXQuIEknbGwgc3BsaXQg
dGhpcyBwYXRjaCBpbiB0aGUgbmV4dCB2ZXJzaW9uLgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
