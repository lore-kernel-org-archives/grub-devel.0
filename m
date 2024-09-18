Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 666A8CCD181
	for <grub-devel@archiver.kernel.org>; Wed, 18 Sep 2024 07:29:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqp7Q-0007Zf-MV; Wed, 18 Sep 2024 03:28:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sqp7O-0007ZM-2f
 for grub-devel@gnu.org; Wed, 18 Sep 2024 03:28:54 -0400
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sqp7M-0000b5-7U
 for grub-devel@gnu.org; Wed, 18 Sep 2024 03:28:53 -0400
Received: by mail-wr1-x444.google.com with SMTP id
 ffacd0b85a97d-374d29ad870so3396521f8f.3
 for <grub-devel@gnu.org>; Wed, 18 Sep 2024 00:28:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1726644530; x=1727249330; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=R3TkPRUipsk0cYy8q2ELimzfnwJKpAlx2r1UOGE87uY=;
 b=LaZ5gc6rHFfpZO3I5Y1mCKHZkf3Mf6AY7gxBD/Y7f+DnL+WKvGi8P74QPzNDXWNI09
 s6qnXHTd+bareck/FRl8RtMHjR86wF+PeA2S1m6V+yaJhQf+HkPc9AgZ1mo/Ct/3LiH0
 OLdFUbMgGqYIoluHNO1CnQftI6TrnLy1U80ufqZ6jlHrNVXZdffatPklO7+Z61PuicHU
 mV9im02EQeeCUqPzX/qLWBzh+LwQv0GiGB162z76zodIuO026QcHHtuqS5KNbJuyl60l
 WLP1KdPvXm+6361+gyKsDSw8d92Hbv0voQwxRZWjgKvcQrgfBq5bTq8bks57D8TFHfMw
 hISg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726644530; x=1727249330;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=R3TkPRUipsk0cYy8q2ELimzfnwJKpAlx2r1UOGE87uY=;
 b=KKVl4SKfWBDpt88jsvF7SPVkDDM2Y+ZMvdnsJ2Nuf91Nu2bgZTBL16J0W41TD3zG6u
 6YbhPmcsxbDX97xl3ABR3mV1H4r9HvBlGMWj2igA6hX5NCcNbWjnDLVTS8Bko5nhe89l
 hSZyHYraMNyrLL4dKaR1z9IZ4i/d5WDyOSCZtrZbL5mSxKpmka9VVdI3286PFTkP+CnF
 kMtLx5QAVsnicr3NRHaxaQZ8AseYTw2C2tJFiZVHgRhUNc+20eHdnMssvC9ea3ja4DXQ
 /DrxZ68B5bpX6csTs6/8xe9FruvND+Df9SV0FDZNnJU9LFuNHMHE2dMoLLBCWzVdHyGy
 OXbg==
X-Gm-Message-State: AOJu0YwKFVbl9ZWHc/fzU8hVvRvlsxavzrTNHW/jis2Gd+t3Ga358jBH
 mV95z/Z3frT2fiVStQc7N6SiBZbRUd00kHRA3EtOtdNYNSziabyfW4AuzqI3MZ7DmzuBj6MmPbn
 DlCS2JA==
X-Google-Smtp-Source: AGHT+IERfFHQqiuk2/9tQoOH+uMpJMYAkMd8ilOXFY1oF07M3EDbov2RbT2qL4TU2VT/4yBpuHlE9g==
X-Received: by 2002:a05:6000:2ae:b0:371:8cd6:b2c1 with SMTP id
 ffacd0b85a97d-378d6259d9bmr12282423f8f.48.1726644529444; 
 Wed, 18 Sep 2024 00:28:49 -0700 (PDT)
Received: from GaryLaptop (111-240-130-156.dynamic-ip.hinet.net.
 [111.240.130.156]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71944ab49c5sm6121595b3a.46.2024.09.18.00.28.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 18 Sep 2024 00:28:48 -0700 (PDT)
Date: Wed, 18 Sep 2024 15:28:44 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v19 21/33] tss2: Add TPM2 Software Stack (TSS2) support
Message-ID: <20240918072844.7m6rvfwz775eni4g@GaryLaptop>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-22-glin@suse.com>
 <b01a9dbc-c1ea-4a48-b263-528926e91922@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b01a9dbc-c1ea-4a48-b263-528926e91922@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::444;
 envelope-from=glin@suse.com; helo=mail-wr1-x444.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBTZXAgMTcsIDIwMjQgYXQgMTE6MTQ6MzNQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA5LzYvMjQgNToxMSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gPiBBIFRy
