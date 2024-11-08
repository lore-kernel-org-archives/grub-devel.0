Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A26AD5E149
	for <grub-devel@archiver.kernel.org>; Fri,  8 Nov 2024 09:08:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9KyR-0002fQ-Nm; Fri, 08 Nov 2024 04:08:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t9KyQ-0002f8-I7
 for grub-devel@gnu.org; Fri, 08 Nov 2024 04:08:10 -0500
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t9KyO-0002vF-GO
 for grub-devel@gnu.org; Fri, 08 Nov 2024 04:08:10 -0500
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-539e6c754bdso1674731e87.2
 for <grub-devel@gnu.org>; Fri, 08 Nov 2024 01:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731056885; x=1731661685; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=8Z5grjf5YFCNcX8rMYd9ctTssa6w0a+mhjCH/jm/s6c=;
 b=JaZu4XQnXVSR+DaJSdxzrJ7Qh4h+jh2rr1jnpbB/yb/6jqRRCktxowdJR0MYl+k/Ad
 aLMFv2M8lPJyou19NWQeMbZAbpxUJ+gIvOtQpjffPgjqcbHTLRZbL4jyDNXybaPc+nTt
 DiaBqUKomvQaVylue5AMOdv0hq+R8OlaKOUpuuof91g+os55MA8mvoQveoq3clAzstLf
 gYjBnLh2WM9BA3I7qO7GrdDqiyQegoeAKSQ1wsbcvKQI4Z9U21eCecu38xb5tstFPBG7
 G6RIclEDi7NiNvPzt/njJBVojEznDofnF+Eh9OD8G/vIlUEzjxArnocvtKjbxwi12RUe
 8GMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731056885; x=1731661685;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8Z5grjf5YFCNcX8rMYd9ctTssa6w0a+mhjCH/jm/s6c=;
 b=S+iPfWaf/k17sH/hWcWKyqzbCeGaqMO7fapSRJWmKw8jkdUjI/9X16tRfJKsxz1RhU
 bVP/X2AL7upQdsdrogDSVMYGM/vpK/ZKMGAqzy0WuqY3E5EkZb5nBpTmDHSwXc4rZasu
 Y+UlG1WLy3dLouN4B1z8j5+fQcgOgrz8yWWi19lCj8farDzCqQmhk8wWnzKwQFUJWSoQ
 bZNe8PpMh6OAyX0fiX8Dgg3s12Yfkc9DcPGG0sjECSPxXX0BkwvGwl3HNGSgOCsvmJJr
 HBrsETvHIVqqmvSlv4jcDApFkaRlZ1KIK0AP4gjDz2sHDUk6qAdLLtIh/6YxYOGQXOKe
 MTbg==
X-Gm-Message-State: AOJu0YwZBPZU2ETAZt6eOzr9ptddWFoamYVadmP1sKk4uJk6ZZDDpIEQ
 FjGQBYpDQyJk/dqfLsQw8rYJ30g2ENWOo5TMOHN5lg/cv8iWyrlhZjOaDmhdpbQ=
X-Google-Smtp-Source: AGHT+IHJx2O15vsCt2Ar+rrqS8lZxpyEXOphaCoBFHDo9dytXtNkmnF5+8uBRRvfDln7ziySpr2RLA==
X-Received: by 2002:a05:6512:3ca7:b0:539:ddf1:ac6f with SMTP id
 2adb3069b0e04-53d8626c7a6mr926217e87.46.1731056885060; 
 Fri, 08 Nov 2024 01:08:05 -0800 (PST)
