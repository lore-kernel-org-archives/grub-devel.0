Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DF61FC48291
	for <grub-devel@archiver.kernel.org>; Mon,  5 Feb 2024 07:27:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rWtNs-0007wD-MA; Mon, 05 Feb 2024 02:27:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtNr-0007w5-8T
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:27:15 -0500
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtNo-0001Q1-S2
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:27:14 -0500
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2d094bc2244so20966601fa.1
 for <grub-devel@gnu.org>; Sun, 04 Feb 2024 23:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1707118028; x=1707722828; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=iby4RZY6eYKNeYGQ8hJISLyrJ4xYrzRi2G5upstxvyE=;
 b=SU3X9EE2b+Pt6OsBg2sZIea9lqbZjJne7YdjC7fk0yuy3mimRu22q4nvX95IR7851l
 9fo/Dh4oZdDZbJqTfzJ4AV7wKUd0xMREjYhpkOgRiDAZfhf6/r2ucz0jwwW5GnHJmv3g
 q/imBiMvWBmdvP+ZTsaz9ZS8hobfmgFD1/fcR7Zc7QPUo0+4CRKcI2jIJ3MQK5jai1/E
 JnmVKCIUiz4M9oRjzFIN8co3SIWw5A288jlo6uaQtyyLRp65B23WLA5MOoZj5XbILEK1
 pBiJc5eGwk771GZvEsdPmyxhQnWAn63UxQHYIt3mp7QX79Ak1J+ZfaYkr13VBHzh65oS
 ZURg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707118028; x=1707722828;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=iby4RZY6eYKNeYGQ8hJISLyrJ4xYrzRi2G5upstxvyE=;
 b=a6GJwIlM7mfeKpQ+KzjI6UDcPakHz+5aQ5+OzNttTacPBeOD3OZbc9T9QEM6Sf2Ieh
 3gEhZe24+oQfg7cEM4lFRgUMygb2SM2yeMSdNhTcTFwvUEq+HORfupC6hlGutAtCoBhM
 6b2D4EPSyoPrJWufnVQygGTIKtYQEjvYUEhhx/WtG+J1UTyxC+lmwAGXPFynlSuHbe2o
 5OLkHBuLvUb4mB4hF1Xvkxnfrsz1s8hKvtopCBu3Yh1+bG0Pn2bJ3NPMEUQW8tpBrOBx
 BNr/sRCRV9NTjKWC+vsLFXE4+0ZGi7lw83blDMOx2ck53ty+dN/ahuA/ZoeMj4GXMY0P
 UARw==
X-Gm-Message-State: AOJu0YyQdVXBtfg7kZpXklzfume/VvIIU/VSJEuUcnkeFavIh5zrGqpu
 37+07gDlQXkXtsNsKuZy5ndZqU7hJKf3h70W8hHttVgAjedDBjAAX8TRq3Anmqg=
X-Google-Smtp-Source: AGHT+IEbk32QSqWeYyFLEsGWqKGMuEvwR+6lN4hk3cuK9oBpJcQ7ErCtWgKBGM8/+j8elhnSQBvFmw==
X-Received: by 2002:a2e:a7d0:0:b0:2d0:a307:f167 with SMTP id
 x16-20020a2ea7d0000000b002d0a307f167mr2610945ljp.24.1707118028474; 
 Sun, 04 Feb 2024 23:27:08 -0800 (PST)
X-Forwarded-Encrypted: i=0;
 AJvYcCV//pdIpigPtxiVG43hGm7DHnjWNeKtIGcYrjhFd0b4/SBNhvPIo1OtN4tvugmRnfhy+rjAOWJxpkjHSSujKVVAE7Vzzp9ptvrCL6W7IN8dzRmAgIntQaXfusmpfVL/s8GPIEjfNOf/PnWvrmDF9uf+BYK7BK35AtyQJrabOcTzEg0OJUf8hzDmO60g6u+a9c3PRR6EUQba8KTjUDP4Lu5aQgkkmeV0iXwkBItoAiTdTWhXu2B9F9kPj5HiDQOOku8P/DIBceWGuDoPeaCxvkJg2UvbrqzbY+msiRQWx7v69bluMhEkMp7eJ5/IY/RMZISVjAQzBrMxUAEE5czHT81aYKnHpxmBT2xQdSDcZYZ0nXGsecLCNjzrre/3VTS2YXnUyple6eFt
Received: from GaryLaptop (111-240-133-12.dynamic-ip.hinet.net.
 [111.240.133.12]) by smtp.gmail.com with ESMTPSA id
 g24-20020a1709029f9800b001d8e671e24asm5574010plq.254.2024.02.04.23.27.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Feb 2024 23:27:07 -0800 (PST)
Date: Mon, 5 Feb 2024 15:27:03 +0800
To: James Bottomley <jejb@linux.ibm.com>
Subject: Re: [PATCH v8 16/22] tpm2: Support authorized policy
Message-ID: <20240205072703.fxbqwylzxmp7ejlg@GaryLaptop>
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-17-glin@suse.com>
 <65d37bd6431cd8b7071cc92b2ff83d551b221745.camel@linux.ibm.com>
 <20240117081317.rw5cfvgg5yf6joz4@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240117081317.rw5cfvgg5yf6joz4@GaryLaptop>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22d;
 envelope-from=glin@suse.com; helo=mail-lj1-x22d.google.com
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

