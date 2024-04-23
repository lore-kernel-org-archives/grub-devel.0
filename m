Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 045C3C4345F
	for <grub-devel@archiver.kernel.org>; Tue, 23 Apr 2024 06:24:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rz9Z8-0003ri-RT; Tue, 23 Apr 2024 02:23:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rz9Z3-0003rO-Pt
 for grub-devel@gnu.org; Tue, 23 Apr 2024 02:23:38 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rz9Yz-0001me-W3
 for grub-devel@gnu.org; Tue, 23 Apr 2024 02:23:36 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2de232989aaso1726411fa.1
 for <grub-devel@gnu.org>; Mon, 22 Apr 2024 23:23:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713853411; x=1714458211; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=8VxW3tRzlVDs5GaCXVRb0/hdhjtO13BFKB77Mc3dWgo=;
 b=ExpUk8CCJ9Ue6MDJMycFfWdfvlNhKhir4Itae++fmg9MJarGEKBKUgecY0fF18rsh+
 zunFJ0A+qQVYVax3fddNUlHXxe1gE7rDYzHJxHjz+pKAuz+301NH2xxHagnqi2TESsjl
 FbRhWHKm6NGYgC462J8b7M6D5od1CIQyyuzyHMp+fDWIiCwJhJhNBHImNb6tsp4ZA5u3
 pwJfHT5vkvOHhB311/mRWRreKCcr2J4fCH2aaHcaZb71J5kGkKcSSzgMwnpNKWOcLMpg
 wf3ZRhabanm7r/qixQwt5zir9eXrmEQWgJrHu7DZtl1JHgBziLM2klBPGO5P4GU12WFd
 1sOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713853411; x=1714458211;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=8VxW3tRzlVDs5GaCXVRb0/hdhjtO13BFKB77Mc3dWgo=;
 b=haRgwRgwfGfJ/1pO5FLny8+SK571DbNnRe/KOsAyD1hvwk/rChKmAfgleO4ts5v0bq
 bpA52zmdGzuEa9y+a/fWN1J3bPdtWuqzkXYd3m71wcCCXtD1nKB08stPS2JX2SPdLgux
 h0146bNJ/YEIZhCEbXz2RbGncszGGvElhqERXeSfV8b0qID9wKEdHy23qBqo+q3WNNmp
 CdCrFE2DdfqZmgh/NG6DRTvZ5FeE/wY5Gynq59lrTLSQWDVbrUFvICvUeZ+xEHbJTEGa
 qPHRX40R5Jx59llHtW2JSH1Rw0LiOpSZIPVsKjrsVvSaXTqjPY8LpUUSqgqVViCMkHZM
 jOJw==
X-Gm-Message-State: AOJu0Yy9dnRKnpwADG+C463ya3q0TGvaFrxZgC5NzJHjHw26TaT5VOQ7
 FlNflam9sW0xzWsAyz4FSX7KeOwzNKNtA4bgSXti5DzUHDEc6yLXSVtjcLG7rbg=
X-Google-Smtp-Source: AGHT+IFQsdlo3fSb1yAgm2xFgGusstKcrkHX/RfGyxtqc7yNJvNiVk6IKNdIMhF5eWOJoZLWvdboWA==
X-Received: by 2002:a2e:87cb:0:b0:2da:d986:e387 with SMTP id
 v11-20020a2e87cb000000b002dad986e387mr7335704ljj.50.1713853410659; 
 Mon, 22 Apr 2024 23:23:30 -0700 (PDT)
Received: from GaryLaptop (111-240-145-108.dynamic-ip.hinet.net.
 [111.240.145.108]) by smtp.gmail.com with ESMTPSA id
 bq15-20020a056a02044f00b005f806498270sm5323204pgb.9.2024.04.22.23.23.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 22 Apr 2024 23:23:30 -0700 (PDT)
Date: Tue, 23 Apr 2024 14:23:24 +0800
To: James Bottomley <jejb@linux.ibm.com>
Subject: Re: [PATCH v12 11/20] key_protector: Add TPM2 Key Protector
Message-ID: <20240423062324.ahhwhhadtqgjtw3t@GaryLaptop>
References: <20240419083104.22350-1-glin@suse.com>
 <20240419083104.22350-12-glin@suse.com>
 <b777eb3ba983ad2b4b9c31675f4fc5bd1d1a7edc.camel@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b777eb3ba983ad2b4b9c31675f4fc5bd1d1a7edc.camel@linux.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::230;
 envelope-from=glin@suse.com; helo=mail-lj1-x230.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBcHIgMTksIDIwMjQgYXQgMDg6MjM6NDRBTSAtMDQwMCwgSmFtZXMgQm90dG9tbGV5