dXN0ZWQgUGxhdGZvcm0gTW9kdWxlIChUUE0pIFNvZnR3YXJlIFN0YWNrIChUU1MpIHByb3ZpZGVz
IGxvZ2ljIHRvCj4gPiBjb21wb3NlIGFuZCBzdWJtaXQgVFBNIGNvbW1hbmRzIGFuZCBwYXJzZSBy
ZXBvbnNlcy4KPiA+IAo+IAo+ID4gK3N0YXRpYyBUUE1fUkNfdAo+ID4gK3RwbTJfc3VibWl0X2Nv
bW1hbmRfcmVhbCAoY29uc3QgVFBNSV9TVF9DT01NQU5EX1RBR190IHRhZywKPiA+ICsJCQkgIGNv
bnN0IFRQTV9DQ190IGNvbW1hbmRDb2RlLAo+ID4gKwkJCSAgVFBNX1JDX3QgKnJlc3BvbnNlQ29k
ZSwKPiA+ICsJCQkgIGNvbnN0IHN0cnVjdCBncnViX3RwbTJfYnVmZmVyICppbiwKPiA+ICsJCQkg
IHN0cnVjdCBncnViX3RwbTJfYnVmZmVyICpvdXQpCj4gPiArewo+ID4gKyAgZ3J1Yl9lcnJfdCBl
cnI7Cj4gPiArICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZlciBidWY7Cj4gPiArICBUUE1JX1NUX0NP
TU1BTkRfVEFHX3QgdGFnX291dDsKPiA+ICsgIGdydWJfdWludDMyX3QgY29tbWFuZF9zaXplOwo+
ID4gKyAgZ3J1Yl9zaXplX3QgbWF4X291dHB1dF9zaXplOwo+ID4gKwo+ID4gKyAgLyogTWFyc2hh
bCAqLwo+ID4gKyAgZ3J1Yl90cG0yX2J1ZmZlcl9pbml0ICgmYnVmKTsKPiA+ICsgIGdydWJfdHBt
Ml9idWZmZXJfcGFja191MTYgKCZidWYsIHRhZyk7Cj4gPiArICBncnViX3RwbTJfYnVmZmVyX3Bh
Y2tfdTMyICgmYnVmLCAwKTsKPiA+ICsgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIgKCZidWYs
IGNvbW1hbmRDb2RlKTsKPiA+ICsgIGdydWJfdHBtMl9idWZmZXJfcGFjayAoJmJ1ZiwgaW4tPmRh
dGEsIGluLT5zaXplKTsKPiA+ICsKPiA+ICsgIGlmIChidWYuZXJyb3IgIT0gMCkKPiA+ICsgICAg
cmV0dXJuIFRQTV9SQ19GQUlMVVJFOwo+ID4gKwo+ID4gKyAgY29tbWFuZF9zaXplID0gZ3J1Yl9z
d2FwX2J5dGVzMzIgKGJ1Zi5zaXplKTsKPiA+ICsgIGdydWJfbWVtY3B5ICgmYnVmLmRhdGFbc2l6
ZW9mIChncnViX3VpbnQxNl90KV0sICZjb21tYW5kX3NpemUsCj4gPiArCSAgICAgICBzaXplb2Yg
KGNvbW1hbmRfc2l6ZSkpOwo+IAo+IFRoaXMgaXMgb2RkLiBTbyBVRUZJIHJlcXVpcmVzIHRoYXQg
dGhlIGNvbW1hbmQgc2l6ZSBpcyBpbiBsaXR0bGUgZW5kaWFuCj4gd2hpbGUgdGhlIFRQTSBjb21t
YW5kcyBhcmUgdHlwaWNhbGx5IGFsbCBpbiBiaWcgZW5kaWFuIGZvcm1hdD8gSWYgc28sIGNvdWxk
Cj4geW91IHB1c2ggdGhpcyBpbnRvIHRoZSBncnViX3RjZzJfc3VibWl0X2NvbW1hbmQ/IE90aGVy
IGZpcm13YXJlIGRvZXNuJ3QgbmVlZAo+IHRoaXMgb2RkIGVuZGlhbmVzcyBzd2l0Y2ggYW5kIGNv
dWxkIGp1c3QgbGVhdmUgdGhlIHNpemUgYXMtaXMgYW5kIGp1c3QgcGFzcwo+IHRoZSBUUE0gY29t
bWFuZCB0byB0aGUgZGV2aWNlIHdpdGhvdXQgc3dpdGNoaW5nIGVuZGlhbmVzcyBhZ2Fpbi4KIApF
RklfVENHMl9QUk9UT0NPTC5TdWJtaXRDb21tYW5kKCkgZXhwZWN0cyB0aGUgbGl0dGxlLWVuZGlh
bgpJbnB1dFBhcmFtZXRlckJsb2NrU2l6ZSwgYW5kIElucHV0UGFyYW1ldGVyQmxvY2sgaW4gYmln
LWVuZGlhbiBmb3IgdGhlClRQTSBjb21tYW5kIHN0cmVhbS4KCkFjdHVhbGx5LCB0aGUgY29kZSBp
cyBhbHNvIG5lZWRlZCB3aGVuIHJ1bm5pbmcgZ3J1Yi1lbXUgb24gYQpsaXR0bGUtZW5kaWFuIHN5
c3RlbS4gTWF5YmUgd2UgY2FuIGFkZCBhbiBhZGRpdGlvbmFsIGNoZWNrIGZvciB0aGUKZW5kaWFu
bmVzcyBoZXJlIGFuZCBvbmx5IHJ1biB0aGUgY29kZSBmb3IgdGhlIGxpdHRsZS1lbmRpYW4gc3lz
dGVtcy4KCj4gSSBhbSB3b3JraW5nIG9uIGNoYW5nZXMgZm9yIHBwYzY0IHRvIGFsc28gc3VwcG9y
dCB0aGlzLiBTbywgaW5kZWVkLCB0aGVyZQo+IGFyZSBzb21lIHBhcnRzIHRoYXQgYXJlIEVGSS1z
cGVjaWZpYyBhdCB0aGUgbW9tZW50LgoKVGhhbmtzIGZvciB3b3JraW5nIG9uIHBwYzY0ISBUaGF0
J3Mgc29tZXRoaW5nIEknbSBub3QgZmFtaWxpYXIgd2l0aCwKYW5kLCB5ZXMsIHRoZXJlIGFyZSBs
aWtlbHkgc2V2ZXJhbCBFRkktc3BlY2lmaWMgcGFydHMgZHVlIHRvIG15CmJsaW5kIHNwb3RzLgoK
R2FyeSBMaW4KCj4gCj4gICBTdGVmYW4KPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZl
bEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
