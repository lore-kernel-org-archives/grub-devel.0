Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E25FC27C53
	for <grub-devel@archiver.kernel.org>; Fri,  7 Jun 2024 05:47:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFSRN-0002MZ-TI; Fri, 07 Jun 2024 01:47:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sFSRI-0002MC-33
 for grub-devel@gnu.org; Fri, 07 Jun 2024 01:47:00 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sFSRG-0001Wj-4B
 for grub-devel@gnu.org; Fri, 07 Jun 2024 01:46:59 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2eabd22d441so26186141fa.2
 for <grub-devel@gnu.org>; Thu, 06 Jun 2024 22:46:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1717739215; x=1718344015; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=LttRnnEVPwRsXVLZS2zoC3VosX0udM7vEXnDUDxcMeQ=;
 b=JuDSUvkFdq/znWvBgrScAq0yEw6odIcZviGC0R0O4EC9ryPeRbrltoSZ0LDP/wk7jz
 DLIWeVo33U6UGwIFYFJfe54eeyaUUOcUKIvr0MZGLlqvWOtvNF9hahrnbEKoH8HJctui
 HZIJ4qLeTHQ5HodzF2T082zVyEpvdkplySKcT5dXtMQlTcDIY+XiLpebXl4SmGX6XABe
 JtpPHf5yVlhPzhHZJATs164Y1rw+ACIr0wvY6Qq0iZfGC2wEUkHvpTfia/jNrKaYN2b5
 uZlPDdOKzVM9HhsQoqcyJArSHjgMsvjBYUwr1v0Yaqj9rPs+ne6mrbkiVZpB70elIwlw
 jxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717739215; x=1718344015;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LttRnnEVPwRsXVLZS2zoC3VosX0udM7vEXnDUDxcMeQ=;
 b=HeBbeJQ6FIHwpAYfGhxiuNa0qhqMyuxiYiiV365Ejwzg9iN0e2fn773qBW7r3eXSnh
 qdbtYvlE0DHO7J/rIdUlJXWDz9HgspzMv7JWAoNnVEoZUeQ5xmmg8QzvCifAtCFnq0FQ
 jEKD694kCPOQXCZjzmr5jnXvuPCqwEv5UShIlBJfQL7OSeqHOzgd6gwrOTak0KIAj2U3
 CdKYgp6VpAYXmZgtKY2zfhPHriUklL4qnX5GbYVvliYNkz/5bEA2N5t64ccn1Rd2eWVx
 OpLaYMWddatC7J/XA0TK9IuyiyGmQxlRQ0kZxywmo4dIsqRP3xl7wlkSriuBO2jyNXX7
 w30w==
X-Gm-Message-State: AOJu0YxbgjEfmW65lzAdKt6uQ78lYUAjVW6PsXB7XjmghP+aMHbvjhz9
 rjfG29qM4VDi4bzx/ss8I7yhuHe5WQvdGVTj68JhkAWvzWdkrffaTJlarg8lwjE=
X-Google-Smtp-Source: AGHT+IFJWuwWfi42Hcz+fKaQGeYJv6gu67Ed9xz/5UmMr1ZgNcBxVNN9gB1ielD0MGq1SUfwwnyNIA==
X-Received: by 2002:a05:651c:1255:b0:2e6:cbe9:db03 with SMTP id
 38308e7fff4ca-2eadce3e1e9mr11307661fa.19.1717739215471; 
 Thu, 06 Jun 2024 22:46:55 -0700 (PDT)
Received: from GaryLaptop ([2402:7500:487:29c0:1163:611b:e61f:dfcc])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f6d6617394sm4561495ad.261.2024.06.06.22.46.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Jun 2024 22:46:54 -0700 (PDT)
Date: Fri, 7 Jun 2024 13:46:46 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v16 01/20] posix_wrap: tweaks in preparation for libtasn1
Message-ID: <20240607054646.v6f74c7ppssyoulz@GaryLaptop>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-2-glin@suse.com>
 <ZmB58x7S+QNt54tZ@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZmB58x7S+QNt54tZ@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::233;
 envelope-from=glin@suse.com; helo=mail-lj1-x233.google.com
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

