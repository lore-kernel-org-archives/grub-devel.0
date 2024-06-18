Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 931E5C2BA15
	for <grub-devel@archiver.kernel.org>; Tue, 18 Jun 2024 07:01:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJSqS-0002qS-Kq; Tue, 18 Jun 2024 03:01:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJSqP-0002oD-56
 for grub-devel@gnu.org; Tue, 18 Jun 2024 03:01:29 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sJSqN-0003cN-6U
 for grub-devel@gnu.org; Tue, 18 Jun 2024 03:01:28 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2ebdfe26242so58013001fa.0
 for <grub-devel@gnu.org>; Tue, 18 Jun 2024 00:01:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718694085; x=1719298885; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=7RUiF9VI1VO/1RO6DZbE1kJECV5RVZmuiKJO8uLr/AE=;
 b=X/UKiaAvL7FDE9zdAzBe+dDRbOiqcXpBIE+CWOM+3Rjy6+zTfhzTzvjgDuQm5Y1EiB
 fQ/NK8Y0FgoxMCed5MkzsLDKlv6MWtQDWb8gmaQTycix5ZazD/sFTbLLxITiaqSfjvbD
 Mbm7g5HZ6YO6pRlWSn4hTw2ASKxL0H1JPxIeqsd8fOLkdL3y5blKHdbSAi+In1H1tkWk
 61laffw922O+CdUFqN5YFLUmownMJ+kkB3n6Bgxm/5nmgE3YPzeX13awwOqlShvA2Ocr
 oLi1Ftv7JHO0bfrnaTlEyfAz/LBiUU+Mjby9RmDSnMA8DiqHPHFN8rU5lTdfVjgD0whT
 YSbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718694085; x=1719298885;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7RUiF9VI1VO/1RO6DZbE1kJECV5RVZmuiKJO8uLr/AE=;
 b=LvjDmOaA3tCyFcqpt93D7aWQDmyFQUogFZLPJHPPCsDfCoNwHPG4lHvcfsKtLzIZfx
 5t/y46SA54B/TaZQyAIAOD3J5ObnkV9MN+oYhoWgxyR1KLYXaJAwudoeyfzATeLJfmqQ
 LPX19u2RsTdg+K9jdM76llHrnoEGcM914zu0ywu/G2pgwm03BWybReeFago8xpUo0Vbc
 fMc9VHe3qN6lPnN5wyZ2usHsaOu030AXDOcWsoDv5cWlBPevjXN2455NlBLtROcOwBmm
 iYWrxaoUMTJyyY5IlHdxhZIboiS4i7dgboIhH4+H+2HgYAc9vRfAwOGO/yebPN7Eyz2a
 rRbQ==
X-Gm-Message-State: AOJu0Yz5pd2hdGiHFYMYpxQ5AeO+fQ03+Un3NjdwYKx9cWGyahqDm/E6
 IbhaK7T8F7PKhyrnE0ick0xGOtPs+ZuhpmLZO2nlVyJdjWiG4q1UH1pAamzyS7c=
X-Google-Smtp-Source: AGHT+IH8P8HcL5RGXO5rRgPzZCfNuWWNDqaIpwjYe7wA2qVbawch0ORV1cmrWmX00mZyaejwXouBVw==
X-Received: by 2002:a2e:9bc7:0:b0:2ec:2a7:af46 with SMTP id
 38308e7fff4ca-2ec0e5abd23mr73042201fa.45.1718694085068; 
 Tue, 18 Jun 2024 00:01:25 -0700 (PDT)