Received: from GaryLaptop (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e99a5f95e4sm5025352a91.33.2024.11.08.01.08.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Nov 2024 01:08:04 -0800 (PST)
Date: Fri, 8 Nov 2024 17:07:57 +0800
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Subject: Re: [PATCH v21 33/33] docs: Document TPM2 key protector
Message-ID: <my5yni6gl4t6atd4tl2biuksemugi4fjcmrdxu6xsjv6jrrz65@ugzxyzg3zmlu>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-34-glin@suse.com>
 <7453827a-e6d0-4a5c-a03c-4324511cfdb5@linux.ibm.com>
 <9bbbdf78bd87702a5a0b60e777ad58946bb40377.camel@HansenPartnership.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <9bbbdf78bd87702a5a0b60e777ad58946bb40377.camel@HansenPartnership.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=glin@suse.com; helo=mail-lf1-x132.google.com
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
 Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBOb3YgMDcsIDIwMjQgYXQgMTI6MTE6MTVQTSAtMDUwMCwgSmFtZXMgQm90dG9tbGV5
IHdyb3RlOgo+IE9uIFdlZCwgMjAyNC0xMS0wNiBhdCAxODo0OCAtMDUwMCwgU3RlZmFuIEJlcmdl
ciB3cm90ZToKPiA+IAo+ID4gCj4gPiBPbiAxMS80LzI0IDI6MzIgQU0sIEdhcnkgTGluIHZpYSBH
cnViLWRldmVsIHdyb3RlOgo+ID4gPiBVcGRhdGUgdGhlIHVzZXIgbWFudWFsIHRvIGFkZHJlc3Mg
VFBNMiBrZXkgcHJvdGVjdG9yIGluY2x1ZGluZyB0aGUKPiA+ID4gdHdvCj4gPiA+IHJlbGF0ZWQg
Y29tbWFuZHMsIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IGFuZAo+ID4gPiB0cG0yX2tleV9wcm90
ZWN0b3JfY2xlYXIsCj4gPiA+IGFuZCB0aGUgdXNlci1zcGFjZSB1dGlsaXR5OiBncnViLXByb3Rl
Y3QuCj4gPiA+IAo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4K
PiA+ID4gLS0tCj4gPiAKPiA+ID4gK0BleGFtcGxlCj4gPiA+ICsjIEBrYmR7ZGQgaWY9L2Rldi91
cmFuZG9tIG9mPWx1a3Mua2V5IGJzPTEgY291bnQ9MTI4fQo+ID4gPiArIyBAa2Jke2NyeXB0c2V0
dXAgbHVrc0FkZEtleSAvZGV2L3NkYTIgbHVrcy5rZXkgLS1wYmtkZj1wYmtkZjIgLS0KPiA+ID4g
aGFzaD1zaGE1MTJ9Cj4gPiA+ICtAZW5kIGV4YW1wbGUKPiA+ID4gKwo+ID4gPiArQHN1YnNlY3Rp
b24gU1JLIG1vZGUKPiA+ID4gKwo+ID4gPiArVG8gdW5sb2NrIHRoZSBwYXJ0aXRpb24gd2l0aCBT
UksgbW9kZSwgYXNzdW1lIHRoYXQgdGhlIHNlYWxlZCBrZXkKPiA+ID4gaXMgaW4KPiA+ID4gK0Bm
aWxleyhoZDAsZ3B0MSkvZWZpL2dydWIvc2VhbGVkLnRwbX0sIHRoZSBmb2xsb3dpbmcgR1JVQiBj
b21tYW5kcwo+ID4gPiArdW5zZWFsIHRoZSBkaXNrIGtleSB3aXRoIFNSSyBtb2RlIGFuZCBzdXBw
bHkgaXQgdG8KPiA+ID4gQGNvbW1hbmR7Y3J5cHRvbW91bnR9Lgo+ID4gPiArCj4gPiA+ICtAZXhh
bXBsZQo+ID4gPiArZ3J1Yj4gQGtiZHt0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLQo+ID4gPiBr
ZXlmaWxlPShoZDAsZ3B0MSkvZWZpL2dydWIvc2VhbGVkLnRwbX0KPiA+ID4gK2dydWI+IEBrYmR7
Y3J5cHRvbW91bnQgLXUgPFVVSUQ+IC1QIHRwbTJ9Cj4gPiA+ICtAZW5kIGV4YW1wbGUKPiA+IAo+
ID4gWW91IG1heSBhbHNvIHdhbnQgdG8gZ2l2ZSBhbiBleGFtcGxlIHdpdGggLS10cG0ya2V5PSBi
ZWNhdXNlIGl0IHdpbGwKPiA+IGdvIAo+ID4gYWxvbmcgd2l0aCB0aGUgZ3J1Yi1wcm90ZWN0IC0t
dHBtMmtleSBvcHRpb24gdGhhdCB5b3Ugc2hvdy4gQW5kIHlvdQo+ID4gbWF5IAo+ID4gd2FudCB0
byBwb2ludCB0aGF0IG91dCB0byB0aGUgdXNlciBvbmUgd2hlbiBzaG93aW5nIGdydWItcHJvdGVj
dCB3aXRoCj4gPiAtLXRwbTJrZXksIGJlY2F1c2Ugb3RoZXJ3aXNlIHRoZSBrZXkgY3JlYXRlZCBi
eSBncnViLXByb3RlY3QgLS0KPiA+IHRwbTJrZXkgCj4gPiBjYW5ub3QgYmUgcmVhZCBzaW5jZSB0
aGUga2V5IGZvcm1hdHMgKHRoZXJlIGFyZSAyIGtleSBmb3JtYXRzKSBkbyBub3QKPiA+IG1hdGNo
IGFuZCB5b3UnZCBuZWVkIHNvbWUgc29ydCBvZiB0cm91YmxlIHNob290aW5nIHNlY3Rpb24uLi4K
PiAKPiBJJ3ZlIHNhaWQgcHJldmlvdXNseSBzaW5jZSBub3RoaW5nIHNlZW1zIHRvIHVzZSB0aGUg
bm9uLXN0YW5kYXJkIGtleXMsCj4gdGhlcmUncyBubyByZWFsIHJlYXNvbiB0byBjb2RlIHRoZW0g
aW4gYSByZWxlYXNlLgpUaGVyZSBhcmUgc29tZSBydW5uaW5nIHN5c3RlbXMgdXNpbmcgdGhlIG9s
ZCAnLWsnIG9wdGlvbnMgKHJhdyBmb3JtYXQpCmFuZCBzb21lIHVzaW5nICctVCcgKFRQTSAyLjAg
S2V5IEZpbGUpLCBzbyBJIHRlbmQgdG8ga2VlcCBib3RoIG9wdGlvbnMuCgo+IEhvd2V2ZXIsIGV2
ZW4gaWYgeW91Cj4gaGF2ZSB0aGVtLCB0aGUgc3RhbmRhcmQgVFBNIGtleSBmb3JtYXQgaXMgZGVz
aWduZWQgdG8gYmUgY29tcGxldGVseQo+IHJlY29nbml6YWJsZSwgc2luY2UgdGhleSBzaG91bGQg
YWx3YXlzIGJlZ2luIDB4MzAgaGF2ZSB0aGUgaGV4IHN0cmluZwo+IDA2MDY2NzgxMDUwYSAodGhh
dCdzIE9CSkVDVCA6Mi4yMy4xMzMuMTAuMS41KSBlbWJlZGRlZCBhdCBvZmZzZXQgMiBvciAzCj4g
KGRlcGVuZGluZyBvbiBob3cgbG9uZyB0aGUgaW5pdGlhbCBTRVFVRU5DRSBpcyksIHNvIHlvdSBz
aG91bGQgYmUgYWJsZQo+IHRvIHNjYW4gdGhlIGZpbGUgYW5kIHJlY29nbml6ZSB0aGF0IGl0J3Mg
YSBzdGFuZGFyZCBUUE0ga2V5Lgo+IApUaGFua3MgZm9yIHRoZSBoaW50LiBUaGlzIGlzIGNlcnRh
aW5seSBhIG5pY2UgaW1wcm92ZW1lbnQgZm9yIHRoZSBrZXkgZmlsZQpvcHRpb25zLgoKR2FyeSBM
aW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
