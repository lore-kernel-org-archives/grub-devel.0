Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F27CCC282DE
	for <grub-devel@archiver.kernel.org>; Mon, 10 Mar 2025 07:48:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1trXsF-0008Oz-JC; Mon, 10 Mar 2025 03:48:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1trXsC-0008Oh-Gk
 for grub-devel@gnu.org; Mon, 10 Mar 2025 03:48:29 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1trXsA-0006tZ-Ex
 for grub-devel@gnu.org; Mon, 10 Mar 2025 03:48:28 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-43cf257158fso4828175e9.2
 for <grub-devel@gnu.org>; Mon, 10 Mar 2025 00:48:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1741592903; x=1742197703; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=WzBnj7pGoEiSeh+Opw/2mpVyKFx87SIAXfpKdmX/QFI=;
 b=KGLCy/JBvh8V4tLbsR7G5wW64QJXaNmJw89IMigAzJC+/v2EILVFnoh6Fs8RO6IxJe
 txR7CjttmRHfGL+bg1A+WK58DocofkqN2Nc/mDKtDuBAFaBwxqlq+OaF95lTqFQV7zjx
 a7AmVwy1yXAQZtNNynjZhGHFio7jJ+1F8qk6vE+VLMpVoMsk2E3JV3UXDTVdhwYCcu9c
 TnDG1qfUlb8K1Jmnb4BFAgiRnyb/vT7bE6/2Z80pLeJJubBJjpFzWHv5+TQHSf1Zj/yC
 2KzH7wpDx5C/m03QN6uw+NhUROuzwvUG/fYnVzlOdN1/oDEbQkzqfEVqOjGUjBQeVM6M
 8DvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741592903; x=1742197703;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=WzBnj7pGoEiSeh+Opw/2mpVyKFx87SIAXfpKdmX/QFI=;
 b=pXLQLrD1N0IFaokAU50bE84XI3iaYhSyIA73xP6dYOuicZRN9qz+436FF0rpWFQy/C
 j1Y1mooKmOkIN7f6xDURo+iLJbkkKU1QENVPWeg/6/Z0y0G3pBGIJ0npKkQchS29ZJOI
 U2EsoUV8BLZkgG0T6YPjqVWG48c9d0aQgt8htvyve1QsWpWcbgzW3EQLSlmFEx2x324r
 KRgxwkdFnfTryhrJ7EMTXh2l0xgPi/8YkCGG6xwYGFbOgrJFgnUlt4Ua629x7a+SoLR9
 kzYd1IK3dAE41QRBZpeDM4z6J+GFLWBE/uOjw71mrp60fsuWZglvI4po/2qWM30Bp5ru
 DStw==
X-Gm-Message-State: AOJu0YwyaLFPuw7ef04tHTxVgTQjnqpfL7qyHXCbWZVILvvufk6ODgJs
 CH2j04a0YHgLhM/oUI/26sInid0ceN96ZzknVLbC7fgUda3mLjHHttoC7gcySW9mP5e+W+YmGJ5
 6
X-Gm-Gg: ASbGnctiX7wzZLAMLLPhkvp9NI9+cS3g+0owBEnoMLf2VIX5pD/phOtzwyzC+oUQdVA
 EZXqudz1ZGBv4OI5DaTuDnp/PUBCETW2URFHW1JRMydn21oKj3hCsI2codDqzplZUE7luBMIHzW
 EqK3+nujjbWF9mWJS/diUTSkjXU5uFun/bzWX0koMsKkkcOV9QW5RQwMAZQyEvOhkY3RVzi10I9
 p8YadpxqhQwe9hpdEZ2s3iWEhBjYg7o2J/MgRgsGMvsMjkMvetybNZh0KeVkCnGr97sDUaMS+iP
 28UpmGpZ++BI4OpjPphJeolnd73b0pP5iM8VckDxnmj80rWjoWm9OAwLk2jzJ70DWarxbXkmt5o
 D1k8m/kKCJq8=
X-Google-Smtp-Source: AGHT+IEdu5OGAGcrQU0Rs5EyBK81ntIuAOYW/CQC1jad5nglZdUzqaPu6/gFLm9fOdM360i2F7/crw==
X-Received: by 2002:a05:6000:4184:b0:391:4559:8773 with SMTP id
 ffacd0b85a97d-3914559896fmr1749475f8f.51.1741592903217; 
 Mon, 10 Mar 2025 00:48:23 -0700 (PDT)
