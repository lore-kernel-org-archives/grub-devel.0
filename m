Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00351C47258
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 08:13:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQ13A-0001Lc-Gz; Wed, 17 Jan 2024 03:13:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rQ139-0001KT-4a
 for grub-devel@gnu.org; Wed, 17 Jan 2024 03:13:27 -0500
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rQ136-0004ph-S0
 for grub-devel@gnu.org; Wed, 17 Jan 2024 03:13:26 -0500
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2cdc1af60b2so36179251fa.1
 for <grub-devel@gnu.org>; Wed, 17 Jan 2024 00:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1705479202; x=1706084002; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=zFG3KiWtF3gqlt5OJjbHCzzR0L6A7rm5G717bBgIKHs=;
 b=JDlNEXcfX956JwWyTp2DWKR+Cp7ygaD1U5zYvk8B6LFU7b2ss6tPYBMUZaGOZkVoyw
 M+1wdU7E5i2Ea8l5NGddEjDuqAMWTcHNFVXHAsT/b2ocHCWX0dF7+kUvqPdKolCi23cr
 MERgdHL6HgNFUKtx90UTFmNIrebD9EIY9gk+l7yVxOlDHJCnLeztATtgsF7CqUz+0tju
 trzh/s9Qk5ZyxnRwiitZMxkUUQd2vOQmgUeHKOXzZJr+aP884f9pYIl+t+iQMUP1Eczh
 DbHIvyYhK4GoNfL3CEt2ZKUfhv9gAxYx6WX+9r1puEOlss0H0B7LQAq59JWPajFa+Ey8
 27ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705479202; x=1706084002;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zFG3KiWtF3gqlt5OJjbHCzzR0L6A7rm5G717bBgIKHs=;
 b=CwT8d4Xp8/t77LMVrN88dwzPQZm3nUTRuDA7yM0F8Ye1/K7ZPQeNFjMMjJcjpd1fdT
 x5J05CnX1t3isYi7qAQEVWkEUUh7eFkC1Gc8T1iYvItjsTjQPw0OWh10yP5PW+rO1RoI
 iHwjbAab1qog4myncmL7V8lGe9n9IxlavDqIex5ePECuYngpA0jvHxMYMZcJsf+5CXKi
 vhGfwXyzGfvh4AK36zGMfLdDw6IDP2Q68zZqJBXJtkSWGEkJ/Imlcj1F+9eund9p6SBL
 S1iATa4GzjcHSIMEHrkh/TjzKSiXFgWBN9uTZXC3nPc0XkljKSWjRO9IPuiYObmrbhCo
 vGoQ==
X-Gm-Message-State: AOJu0Yy/i4qHsY/w3I5pWrclzSknrHhEWgA25YVEgoOk5vdTjRFOAokE
 cYdBR0dDZlI4F4qoqYjrKpFYrfiG8vtIhQ==
X-Google-Smtp-Source: AGHT+IFczhf37BBI2ue2LWk316GM4WrsmvnHP94SAO6CP2tbZLVQnmvawoQkGwrPAi+f+22c9Wuhhg==
X-Received: by 2002:a2e:818b:0:b0:2cd:7831:3cb1 with SMTP id
 e11-20020a2e818b000000b002cd78313cb1mr3907653ljg.81.1705479202398; 
 Wed, 17 Jan 2024 00:13:22 -0800 (PST)
Received: from GaryLaptop (111-240-149-174.dynamic-ip.hinet.net.
 [111.240.149.174]) by smtp.gmail.com with ESMTPSA id
 t40-20020aa78fa8000000b006daca8ecb85sm819706pfs.139.2024.01.17.00.13.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 17 Jan 2024 00:13:22 -0800 (PST)