Received: from GaryLaptop (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f855e80f01sm90021185ad.114.2024.06.18.00.01.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Jun 2024 00:01:24 -0700 (PDT)
Date: Tue, 18 Jun 2024 15:01:19 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v17 08/20] libtasn1: Add the documentation
Message-ID: <20240618070119.h2jrtfoq6chdfffs@GaryLaptop>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-9-glin@suse.com>
 <ZnBdrI4jZzSJXq8i@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZnBdrI4jZzSJXq8i@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22b;
 envelope-from=glin@suse.com; helo=mail-lj1-x22b.google.com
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKdW4gMTcsIDIwMjQgYXQgMDY6MDA6NDRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDE0LCAyMDI0IGF0IDAyOjQ1OjQxUE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gRG9jdW1lbnQgbGlidGFzbjEgaW4gZG9jcy9ncnViLWRldi50ZXhpIGFuZCBh
ZGQgdGhlIHVwZ3JhZGUgc3RlcHMuCj4gPiBBbHNvIGFkZCB0aGUgcGF0Y2hlcyB0byBtYWtlIGxp
YnRhc24xIGNvbXBhdGlibGUgd2l0aCBncnViIGNvZGUuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gPiBSZXZpZXdlZC1ieTogVmxhZGltaXIgU2VyYmlu
ZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Cj4gPiAtLS0KPiA+ICBkb2NzL2dydWItZGV2LnRleGkg
fCAzMyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiA+ICAxIGZpbGUgY2hhbmdl
ZCwgMzMgaW5zZXJ0aW9ucygrKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9kb2NzL2dydWItZGV2LnRl
eGkgYi9kb2NzL2dydWItZGV2LnRleGkKPiA+IGluZGV4IDEyNzZjNTkzMC4uNjI4NTZmMGYxIDEw
MDY0NAo+ID4gLS0tIGEvZG9jcy9ncnViLWRldi50ZXhpCj4gPiArKysgYi9kb2NzL2dydWItZGV2
LnRleGkKPiA+IEBAIC01MDYsNiArNTA2LDcgQEAgdG8gdXBkYXRlIGl0Lgo+ID4gICogR251bGli
OjoKPiA+ICAqIGpzbW46Ogo+ID4gICogbWluaWx6bzo6Cj4gPiArKiBsaWJ0YXNuMTo6Cj4gPiAg
QGVuZCBtZW51Cj4gPgo+ID4gIEBub2RlIEdudWxpYgo+ID4gQEAgLTU5Niw2ICs1OTcsMzggQEAg
Y3AgbWluaWx6by0yLjEwLyouW2hjXSBncnViLWNvcmUvbGliL21pbmlsem8KPiA+ICBybSAtciBt
aW5pbHpvLTIuMTAqCj4gPiAgQGVuZCBleGFtcGxlCj4gPgo+ID4gK0Bub2RlIGxpYnRhc24xCj4g
PiArQHNlY3Rpb24gbGlidGFzbjEKPiA+ICsKPiA+ICtsaWJ0YXNuMSBpcyBhIGxpYnJhcnkgcHJv
dmlkaW5nIEFic3RyYWN0IFN5bnRheCBOb3RhdGlvbiBPbmUgKEFTTi4xLCBhcwo+ID4gK3NwZWNp
ZmllZCBieSB0aGUgWC42ODAgSVRVLVQgcmVjb21tZW5kYXRpb24pIHBhcnNpbmcgYW5kIHN0cnVj
dHVyZXMgbWFuYWdlbWVudCwKPiA+ICthbmQgRGlzdGluZ3Vpc2hlZCBFbmNvZGluZyBSdWxlcyAo
REVSLCBhcyBwZXIgWC42OTApIGVuY29kaW5nIGFuZCBkZWNvZGluZwo+ID4gK2Z1bmN0aW9ucy4K
PiA+ICsKPiA+ICtUbyB1cGdyYWRlIHRvIGEgbmV3IHZlcnNpb24gb2YgdGhlIGxpYnRhc24xIGxp
YnJhcnksIGRvd25sb2FkIHRoZSByZWxlYXNlCj4gPiArdGFyYmFsbCBhbmQgY29weSB0aGUgZmls
ZXMgaW50byB0aGUgdGFyZ2V0IGRpcmVjdG9yeToKPiA+ICsKPiA+ICtAZXhhbXBsZQo+ID4gK2N1
cmwgLUwgLU8gaHR0cHM6Ly9mdHAuZ251Lm9yZy9nbnUvbGlidGFzbjEvbGlidGFzbjEtNC4xOS4w
LnRhci5nego+ID4gK3RhciB4ZiBsaWJ0YXNuMS00LjE5LjAudGFyLmd6Cj4gPiArcm0gLXJmIGdy
dWItY29yZS9saWIvbGlidGFzbjEvCj4gPiArbWtkaXIgLXAgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS9saWIvCj4gPiArY3AgbGlidGFzbjEtNC4xOS4wL0BsYnJhY2VjaGFye31SRUFETUUubWQsQ09Q
WUlOR0ByYnJhY2VjaGFye30gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS8KPiA+ICtjcCBsaWJ0YXNu
MS00LjE5LjAvbGliL0BsYnJhY2VjaGFye31jb2RpbmcuYyxkZWNvZGluZy5jLGVsZW1lbnQuYyxl
bGVtZW50LmgsZXJyb3JzLmMsZ3N0ci5jLGdzdHIuaCxpbnQuaCxwYXJzZXJfYXV4LmMscGFyc2Vy
X2F1eC5oLHN0cnVjdHVyZS5jLHN0cnVjdHVyZS5oQHJicmFjZWNoYXJ7fSBncnViLWNvcmUvbGli
L2xpYnRhc24xL2xpYi8KPiA+ICtjcCBsaWJ0YXNuMS00LjE5LjAvbGliL2luY2x1ZGVzL2xpYnRh
c24xLmggZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS8KPiA+ICtybSAtcmYgbGlidGFzbjEtNC4xOS4w
Kgo+IAo+IFBsZWFzZSBhZGQgY29tbWFuZHMgZm9yIGNvcHlpbmcgbGlidGFzbjEgdGVzdCBmaWxl
cyBoZXJlIHRvby4KPiAKPiA+ICtAZW5kIGV4YW1wbGUKPiA+ICsKPiA+ICtBZnRlciB1cGdyYWRp
bmcgdGhlIGxpYnJhcnksIGl0IG1heSBiZSBuZWNlc3NhcnkgdG8gYXBwbHkgdGhlIHBhdGNoZXMg
aW4KPiA+ICtAZmlsZXtncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvfSB0byBhZGp1c3Qg
dGhlIGNvZGUgdG8gYmUgY29tcGF0aWJsZSB3aXRoCj4gPiArZ3J1Yi4gVGhlc2UgcGF0Y2hlcyB3
ZXJlIG5lZWRlZCB0byB1c2UgdGhlIGN1cnJlbnQgdmVyc2lvbiBvZiBsaWJ0YXNuMS4gVGhlCj4g
Cj4gcy9ncnViL0dSVUIvCj4gCj4gPiArZXhpc3RpbmcgcGF0Y2hlcyBtYXkgbm90IGFwcGx5IGNs
ZWFubHksIGFwcGx5IGF0IGFsbCwgb3IgZXZlbiBiZSBuZWVkZWQgZm9yIGEKPiA+ICtuZXdlciB2
ZXJzaW9uIG9mIHRoZSBsaWJyYXJ5LCBhbmQgb3RoZXIgcGF0Y2hlcyBtYXliZSBuZWVkZWQgZHVl
IHRvIGNoYW5nZXMgaW4KPiAKPiBzL21heWJlL21heSBiZS8KPiAKPiA+ICt0aGUgbmV3ZXIgdmVy
c2lvbi4gSWYgZXhpc3RpbmcgcGF0Y2hlcyBuZWVkIHRvIGJlIHJlZnJlc2hlZCB0byBhcHBseSBj
bGVhbmx5LAo+ID4gK3BsZWFzZSBpbmNsdWRlIHVwZGF0ZWQgcGF0Y2hlcyBhcyBwYXJ0IG9mIHRo
ZSBhIHBhdGNoIHNldCBzZW50IHRvIHRoZSBsaXN0Lgo+ID4gK0lmIG5ldyBwYXRjaGVzIGFyZSBu
ZWVkZWQgb3IgZXhpc3RpbmcgcGF0Y2hlcyBhcmUgbm90IG5lZWRlZCwgYWxzbyBwbGVhc2Ugc2Vu
ZAo+ID4gK2FkZGl0aW9ucyBvciByZW1vdmFscyBhcyBwYXJ0IG9mIGFueSBwYXRjaCBzZXQgdXBn
cmFkaW5nIGxpYnRhc24xLgo+IApUaGFua3MuIFdpbGwgdXBkYXRlIHRoZSBjb21tYW5kcyBhbmQg
Zml4IHRoZSB0eXBvcyBpbiB2MTguCgpHYXJ5IExpbgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
