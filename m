Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0571ACCFA13
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 17:36:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIVoL-0003wq-Rp; Mon, 10 Nov 2025 12:36:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1vIVOy-00056d-Ij
 for grub-devel@gnu.org; Mon, 10 Nov 2025 12:10:01 -0500
Received: from woodpecker.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1vIVOu-0005wq-Uy
 for grub-devel@gnu.org; Mon, 10 Nov 2025 12:09:59 -0500
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id A580A335C41
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 17:09:46 +0000 (UTC)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-b3d196b7eeeso496121966b.0
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 09:09:46 -0800 (PST)
X-Gm-Message-State: AOJu0YxQ4EZRrxoGdYJc4UbRzEOo4lF2RSRowfYSOWsWA9twcDV2W+k1
 bwoP6KT9Ttyb3e9lqqj6BJcTU1BLVHmb4Jgmk6N/jNgymHx8zFi2hpblSZ3gVfcYTwSStiAp2Qk
 GUxAHsTX4+lYPKIVHM6m27VZTp1VzUwQ=
X-Google-Smtp-Source: AGHT+IHLY6JM5tb6dlnnsaVFXsQHMH976WzzJnKk9EPw+Dr/7oyOUUoNpn7luHEZsAnBiFVtB0ypdijHElGDvane/lU=
X-Received: by 2002:a17:907:7f27:b0:b4f:e12e:aa24 with SMTP id
 a640c23a62f3a-b72e02d6ec1mr815188366b.22.1762794583920; Mon, 10 Nov 2025
 09:09:43 -0800 (PST)
MIME-Version: 1.0
References: <20251110030448.3826278-1-development@efficientek.com>
 <20251109210823.76982257@crass-HP-ZBook-15-G2>