T24gV2VkLCBKdW4gMDUsIDIwMjQgYXQgMDQ6NDU6MDdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgTWF5IDE1LCAyMDI0IGF0IDAxOjA2OjUzUE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gPgo+ID4g
IC0gRGVmaW5lIFNJWkVPRl9VTlNJR05FRF9MT05HX0lOVCwgaXQncyB0aGUgc2FtZSBhcwo+ID4g
ICAgU0laRU9GX1VOU0lHTkVEX0xPTkcuCj4gPgo+ID4gIC0gRGVmaW5lIFdPUkRfQklULCB0aGUg
c2l6ZSBpbiBiaXRzIG9mIGFuIGludC4gVGhpcyBpcyBhIGRlZmluZWQKPiA+ICAgIGluIHRoZSBT
aW5nbGUgVW5peCBTcGVjaWZpY2F0aW9uIGFuZCBpbiBnbnVsaWIncyBsaW1pdHMuaC4gZ251bGli
Cj4gPiAgICBhc3N1bWVzIGl0J3MgMzIgYml0cyBvbiBhbGwgb3VyIHBsYXRmb3JtcywgaW5jbHVk
aW5nIDY0IGJpdAo+ID4gICAgcGxhdGZvcm1zLCBzbyB3ZSBhbHNvIHVzZSB0aGF0IHZhbHVlLgo+
ID4KPiA+ICAtIFByb3ZpZGUgc3RydG9bdV1sW2xdIHByZXByb2Nlc3NvciBtYWNyb3MgdGhhdCBy
ZXNvbHZlIHRvCj4gPiAgICBncnViX3N0cnRvW3VdbFtsXS4gVG8gYXZvaWQgZ2NyeXB0IHJlZGVm
aW5pbmcgc3RydG91bCwgd2UKPiA+ICAgIGFsc28gZGVmaW5lIEhBVkVfU1RSVE9VTCBoZXJlLgo+
ID4KPiA+ICAtIEltcGxlbWVudCBjLWN0eXBlLmggYW5kIHRoZSBmdW5jdGlvbnMgZGVmaW5lZCBp
biB0aGUgaGVhZGVyLgo+ID4KPiA+ICAtIEltcGxlbWVudCBzdHJuY2F0IGluIHN0cmluZy5oLgo+
ID4KPiA+IENjOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KPiA+IFNp
Z25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+ID4gU2lnbmVkLW9m
Zi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gCj4gUmV2aWV3ZWQtYnk6IERhbmllbCBL
aXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gCj4gQSBuaXQgYmVsb3cuLi4KPiAKPiA+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3RyaW5nLmggYi9ncnViLWNv
cmUvbGliL3Bvc2l4X3dyYXAvc3RyaW5nLmgKPiA+IGluZGV4IDFhZGI0NTBiNS4uYjBjNTkyOGQy
IDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi9wb3NpeF93cmFwL3N0cmluZy5oCj4gPiAr
KysgYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3RyaW5nLmgKPiA+IEBAIC04NCw2ICs4NCwy
NyBAQCBtZW1jaHIgKGNvbnN0IHZvaWQgKnMsIGludCBjLCBncnViX3NpemVfdCBuKQo+ID4gICAg
cmV0dXJuIGdydWJfbWVtY2hyIChzLCBjLCBuKTsKPiA+ICB9Cj4gPgo+ID4gK3N0YXRpYyBpbmxp
bmUgY2hhciAqCj4gPiArc3RybmNhdChjaGFyICpkZXN0LCBjb25zdCBjaGFyICpzcmMsIGdydWJf
c2l6ZV90IG4pCj4gCj4gTWlzc2luZyBzcGFjZSBiZWZvcmUgIigiLgo+IApXaWxsIGZpeCBpbiB2
MTcuCgpUaGFua3MsCgpHYXJ5IExpbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