Received: from GaryLaptop (111-240-136-193.dynamic-ip.hinet.net.
 [111.240.136.193]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43bdd8b0461sm140343575e9.4.2025.03.10.00.48.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Mar 2025 00:48:22 -0700 (PDT)
Date: Mon, 10 Mar 2025 15:48:16 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] tss2: restore buffer offset on tpm2_submit_command retry
Message-ID: <2jzhtiqy7oqwvbhugb7o2a7tnzxgux3pmbvdocn7wcjuksi2if@efwrxy4zikld>
References: <CACPcEY=crLhyi7mNGJ=38qzH2W7BSo=2X-=Bsxt6By_yt8d9sQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CACPcEY=crLhyi7mNGJ=38qzH2W7BSo=2X-=Bsxt6By_yt8d9sQ@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=glin@suse.com; helo=mail-wm1-x32e.google.com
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
Cc: Gary Lin <glin@suse.com>, Yann Diorcet <diorcet.yann@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMDYsIDIwMjUgYXQgMDg6NDY6NTJQTSArMDEwMCwgWWFubiBEaW9yY2V0IHdy
b3RlOgo+IFdoZW4gdHBtMl9zdWJtaXRfY29tbWFuZF9yZWFsIGlzIGNhbGxlZCBmb3IgYSByZXRy
eSwgdGhlIGNvbnRlbnQgb2YKPiBvdXQgYnVmZmVyIGNhbiBhbHJlYWR5IGJlIHNldCB3aXRoIHBy
ZXZpb3VzIGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZAo+IGNhbGwncyByZXBseS4gUmVzdG9yZSBw
cmV2aW91cyBvZmZzZXQgYWxsb3dpbmcgdGhlIG5leHQKPiB0cG0yX3N1Ym1pdF9jb21tYW5kX3Jl
YWwgY2FsbHMgdG8gc3VjY2VlZC4KPiAKPiBUaGlzIHNvbHZlcyB0aGUgaXNzdWVzIG9jY3Vycmlu
ZyBkdXJpbmcgVFBNX0NDX0xvYWQgY29tbWFuZCBvbiB0aGUgaW50ZWdyYXRlZAo+IFRQTSAyLjAg
aW4gSW50ZWwgRWxraGFydCBMYWtlIGNoaXAuCj4gClRoYW5rcyBmb3IgY2F0Y2hpbmcgdGhpcyBp
c3N1ZSEKCj4gU2lnbmVkLW9mZi1ieTogRGlvcmNldCBZYW5uIDxkaW9yY2V0Lnlhbm5AZ21haWwu
Y29tPgo+IC0tLQo+ICBncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQuYyB8IDQgKysrKwo+ICAx
IGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvdHNzMi90cG0yX2NtZC5jIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKPiBp
bmRleCA2ZDI1ZGIxYWIuLjZiZTZjOGZjNSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL3Rz
czIvdHBtMl9jbWQuYwo+ICsrKyBiL2dydWItY29yZS9saWIvdHNzMi90cG0yX2NtZC5jCj4gQEAg
LTg1LDYgKzg1LDcgQEAgdHBtMl9zdWJtaXRfY29tbWFuZCAoY29uc3QgVFBNSV9TVF9DT01NQU5E
X1RBR190IHRhZywKPiAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZl
ciAqb3V0KQo+ICB7Cj4gICAgVFBNX1JDX3QgZXJyOwo+ICsgIGdydWJfc2l6ZV90IG9mZnNldCA9
IG91dC0+b2Zmc2V0Owo+ICAgIGludCByZXRyeV9jbnQgPSAwOwo+IAo+ICAgIC8qIENhdGNoIFRQ
TV9SQ19SRVRSWSBhbmQgc2VuZCB0aGUgY29tbWFuZCBhZ2FpbiAqLwpTaW5jZSB3ZSBhbHdheXMg
bmVlZCBhIGNsZWFuIG91dHB1dCBidWZmZXIsIG1heWJlIHdlIGNhbiBjYWxsCidncnViX3RwbTJf
YnVmZmVyX2luaXQob3V0KScgcmlnaHQgYmVmb3JlICd0cG0yX3N1Ym1pdF9jb21tYW5kX3JlYWwo
KScKdG8gbWFrZSBzdXJlIHRoZSBvdXRwdXQgYnVmZmVyIGlzIGFsd2F5cyBpbml0aWFsaXplZC4g
QmVzaWRlcywgd2l0aCB0aGlzCmNoYW5nZSwgd2UgY2FuIHJlbW92ZSBhbGwgJ2dydWJfdHBtMl9i
dWZmZXJfaW5pdCAoJm91dCknIGluIHRoZSBUUE0yCmNvbW1hbmQgZnVuY3Rpb25zLgoKR2FyeSBM
aW4KCj4gQEAgLTkzLDYgKzk0LDkgQEAgdHBtMl9zdWJtaXRfY29tbWFuZCAoY29uc3QgVFBNSV9T
VF9DT01NQU5EX1RBR190IHRhZywKPiAgICAgIGlmICgqcmVzcG9uc2VDb2RlICE9IFRQTV9SQ19S
RVRSWSkKPiAgICAgICAgYnJlYWs7Cj4gCj4gKyAgICAvKiBNYXkgYmUgYWxyZWFkeSBmaWxsZWQg
d2l0aCBwcmV2aW91cyB0cG0yX3N1Ym1pdF9jb21tYW5kX3JlYWwgY2FsbDoKPiArICAgICAgIHJl
c3RvcmUgaW5pdGlhbCBvZmZzZXQgKi8KPiArICAgIG91dC0+b2Zmc2V0ID0gb2Zmc2V0Owo+ICAg
ICAgcmV0cnlfY250Kys7Cj4gICAgfSB3aGlsZSAocmV0cnlfY250IDwgMyk7Cj4gCj4gLS0KPiAy
LjM5LjUKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Xwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