Date: Wed, 17 Jan 2024 16:13:17 +0800
To: James Bottomley <jejb@linux.ibm.com>
Subject: Re: [PATCH v8 16/22] tpm2: Support authorized policy
Message-ID: <20240117081317.rw5cfvgg5yf6joz4@GaryLaptop>
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-17-glin@suse.com>
 <65d37bd6431cd8b7071cc92b2ff83d551b221745.camel@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <65d37bd6431cd8b7071cc92b2ff83d551b221745.camel@linux.ibm.com>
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
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKYW4gMTYsIDIwMjQgYXQgMTA6Mzk6NDVBTSAtMDUwMCwgSmFtZXMgQm90dG9tbGV5
IHdyb3RlOgo+IE9uIFR1ZSwgMjAyNC0wMS0xNiBhdCAxNzoyMCArMDgwMCwgR2FyeSBMaW4gdmlh
IEdydWItZGV2ZWwgd3JvdGU6Cj4gWy4uLl0KPiA+ICgqMSkgaHR0cHM6Ly93d3cuaGFuc2VucGFy
dG5lcnNoaXAuY29tL2RyYWZ0LWJvdHRvbWxleS10cG0yLWtleXMuaHRtbAo+ID4gKCoyKSBodHRw
czovL2dpdGh1Yi5jb20vb2tpcmNoL3Bjci1vcmFjbGUKPiAKPiBKdXN0IGEgY3VyaW9zaXR5IHF1
ZXN0aW9uLCBidXQgaGF2ZSB5b3UgdGVzdGVkIHRoZSBpbnRlcm9wZXJhYmlsaXR5IG9mCj4gcGNy
LW9yYWNsZSBrZXlzPyAgSXQgbG9va3MgbGlrZSB5b3UgZ290IHRoZSBBU04gaGVhZGVyIHN0cmFp
Z2h0IGZyb20KPiBvcGVuc3NsX3RwbTJfZW5naW5lLCBzbyBpdCBzaG91bGQgYWxsIGp1c3Qgd29y
aywgYnV0IHZlcmlmeWluZyB0aGF0IHRoZQo+IHNlYWwvdW5zZWFsIGFuZCBzaWduX3RwbTJfcG9s
aWN5IGNvbW1hbmRzIGZyb20gb3BlbnNzbF90cG0yX2VuZ2luZToKPiAKPiBodHRwczovL2J1aWxk
Lm9wZW5zdXNlLm9yZy9wYWNrYWdlL3Nob3cvc2VjdXJpdHk6dGxzL29wZW5zc2xfdHBtMl9lbmdp
bmUKPiAKPiBjYW4gYmUgdXNlZCB0byBjcmVhdGUgc2VhbGVkIGtleXMgZm9yIHRoaXMgY29kZSB3
b3VsZCBuaWNlbHkgdmVyaWZ5Cj4gdGhhdC4KPiAKSSBoYXZlIHRvIGFkbWl0IHRoYXQgdGhlIGlu
dGVyb3BlcmFiaWxpdHkgaXMgbm90IGNvbnNpZGVyZWQgc2luY2UgdGhlCnNlYWxlZCBrZXkgaXMg
ZGVzaWduZWQgdG8gYmUgb25seSB2YWxpZCBpbiBhIHNob3J0IHdpbmRvdyBhbmQgY2FwcGVkCmFm
dGVyIGxvYWQgbGludXgga2VybmVsLiBIb3dldmVyLCBpdCdkIGJlIG5pY2UgdG8gdmVyaWZ5IHRo
ZSBmb3JtYXQgd2l0aApvdGhlciBwcm9ncmFtcyBsaWtlIG9wZW5zc2xfdHBtMl9lbmdpbmUuCgpN
eSBwbGF5Z3JvdW5kIG9mIGdydWIyIGlzIGFuIG9wZW5TVVNFIFR1bWJsZXdlZWQgVk0gYW5kCm9w
ZW5zc2xfdHBtMl9lbmdpbmUgaXMgYXZhaWxhYmxlLiBXaWxsIGNoZWNrIGlmIHRoZSBrZXkgZmls
ZSBmcm9tCnBjci1vcmFjbGUgd29ya3MgZm9yIG9wZW5zc2xfdHBtMl9lbmdpbmUuCgpUSGFua3Ms
CgpHYXJ5IExpbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