T24gV2VkLCBKYW4gMTcsIDIwMjQgYXQgMDQ6MTM6MTdQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gVHVlLCBKYW4gMTYsIDIwMjQgYXQgMTA6Mzk6NDVBTSAtMDUwMCwgSmFtZXMgQm90dG9t
bGV5IHdyb3RlOgo+ID4gT24gVHVlLCAyMDI0LTAxLTE2IGF0IDE3OjIwICswODAwLCBHYXJ5IExp
biB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+IFsuLi5dCj4gPiA+ICgqMSkgaHR0cHM6Ly93d3cu
aGFuc2VucGFydG5lcnNoaXAuY29tL2RyYWZ0LWJvdHRvbWxleS10cG0yLWtleXMuaHRtbAo+ID4g
PiAoKjIpIGh0dHBzOi8vZ2l0aHViLmNvbS9va2lyY2gvcGNyLW9yYWNsZQo+ID4gCj4gPiBKdXN0
IGEgY3VyaW9zaXR5IHF1ZXN0aW9uLCBidXQgaGF2ZSB5b3UgdGVzdGVkIHRoZSBpbnRlcm9wZXJh
YmlsaXR5IG9mCj4gPiBwY3Itb3JhY2xlIGtleXM/ICBJdCBsb29rcyBsaWtlIHlvdSBnb3QgdGhl
IEFTTiBoZWFkZXIgc3RyYWlnaHQgZnJvbQo+ID4gb3BlbnNzbF90cG0yX2VuZ2luZSwgc28gaXQg
c2hvdWxkIGFsbCBqdXN0IHdvcmssIGJ1dCB2ZXJpZnlpbmcgdGhhdCB0aGUKPiA+IHNlYWwvdW5z
ZWFsIGFuZCBzaWduX3RwbTJfcG9saWN5IGNvbW1hbmRzIGZyb20gb3BlbnNzbF90cG0yX2VuZ2lu
ZToKPiA+IAo+ID4gaHR0cHM6Ly9idWlsZC5vcGVuc3VzZS5vcmcvcGFja2FnZS9zaG93L3NlY3Vy
aXR5OnRscy9vcGVuc3NsX3RwbTJfZW5naW5lCj4gPiAKPiA+IGNhbiBiZSB1c2VkIHRvIGNyZWF0
ZSBzZWFsZWQga2V5cyBmb3IgdGhpcyBjb2RlIHdvdWxkIG5pY2VseSB2ZXJpZnkKPiA+IHRoYXQu
Cj4gPiAKPiBJIGhhdmUgdG8gYWRtaXQgdGhhdCB0aGUgaW50ZXJvcGVyYWJpbGl0eSBpcyBub3Qg
Y29uc2lkZXJlZCBzaW5jZSB0aGUKPiBzZWFsZWQga2V5IGlzIGRlc2lnbmVkIHRvIGJlIG9ubHkg
dmFsaWQgaW4gYSBzaG9ydCB3aW5kb3cgYW5kIGNhcHBlZAo+IGFmdGVyIGxvYWQgbGludXgga2Vy
bmVsLiBIb3dldmVyLCBpdCdkIGJlIG5pY2UgdG8gdmVyaWZ5IHRoZSBmb3JtYXQgd2l0aAo+IG90
aGVyIHByb2dyYW1zIGxpa2Ugb3BlbnNzbF90cG0yX2VuZ2luZS4KPiAKPiBNeSBwbGF5Z3JvdW5k
IG9mIGdydWIyIGlzIGFuIG9wZW5TVVNFIFR1bWJsZXdlZWQgVk0gYW5kCj4gb3BlbnNzbF90cG0y
X2VuZ2luZSBpcyBhdmFpbGFibGUuIFdpbGwgY2hlY2sgaWYgdGhlIGtleSBmaWxlIGZyb20KPiBw
Y3Itb3JhY2xlIHdvcmtzIGZvciBvcGVuc3NsX3RwbTJfZW5naW5lLgo+IApJIGRpZCBxdWljayBj
aGVjaywgYW5kIHRoZSBtYWpvciBkaWZmZXJlbmNlIGJldHdlZW4gcGNyLW9yYWNsZSBhbmQKb3Bl
bnNzbF90cG0yX2VuZ2luZSBpcyB0aGUgYXNzdW1wdGlvbiBvZiBTUksuIHBjci1vcmFjbGUgY2hv
b3NlIFJTQSAyMDQ4Cm9yIGFib3ZlIGZvciB0aGUgU1JLIHRlbXBsYXRlIHdoaWxlIG9wZW5zc2xf
dHBtMl9lbmdpbmUgYXNzdW1lcyBFQ0MgdG8KYmUgdXNlZCBhcyBTUkssIGFuZCBvcGVuc3NsX3Rw
bTJfZW5naW5lIGZhaWxlZCB0byB1bnNlYWwgdGhlIGtleSBmaWxlCmNyZWF0ZWQgYnkgcGNyLW9y
YWNsZS4gQW55d2F5LCBhdCBsZWFzdCAnc2lnbmVkX3RwbTJfcG9saWN5JyBjYW4gbGlzdAp0aGUg
c2lnbmVkIHBvbGljZXMgaW4gdGhlIGtleS4KCkNoZWVycywKCkdhcnkgTGluCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