IHdyb3RlOgo+IE9uIEZyaSwgMjAyNC0wNC0xOSBhdCAxNjozMCArMDgwMCwgR2FyeSBMaW4gd3Jv
dGU6Cj4gPiDCoMKgIFRQTUtleSA6Oj0gU0VRVUVOQ0Ugewo+ID4gwqDCoMKgwqAgdHlwZcKgwqDC
oMKgwqDCoMKgIE9CSkVDVCBJREVOVElGSUVSCj4gPiDCoMKgwqDCoCBlbXB0eUF1dGjCoMKgIFsw
XSBFWFBMSUNJVCBCT09MRUFOIE9QVElPTkFMCj4gPiDCoMKgwqDCoCBwb2xpY3nCoMKgwqDCoMKg
IFsxXSBFWFBMSUNJVCBTRVFVRU5DRSBPRiBUUE1Qb2xpY3kgT1BUSU9OQUwKPiA+IMKgwqDCoMKg
IHNlY3JldMKgwqDCoMKgwqAgWzJdIEVYUExJQ0lUIE9DVEVUIFNUUklORyBPUFRJT05BTAo+ID4g
wqDCoMKgwqAgYXV0aFBvbGljecKgIFszXSBFWFBMSUNJVCBTRVFVRU5DRSBPRiBUUE1BdXRoUG9s
aWN5IE9QVElPTkFMCj4gCj4gTm93IHRoYXQgeW91J3ZlIGdvdCByc2FQYXJlbnQgWzVdIEVYUExJ
Q0lUIEJPT0xFQU4gT1BUSU9OQUwsIGNvdWxkIHlvdQo+IHVzZSBpdD8KPiAKU3VyZS4gSSB3aWxs
IGFkZCByc2FQYXJlbnQgaW4gdjEzLgoKPiBTaW5jZSBub25lIG9mIHRoaXMgZXZlciB3ZW50IHVw
c3RyZWFtIGRvIHRoZSBhcmd1bWVudHMgcmVhbGx5IG5lZWQgdGhlCj4gb2xkIGtleWZpbGUgZm9y
bWF0PyAgTm8tb25lIHNob3VsZCBoYXZlIGNyZWF0ZWQgb25lLCBzbyB1c2luZyB0aGUKPiB0cG0y
a2V5IGZvcm1hdCBnb2luZyBmb3J3YXJkcyBhbmQgZWxpbWluYXRpbmcgdGhlIGFkZGl0aW9uYWwg
cG9saWN5Cj4gYXJndW1lbnRzIHNob3VsZCBzaW1wbGlmeSB0aGUgdXNlciBmYWNpbmcgcGllY2Uu
ICBFdmVuIGlmIFNVU0UgaGFzCj4gcmVsZWFzZWQgc29tZXRoaW5nIHdpdGggdGhlIG9sZCBmb3Jt
YXQsIHNpbmNlIHRoZSBuZXcga2V5IGZpbGUgaGFzIGEKPiBtb3JlIGV4cHJlc3NpdmUgcG9saWN5
IGl0IHNob3VsZCBiZSBlYXN5IHRvIGNvbnZlcnQgdG8gaXQgdG8gdGhlCj4gdHBtMmtleSBmb3Jt
YXQuCj4gCkknZCBsaWtlIHRvIGtlZXAgdGhlIG9sZCBrZXkgZm9ybWF0IHNvIHRoYXQgd2UgY2Fu
IG1pZ3JhdGUgdGhlCmluc3RhbGxhdGlvbiBzY3JpcHQgZ3JhZHVhbGx5LgoKPiBUaGUgb3RoZXIg
dGhpbmcgaXMgdGhpczoKPiAKPiA+ICsgICAgICAubG9uZ2FyZyAgPSAiYXN5bW1ldHJpYyIsCj4g
PiArICAgICAgLnNob3J0YXJnID0gJ2EnLAo+ID4gKyAgICAgIC5mbGFncyAgICA9IDAsCj4gPiAr
ICAgICAgLmFyZyAgICAgID0gTlVMTCwKPiA+ICsgICAgICAudHlwZSAgICAgPSBBUkdfVFlQRV9T
VFJJTkcsCj4gPiArICAgICAgLmRvYyAgICAgID0KPiA+ICsJTl8oIkluIFNSSyBtb2RlLCB0aGUg
dHlwZSBvZiBTUks6IFJTQSAoUlNBMjA0OCksIFJTQTMwNzIsICIKPiA+ICsJICAgIlJTQTQwOTYs
IEVDQyAoRUNDX05JU1RfUDI1NiksIEVDQ19OSVNUX1AzODQsICIKPiA+ICsJICAgIkVDQ19OSVNU
X1A1MjEsIGFuZCBFQ0NfU00yX1AyNTYuIChkZWZhdWx0OiBFQ0MpIiksCj4gCj4gVGhlIFRDRyBo
YXMgb25seSBkZWZpbmVkIHR3byB0eXBlcyBvZiBTUksgdGVtcGxhdGVzIGZvcgo+IGludGVyb3Bl
cmFiaWxpdHk6IFAtMjU2IGFuZCBSU0EyMDQ4IChib3RoIHdpdGggMTI4IGJpdCBBRVMgc3ltbWV0
cmljCj4ga2V5cyk6Cj4gCj4gaHR0cHM6Ly90cnVzdGVkY29tcHV0aW5nZ3JvdXAub3JnL3Jlc291
cmNlL2h0dHAtdHJ1c3RlZGNvbXB1dGluZ2dyb3VwLW9yZy13cC1jb250ZW50LXVwbG9hZHMtdGNn
LWVrLWNyZWRlbnRpYWwtcHJvZmlsZS12LTItNS1yMl9wdWJsaXNoZWQtcGRmLwo+IAo+IFRoZSBv
dGhlcnMgYXJlIGFsbCBub24tc3RhbmRhcmQgYW5kIHNob3VsZG4ndCBiZSBpbmNsdWRlZCAodGhl
eSdsbCBqdXN0Cj4gY2F1c2UgaW50ZXJvcGVyYWJpbGl0eSBpc3N1ZXMgZm9yIHBlb3BsZSB3aG8g
aW5zaXN0IG9uIHRyeWluZyBvdXQgZXZlcnkKPiBvcHRpb24gYW5kIHRoZW4gY29tcGxhaW4gYWJv
dXQgdGhlIHByb2JsZW1zIHRoaXMgY2F1c2VzKS4KPiAKT2ssIEkgd2lsbCByZW1vdmUgdGhlIG5v
bi1zdGFuZGFyZCBTUksgaW4gdjEzLgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