In-Reply-To: <20251109210823.76982257@crass-HP-ZBook-15-G2>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 10 Nov 2025 12:09:32 -0500
X-Gmail-Original-Message-ID: <CAJ0EP42h01T6GeK5wchaRJQ5A5oFQ0DnCzFnNjMfrCnZmyoFJw@mail.gmail.com>
X-Gm-Features: AWmQ_bn7ydqkKYCH-gW1D7FgMPpBt4NYDQEeHwAgbyEw4ABjeBBzy0cKylntJ4M
Message-ID: <CAJ0EP42h01T6GeK5wchaRJQ5A5oFQ0DnCzFnNjMfrCnZmyoFJw@mail.gmail.com>
Subject: Re: [PATCH] bootstrap: Run linguas.sh in bootstrap epilogue
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 10 Nov 2025 12:33:49 -0500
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBOb3YgOSwgMjAyNSBhdCAxMDowOOKAr1BNIEdsZW5uIFdhc2hidXJuCjxkZXZlbG9w
bWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+Cj4gRGFuaWVsLAo+Cj4gVGhlc2UgcGF0Y2hl
cyB3ZXJlIG5vdCBtZWFudCB0byBiZSB0aHJlYWRlZC4gTGV0IG1lIGtub3cgaWYgeW91J2QgbGlr
ZQo+IG1lIHRvIHJlc2VuZCB0aGVtIHNvIHRoZXkgYXJlIG5vdCB0aHJlYWRlZC4KPgo+IEdsZW5u
Cj4KPiBPbiBTdW4sICA5IE5vdiAyMDI1IDIxOjA0OjQ2IC0wNjAwCj4gR2xlbm4gV2FzaGJ1cm4g
PGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4gd3JvdGU6Cj4KPiA+IEhlcmV0b2ZvcmUsIGxp
bmd1YXMuc2ggaGFkIHRvIGJlIHJ1biBieSB0aGUgdXNlciBhbmQgYSBjb21tb24gbWlzdGFrZQo+
ID4gbWFkZSB3aGVuIGJ1aWxkaW5nIEdSVUIgd2FzIHRvIG5vdCBydW4gdGhlIGNvbW1hbmQuIEJ5
IGFkZGluZyBpdCB0bwo+ID4gdGhlIGJvb3RzdHJhcCBlcGlsb2d1ZSBpdCB3aWxsIGdldCBydW4g
YXQgdGhlIGVuZCBvZiB0aGUgYm9vdHN0cmFwCj4gPiBzY3JpcHQuIFRoZSB1c2VyIG5vIGxvbmdl
ciBuZWVkcyB0byByZW1lbWJlciB0byBydW4gaXQuCj4gPgo+ID4gVXBkYXRlIElOU1RBTEwgZmls
ZSB0byByZWZsZWN0IHRoYXQgaXQgaXMgbm8gbG9uZ2VyIG5lY2Vzc2FyeSB0byBydW4KPiA+IGxp
bmd1YXMuc2guIEFsc28sIGZpeCBhIGxpc3QgbnVtYmVyaW5nIGVycm9yLgo+ID4KPiA+IEZpeGVz
OiA5ZjczZWJkNDliZSAoKiBJTlNUQUxMOiBEb2N1bWVudCBsaW5ndWFzLnNoLikKPiA+IFNpZ25l
ZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4g
PiAtLS0KPiA+ICBJTlNUQUxMICAgICAgICB8IDE3ICsrKysrKystLS0tLS0tLS0tCj4gPiAgYm9v
dHN0cmFwLmNvbmYgfCAgNCArKysrCj4gPiAgMiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25z
KCspLCAxMCBkZWxldGlvbnMoLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvSU5TVEFMTCBiL0lOU1RB
TEwKPiA+IGluZGV4IDcyNDU4NGM1NzVlMi4uMmI0MGNjNTkyMjdiIDEwMDY0NAo+ID4gLS0tIGEv
SU5TVEFMTAo+ID4gKysrIGIvSU5TVEFMTAo+ID4gQEAgLTEzNiwxNSArMTM2LDEyIEBAIFRoZSBz
aW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6Cj4gPgo+ID4gICAgMS4gYGNk
JyB0byB0aGUgZGlyZWN0b3J5IGNvbnRhaW5pbmcgdGhlIHBhY2thZ2UncyBzb3VyY2UgY29kZS4K
PiA+Cj4gPiAtICAyLiBTa2lwIHRoaXMgYW5kIGZvbGxvd2luZyBzdGVwIGlmIHlvdSB1c2UgcmVs
ZWFzZSB0YXJiYWxsIGFuZCBwcm9jZWVkIHRvCj4gPiAtICAgICBzdGVwIDQuIElmIHlvdSB3YW50
IHRyYW5zbGF0aW9ucyB0eXBlIGAuL2xpbmd1YXMuc2gnLgo+ID4gLQo+ID4gLSAgMy4gVHlwZSBg
Li9ib290c3RyYXAnLgo+ID4gKyAgMi4gVHlwZSBgLi9ib290c3RyYXAnLgo+ID4KPiA+ICAgICAg
IFRoZSBhdXRvZ2VuLnNoIChjYWxsZWQgYnkgYm9vdHN0cmFwKSB1c2VzIHB5dGhvbi4gQnkgZGVm
YXVsdCBhdXRvZGV0ZWN0Cj4gPiAgICAgICBpdCwgYnV0IGl0IGNhbiBiZSBvdmVycmlkZGVuIGJ5
IHNldHRpbmcgdGhlIFBZVEhPTiB2YXJpYWJsZS4KPiA+Cj4gPiAtICA0LiBUeXBlIGAuL2NvbmZp
Z3VyZScgdG8gY29uZmlndXJlIHRoZSBwYWNrYWdlIGZvciB5b3VyIHN5c3RlbS4KPiA+ICsgIDMu
IFR5cGUgYC4vY29uZmlndXJlJyB0byBjb25maWd1cmUgdGhlIHBhY2thZ2UgZm9yIHlvdXIgc3lz
dGVtLgo+ID4gICAgICAgSWYgeW91J3JlIHVzaW5nIGBjc2gnIG9uIGFuIG9sZCB2ZXJzaW9uIG9m
IFN5c3RlbSBWLCB5b3UgbWlnaHQKPiA+ICAgICAgIG5lZWQgdG8gdHlwZSBgc2ggLi9jb25maWd1
cmUnIGluc3RlYWQgdG8gcHJldmVudCBgY3NoJyBmcm9tIHRyeWluZwo+ID4gICAgICAgdG8gZXhl
Y3V0ZSBgY29uZmlndXJlJyBpdHNlbGYuCj4gPiBAQCAtMTUyLDE5ICsxNDksMTkgQEAgVGhlIHNp
bXBsZXN0IHdheSB0byBjb21waWxlIHRoaXMgcGFja2FnZSBpczoKPiA+ICAgICAgIFJ1bm5pbmcg
YGNvbmZpZ3VyZScgdGFrZXMgYXdoaWxlLiAgV2hpbGUgcnVubmluZywgaXQgcHJpbnRzIHNvbWUK
PiA+ICAgICAgIG1lc3NhZ2VzIHRlbGxpbmcgd2hpY2ggZmVhdHVyZXMgaXQgaXMgY2hlY2tpbmcg
Zm9yLgo+ID4KPiA+IC0gIDYuIFR5cGUgYG1ha2UnIHRvIGNvbXBpbGUgdGhlIHBhY2thZ2UuCj4g
PiArICA0LiBUeXBlIGBtYWtlJyB0byBjb21waWxlIHRoZSBwYWNrYWdlLgo+ID4KPiA+IC0gIDcu
IE9wdGlvbmFsbHksIHR5cGUgYG1ha2UgY2hlY2snIHRvIHJ1biBhbnkgc2VsZi10ZXN0cyB0aGF0
IGNvbWUgd2l0aAo+ID4gKyAgNS4gT3B0aW9uYWxseSwgdHlwZSBgbWFrZSBjaGVjaycgdG8gcnVu
IGFueSBzZWxmLXRlc3RzIHRoYXQgY29tZSB3aXRoCj4gPiAgICAgICB0aGUgcGFja2FnZS4gTm90
ZSB0aGF0IG1hbnkgb2YgdGhlIHRlc3RzIHJlcXVpcmUgcm9vdCBwcml2aWxlZ2VzIGluCj4gPiAg
ICAgICBvcmRlciB0byBydW4uCj4gPgo+ID4gLSAgOC4gVHlwZSBgbWFrZSBpbnN0YWxsJyB0byBp
bnN0YWxsIHRoZSBwcm9ncmFtcyBhbmQgYW55IGRhdGEgZmlsZXMgYW5kCj4gPiArICA2LiBUeXBl
IGBtYWtlIGluc3RhbGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBhbnkgZGF0YSBmaWxl
cyBhbmQKPiA+ICAgICAgIGRvY3VtZW50YXRpb24uCj4gPgo+ID4gLSAgOS4gVHlwZSBgbWFrZSBo
dG1sJyBvciBgbWFrZSBwZGYnIHRvIGdlbmVyYXRlIHRoZSBodG1sIG9yIHBkZgo+ID4gKyAgNy4g
VHlwZSBgbWFrZSBodG1sJyBvciBgbWFrZSBwZGYnIHRvIGdlbmVyYXRlIHRoZSBodG1sIG9yIHBk
Zgo+ID4gICAgICAgZG9jdW1lbnRhdGlvbi4gIE5vdGUsIHRoZXNlIGFyZSBub3QgYnVpbHQgYnkg
ZGVmYXVsdC4KPiA+Cj4gPiAtIDEwLiBZb3UgY2FuIHJlbW92ZSB0aGUgcHJvZ3JhbSBiaW5hcmll
cyBhbmQgb2JqZWN0IGZpbGVzIGZyb20gdGhlCj4gPiArICA4LiBZb3UgY2FuIHJlbW92ZSB0aGUg
cHJvZ3JhbSBiaW5hcmllcyBhbmQgb2JqZWN0IGZpbGVzIGZyb20gdGhlCj4gPiAgICAgICBzb3Vy
Y2UgY29kZSBkaXJlY3RvcnkgYnkgdHlwaW5nIGBtYWtlIGNsZWFuJy4gIFRvIGFsc28gcmVtb3Zl
IHRoZQo+ID4gICAgICAgZmlsZXMgdGhhdCBgY29uZmlndXJlJyBjcmVhdGVkIChzbyB5b3UgY2Fu
IGNvbXBpbGUgdGhlIHBhY2thZ2UgZm9yCj4gPiAgICAgICBhIGRpZmZlcmVudCBraW5kIG9mIGNv
bXB1dGVyKSwgdHlwZSBgbWFrZSBkaXN0Y2xlYW4nLiAgVGhlcmUgaXMKPiA+IGRpZmYgLS1naXQg
YS9ib290c3RyYXAuY29uZiBiL2Jvb3RzdHJhcC5jb25mCj4gPiBpbmRleCA3YTc4MTNkMjgyNTQu
LmM4NTkwNWQzNWMyMCAxMDA2NDQKPiA+IC0tLSBhL2Jvb3RzdHJhcC5jb25mCj4gPiArKysgYi9i
b290c3RyYXAuY29uZgo+ID4gQEAgLTEwMCw0ICsxMDAsOCBAQCBib290c3RyYXBfcG9zdF9pbXBv
cnRfaG9vayAoKSB7Cj4gPgo+ID4gIGJvb3RzdHJhcF9lcGlsb2d1ZSAoKSB7Cj4gPiAgICBtdiBJ
TlNUQUxMLmdydWIgSU5TVEFMTAo+ID4gKwo+ID4gKyAgIyBVcGRhdGUgdHJhbnNsYXRpb24gZmls
ZXMgYW5kIGNyZWF0ZSBMSU5HVUFTIGZpbGUgdXNlZCB0byBkZXRlcm1pbmUKPiA+ICsgICMgdGhl
IHNldCBvZiBsYW5ndWFnZXMgdXNlZCB0byB0cmFuc2xhdGUuCj4gPiArICAuL2xpbmd1YXMuc2gK
PiA+ICB9CgpDb3VsZCB5b3UgYWRkIHNvbWUgd2F5IHRvIGRpc2FibGUgY2FsbGluZyBsaW5ndWFz
LnNoLCBvciBzb21lIHdheSB0bwpkaXNhYmxlIHRoZSByc3luYyBjYWxsPwoKSW4gdGhlIGdydWIt
OTk5OSBwYWNrYWdlIGZvciBHZW50b28gTGludXgsIHdlIGNhbGwgYm9vdHN0cmFwIGluIGEKY29u
dGV4dCB3aGljaCBkb2VzIG5vdCBwZXJtaXQgbmV0d29yayBhY2Nlc3MuIFdlIHByZS1mZXRjaCBn
bnVsaWIgaW4KYW4gZWFybGllciBwaGFzZSBvZiB0aGUgYnVpbGQgcHJvY2Vzcy4KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
