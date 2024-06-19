Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4209C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 19 Jun 2024 06:43:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJp2O-0001hh-Bf; Wed, 19 Jun 2024 02:43:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJp2M-0001h6-RL
 for grub-devel@gnu.org; Wed, 19 Jun 2024 02:43:18 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJp2L-0002Hv-0t
 for grub-devel@gnu.org; Wed, 19 Jun 2024 02:43:18 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2ec408c6d94so2294731fa.3
 for <grub-devel@gnu.org>; Tue, 18 Jun 2024 23:43:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718779394; x=1719384194; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Oe85aVmSzlnCEbwalHR5n/PWoZYxvPo7dWxeEfcFlng=;
 b=aoLjhIesgnYN7ajdBP44ii8vRauSsLb7nA/thidQ6coxtnOLHGs1XL2PvI4/rUwEr+
 /VrATk1IT5/7UgH/eJIUeCwtiFwEvY0vCjtJqIOj/2EVJLnT06s+ftiw61/zYWWmJFRq
 sJvaD6XgA3IDSfkOfEOGJL9dQxoUB5HVHK3fAp1ZUiChrXAVeL1yWMPO4DDsOMHJ3mGL
 vWEqthWuU9Q4GJF7++niBQpnDaM8CHw+gTUbJGge8wrhb+KJG8W5ThnEL27Pl5bQ3SBf
 r8SntN+4TmMBhuLLdGcr7mZbo5Gha/3MSriRkvZtJAF1lHVpkAjSYs4mN6s2vjxDNSsN
 9gCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718779394; x=1719384194;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Oe85aVmSzlnCEbwalHR5n/PWoZYxvPo7dWxeEfcFlng=;
 b=SwCCT0nUNOuHdT2QriHE5YuLwpblj2hwXc7PBMmpIAysyYEIvpvkJY9TVw+ns8Nsao
 YQaz1Hj5ji5u+9xV8T1E7kJPRuo5vNla5XKh08gd8t1Kfy10QaYg6AE9bu37EA2n50Rz
 QQ2jd0U/x6aWQ7h4L69b31nMCNBhGxH/KmKX/NRCnDBHhcf3meTqNqPNyY1iunCKoa8H
 T8/G2yx/k7euXH8m/DVRVB0IO6rBE3QZhAvFURkefDuuKcbXEHAnjdHN8OZRnvOpdk+f
 XhAvbrj7fsWvw1J2WkY5QIJha4U83KhYkKZI/wwReedR1NQTTd39w43S9vd0Lu+imphc
 0yeQ==
X-Gm-Message-State: AOJu0YzonwR2eMiXVm24723dKyzmbI8Q0ViiVEUCh2V1KGenVsWb718I
 f1rezuQ5QQ0eSof9TpyxzUjKk/PAJ/lXgieaUhVrvsrCoEo9jxwgoc0AXa5iGEdzWRwbSAvFB8a
 E
X-Google-Smtp-Source: AGHT+IHV+TsfWyjfiXg2xGGOy2rZYXMuEybLuvupUePo0kp4dBSxPdXjAxF3yJncRE4nAvmCvfgVfg==
X-Received: by 2002:a2e:8757:0:b0:2ec:4098:a115 with SMTP id
 38308e7fff4ca-2ec4098a60emr3350001fa.22.1718779394293; 
 Tue, 18 Jun 2024 23:43:14 -0700 (PDT)
Received: from GaryLaptop (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705f04c0db9sm6136619b3a.54.2024.06.18.23.43.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Jun 2024 23:43:13 -0700 (PDT)
Date: Wed, 19 Jun 2024 14:43:08 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v17 10/20] tpm2: Add TPM Software Stack (TSS)
Message-ID: <20240619064308.uyb6svgr2ach57xb@GaryLaptop>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-11-glin@suse.com>
 <ZnGqmSIJaresl2Hg@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZnGqmSIJaresl2Hg@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22a;
 envelope-from=glin@suse.com; helo=mail-lj1-x22a.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdW4gMTgsIDIwMjQgYXQgMDU6NDE6MTNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDE0LCAyMDI0IGF0IDAyOjQ1OjQzUE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gRnJvbTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29mdC5j
b20+Cj4gPgo+ID4gQSBUcnVzdGVkIFBsYXRmb3JtIE1vZHVsZSAoVFBNKSBTb2Z0d2FyZSBTdGFj
ayAoVFNTKSBwcm92aWRlcyBsb2dpYyB0bwo+ID4gY29tcG9zZSBhbmQgc3VibWl0IFRQTSBjb21t
YW5kcyBhbmQgcGFyc2UgcmVwb25zZXMuCj4gPgo+ID4gQSBsaW1pdGVkIG51bWJlciBvZiBUUE0g
Y29tbWFuZHMgbWF5IGJlIGFjY2Vzc2VkIHZpYSB0aGUgRUZJIFRDRzIKPiA+IHByb3RvY29sLiBU
aGlzIHByb3RvY29sIGV4cG9zZXMgZnVuY3Rpb25hbGl0eSB0aGF0IGlzIHByaW1hcmlseSBnZWFy
ZWQKPiA+IHRvd2FyZCBUUE0gdXNhZ2Ugd2l0aGluIHRoZSBjb250ZXh0IG9mIFNlY3VyZSBCb290
LiBGb3IgYWxsIG90aGVyIFRQTQo+ID4gY29tbWFuZHMsIGhvd2V2ZXIsIHN1Y2ggYXMgc2VhbGlu
ZyBhbmQgdW5zZWFsaW5nLCB0aGlzIHByb3RvY29sIGRvZXMgbm90Cj4gPiBwcm92aWRlIGFueSBo
ZWxwLCB3aXRoIHRoZSBleGNlcHRpb24gb2YgcGFzc3Rocm91Z2ggY29tbWFuZCBzdWJtaXNzaW9u
Lgo+ID4KPiA+IFRoZSBTdWJtaXRDb21tYW5kIG1ldGhvZCBhbGxvd3MgYSBjYWxsZXIgdG8gc2Vu
ZCByYXcgY29tbWFuZHMgdG8gdGhlCj4gPiBzeXN0ZW0ncyBUUE0gYW5kIHRvIHJlY2VpdmUgdGhl
IGNvcnJlc3BvbmRpbmcgcmVzcG9uc2UuIFRoZXNlCj4gPiBjb21tYW5kL3Jlc3BvbnNlIHBhaXJz
IGFyZSBmb3JtYXR0ZWQgdXNpbmcgdGhlIFRQTSB3aXJlIHByb3RvY29sLiBUbwo+ID4gY29uc3Ry
dWN0IGNvbW1hbmRzIGluIHRoaXMgd2F5LCBhbmQgdG8gcGFyc2UgdGhlIFRQTSdzIHJlc3BvbnNl
LCBpdCBpcwo+ID4gbmVjZXNzYXJ5IHRvLCBmaXJzdCwgcG9zc2VzcyBrbm93bGVkZ2Ugb2YgdGhl
IHZhcmlvdXMgVFBNIHN0cnVjdHVyZXMsIGFuZCwKPiA+IHNlY29uZCwgb2YgdGhlIFRQTSB3aXJl
IHByb3RvY29sIGl0c2VsZi4KPiA+Cj4gPiBBcyBzdWNoLCB0aGlzIHBhdGNoIGluY2x1ZGVzIGEg
c2V0IG9mIGhlYWRlciBmaWxlcyB0aGF0IGRlZmluZSB0aGUKPiA+IG5lY2Vzc2FyeSBUUE0gc3Ry
dWN0dXJlcyBhbmQgVFNTIGZ1bmN0aW9ucywgaW1wbGVtZW50YXRpb25zIG9mIHZhcmlvdXMKPiA+
IFRQTTJfKiBmdW5jdGlvbnMgKGludmVudG9yaWVkIGJlbG93KSwgYW5kIGxvZ2ljIHRvIHdyaXRl
IGFuZCByZWFkIGNvbW1hbmQKPiA+IGFuZCByZXNwb25zZSBidWZmZXJzLCByZXNwZWN0aXZlbHks
IHVzaW5nIHRoZSBUUE0gd2lyZSBwcm90b2NvbC4KPiA+Cj4gPiBGdW5jdGlvbnM6IFRQTTJfQ3Jl
YXRlLCBUUE0yX0NyZWF0ZVByaW1hcnksIFRQTTJfRXZpY3RDb250cm9sLAo+ID4gVFBNMl9GbHVz
aENvbnRleHQsIFRQTTJfTG9hZCwgVFBNMl9QQ1JfUmVhZCwgVFBNMl9Qb2xpY3lHZXREaWdlc3Qs
Cj4gPiBUUE0yX1BvbGljeVBDUiwgVFBNMl9SZWFkUHVibGljLCBUUE0yX1N0YXJ0QXV0aFNlc3Np
b24sIFRQTTJfVW5zZWFsLAo+ID4gVFBNMl9Mb2FkRXh0ZXJuYWwsIFRQTTJfSGFzaCwgVFBNMl9W
ZXJpZnlTaWduYXR1cmUsCj4gPiBUUE0yX1BvbGljeUF1dGhvcml6ZSwgVFBNMl9UZXN0UGFybXMK
PiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBIZXJuYW4gR2F0dGEgPGhlZ2F0dGFAbGludXgubWljcm9z
b2Z0LmNvbT4KPiA+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+ID4g
UmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiA+IC0t
LQo+ID4gIGdydWItY29yZS90cG0yL2J1ZmZlci5jICAgICAgICAgICAgICAgIHwgIDE0NSArKysK
PiA+ICBncnViLWNvcmUvdHBtMi9tdS5jICAgICAgICAgICAgICAgICAgICB8IDExNjggKysrKysr
KysrKysrKysrKysrKysrKysrCj4gPiAgZ3J1Yi1jb3JlL3RwbTIvdGNnMi5jICAgICAgICAgICAg
ICAgICAgfCAgMTQzICsrKwo+ID4gIGdydWItY29yZS90cG0yL3RwbTIuYyAgICAgICAgICAgICAg
ICAgIHwgMTA0OCArKysrKysrKysrKysrKysrKysrKysKPiA+ICBpbmNsdWRlL2dydWIvdHBtMi9i
dWZmZXIuaCAgICAgICAgICAgICB8ICAgNjUgKysKPiA+ICBpbmNsdWRlL2dydWIvdHBtMi9pbnRl
cm5hbC9mdW5jdGlvbnMuaCB8ICAxNTYgKysrKwo+ID4gIGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVy
bmFsL3N0cnVjdHMuaCAgIHwgIDc2OCArKysrKysrKysrKysrKysrCj4gPiAgaW5jbHVkZS9ncnVi
L3RwbTIvaW50ZXJuYWwvdHlwZXMuaCAgICAgfCAgNDAzICsrKysrKysrCj4gPiAgaW5jbHVkZS9n
cnViL3RwbTIvbXUuaCAgICAgICAgICAgICAgICAgfCAgMzk2ICsrKysrKysrCj4gPiAgaW5jbHVk
ZS9ncnViL3RwbTIvdGNnMi5oICAgICAgICAgICAgICAgfCAgIDM0ICsKPiA+ICBpbmNsdWRlL2dy
dWIvdHBtMi90cG0yLmggICAgICAgICAgICAgICB8ICAgMzQgKwo+ID4gIDExIGZpbGVzIGNoYW5n
ZWQsIDQzNjAgaW5zZXJ0aW9ucygrKQo+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUv
dHBtMi9idWZmZXIuYwo+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvdHBtMi9tdS5j
Cj4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS90cG0yL3RjZzIuYwo+ID4gIGNyZWF0
ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvdHBtMi90cG0yLmMKPiA+ICBjcmVhdGUgbW9kZSAxMDA2
NDQgaW5jbHVkZS9ncnViL3RwbTIvYnVmZmVyLmgKPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5j
bHVkZS9ncnViL3RwbTIvaW50ZXJuYWwvZnVuY3Rpb25zLmgKPiA+ICBjcmVhdGUgbW9kZSAxMDA2
NDQgaW5jbHVkZS9ncnViL3RwbTIvaW50ZXJuYWwvc3RydWN0cy5oCj4gPiAgY3JlYXRlIG1vZGUg
MTAwNjQ0IGluY2x1ZGUvZ3J1Yi90cG0yL2ludGVybmFsL3R5cGVzLmgKPiA+ICBjcmVhdGUgbW9k
ZSAxMDA2NDQgaW5jbHVkZS9ncnViL3RwbTIvbXUuaAo+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBp
bmNsdWRlL2dydWIvdHBtMi90Y2cyLmgKPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9n
cnViL3RwbTIvdHBtMi5oCj4gCj4gQW5kIEkgdGhpbmsgdGhpcyBwYXRjaCBjYW4gYmUgYnJva2Vu
IHVwIHRvIHNtYWxsZXIgcGFydHMuLi4KPiAKVGhlbiBJJ2xsIHRyeSB0byBzcGxpdCB0aGUgcGF0
Y2ggdG8gMyBwYXRjaGVzOiBidWZmZXIsIG11L3N0cnVjdHMsIGFuZApUUE0yIGNvbW1hbmRzLgoK
R2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
