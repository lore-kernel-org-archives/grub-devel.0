Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7FC48C5ACA0
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 20:05:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWjEY-0000OP-FG; Thu, 17 Aug 2023 16:04:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWjEW-0000OF-TL
 for grub-devel@gnu.org; Thu, 17 Aug 2023 16:04:40 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWjET-0008Nr-EI
 for grub-devel@gnu.org; Thu, 17 Aug 2023 16:04:40 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2b9c907bc68so2868801fa.2
 for <grub-devel@gnu.org>; Thu, 17 Aug 2023 13:04:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692302675;
 x=1692907475; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=lTAYAF6EtPdTb/DL4C13gIjP5m+seKIERy9cNiYRW4U=;
 b=fpTyncbcv/1sn4vicz9310vhxshxwgY+KUa8cPrjd+gVclIotFd0lbi4ImUa3Nlg3V
 MBz0R4+agqJZSmg3AHlROdyq3MkIe8+Y/LR6yyhdgarL/M5MKy7va5dISGgg30Luvq+C
 mG5jo1KNCMdxi7BmAxNYRSqd3gs4RA7dVNDUx1cmlb6o55Eu6bQ2SoORb9XmLCmikikF
 z3mbJwoqa6WNpefKS0jtOrIEy/THOlkp9UzN6j6CqSD6xnAsG1I0SAQfnvI5OPjmVehE
 EJJBdIHdWdbw5b10lyAVp0hvYEy+85a4YbP+RHH8Sw9btC4Q5+DxLnRHOxpjEYhrsdzW
 kGNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692302675; x=1692907475;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=lTAYAF6EtPdTb/DL4C13gIjP5m+seKIERy9cNiYRW4U=;
 b=F/eE7WoTf2uZdn6rIT5YqcH0eJGCipICuWXk154CXEI8rddeA4zRkCHf3ORK/h9/L2
 f/8R0GsfaFIYMBvxbKVGj1jwVnmGpKziscDqbRfeiug42PVO3/ti0N7AzFy2lX2Uh2l+
 oFURBx8o360fScs7BRQ0ipyPDzrlJJQSP0AeuUdOtu3/7PI9uViaISGoqVPFVtLcPZnp
 HVLKxWoyH8mL7xga5oEFmqFqun+rEZHyVAkBcvgyn9lFt7qMbtL9pFchvwczOhTTO68k
 015Ko6K83E4WrAJ5qzMIQ+nQ8x0Og/j/QItBqZDOgxwy6t6cbcjZEUc/TuUxnmfOjD2U
 BFpg==
X-Gm-Message-State: AOJu0YzmFpuCGG8snzy3dNXwpdlr31GULGi/H+3LIXTrv4HjYeDDJ9DG
 4GC/IQqYwCcbelj1D0UN+naMvA==
X-Google-Smtp-Source: AGHT+IHkZvUr141C//DgobaI/s+P/JSx8YMxgk1Os37bI6+KwA1iA/NJh4NUlYYD4IjR9IC7VZ6JTg==
X-Received: by 2002:a2e:a0c5:0:b0:2b9:d28c:9c1c with SMTP id
 f5-20020a2ea0c5000000b002b9d28c9c1cmr279899ljm.26.1692302674613; 
 Thu, 17 Aug 2023 13:04:34 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 t4-20020a1709064f0400b009920e9a3a73sm163085eju.115.2023.08.17.13.04.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Aug 2023 13:04:34 -0700 (PDT)
Date: Thu, 17 Aug 2023 15:04:20 -0500
From: Glenn Washburn <development@efficientek.com>
To: Mike Gilbert <floppym@gentoo.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Olaf Hering
 <olaf@aepfle.de>
Subject: Re: [PATCH v1] readd build dependency for startup_raw.S
Message-ID: <20230817150420.0175b16a@crass-HP-ZBook-15-G2>
In-Reply-To: <CAJ0EP43XAm8QWJ7278Zu=MKHGkHnBQQVk5BXExSuexwvyoiA0A@mail.gmail.com>
References: <20230816095501.18368-1-olaf@aepfle.de>
 <20230816143343.324debe3@crass-HP-ZBook-15-G2>
 <CAJ0EP43XAm8QWJ7278Zu=MKHGkHnBQQVk5BXExSuexwvyoiA0A@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=development@efficientek.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCAxNiBBdWcgMjAyMyAyMTo0MzoyNSAtMDQwMApNaWtlIEdpbGJlcnQgPGZsb3BweW1A
Z2VudG9vLm9yZz4gd3JvdGU6Cgo+IE9uIFdlZCwgQXVnIDE2LCAyMDIzIGF0IDM6MzPigK9QTSBH
bGVubiBXYXNoYnVybgo+IDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+ID4K
PiA+IEhpIE9sYWYsCj4gPgo+ID4gVGhlcmUncyBhbiBleHRyYSAnZCcgaW4gcmVhZCBpbiB0aGUg
c3ViamVjdCBsaW5lLgo+ID4KPiA+IE9uIFdlZCwgMTYgQXVnIDIwMjMgMTE6NTU6MDEgKzAyMDAK
PiA+IE9sYWYgSGVyaW5nIDxvbGFmQGFlcGZsZS5kZT4gd3JvdGU6Cj4gPgo+ID4gPiBzdGFydHVw
X3Jhdy5TIGluY2x1ZGVzIGEgZ2VuZXJhdGVkIGZpbGUsIGFuZCB1c2VkIHRvIGhhdmUgYSBkZXBl
bmRlbmN5Cj4gPiA+IGluIHRoZSBNYWtlZmlsZSB0byBtYWtlIHN1cmUgdGhlIGdlbmVyYXRlZCBm
aWxlIGV4aXN0cyBwcmlvcgo+ID4gPiBjb21waWxhdGlvbi4gVGhpcyBkZXBlbmRlbmN5IHdhcyBy
ZW1vdmVkLCBhbmQgYXMgYSByZXN1bHQgYnVpbGRpbmcKPiA+ID4gc3RhcnR1cF9yYXcuUyByYW5k
b21seSBmYWlsczoKPiA+ID4KPiA+ID4gLi4vLi4vMjAyMzA4MTRUMTgxMjQ5LjRmZGNiMzM5Yi9n
cnViLWNvcmUvYm9vdC9pMzg2L3BjL3N0YXJ0dXBfcmF3LlM6MTI5OjEwOiBmYXRhbCBlcnJvcjog
cnNfZGVjb2Rlci5oOiBObyBzdWNoIGZpbGUgb3IgZGlyZWN0b3J5Cj4gPiA+ICAgMTI5IHwgI2lu
Y2x1ZGUgPHJzX2RlY29kZXIuaD4KPiA+ID4gICAgICAgfCAgICAgICAgICBefn5+fn5+fn5+fn5+
fgo+ID4gPiBjb21waWxhdGlvbiB0ZXJtaW5hdGVkLgo+ID4gPiBtYWtlOiAqKiogW01ha2VmaWxl
OjM0NjU0Ogo+ID4gPiBib290L2kzODYvcGMvbHptYV9kZWNvbXByZXNzX2ltYWdlLXN0YXJ0dXBf
cmF3Lm9dIEVycm9yIDEKPiA+Cj4gPiBJIGRvbid0IHNlZSB0aGlzIGVycm9yIHdoZW4gYnVpbGRp
bmcgYW55IG9mIHRoZSB0YXJnZXRzIHRoYXQgSSB0ZXN0Lgo+ID4gVGhpcyBpbmNsdWRlcyBpMzg2
LXBjLCB3aGljaCBJJ20gYXNzdW1pbmcgdGhpcyBlcnJvciBjb21lcyBmcm9tIChpZiBub3QKPiA+
IHdoaWNoPykuIEFyZSB5b3UgcnVubmluZyBtYWtlIGlmIC1qTiB3aGVyZSBOID4gMT8gRG9lcyBy
c19kZWNvZGVyLmgKPiA+IGV4aXN0IGluIHRoZSBmYWlsIGJ1aWxkIGRpcmVjdG9yeT8gKGl0cyBh
IGdlbmVyYXRlZCBmaWxlKSBXaGF0IGNvbXBpbGVyCj4gPiBhbmQgdmVyc2lvbiBhcmUgeW91IHVz
aW5nPwo+IAo+IFRoaXMgaXMgYWxtb3N0IGNlcnRhaW5seSBhIHJhY2UgY29uZGl0aW9uIHdpdGgg
cGFyYWxsZWwgbWFrZSBqb2JzLiBJdAo+IG1pZ2h0IGFsc28gYmUgcG9zc2libGUgdG8gdHJpZ2dl
ciBpdCB3aXRoIG1ha2UgLS1zaHVmZmxlIHNvIHRoYXQgdGhlCj4gYnVpbGQgb3JkZXIgb2YgdGFy
Z2V0cyBpcyByYW5kb21pemVkLgoKTG9va3MgbGlrZSBJJ20gb24gdjQuMyBhbmQgdGhpcyB3YXMg
aW50cm9kdWNlZCBpbiB2NC40LiBQZXJoYXBzIHlvdSBjYW4KdGVzdCB0aGlzPyBJdCBjZXJ0YWlu
bHkgZGlkIHNvdW5kIGxpa2UgYSByYWNlIGNvbmRpdGlvbiwgd2hpY2ggaXMgd2h5Ckkgd2FzIGN1
cmlvdXMgYWJvdXQgdGhlIGxldmVsIG9mIHBhcmFsbGVsaXNtIHVzZWQuIEhvd2V2ZXIsIGl0IGFw
cGVhcnMKYXMgdGhvdWdoIHRoZSBkZWZhdWx0IC1qMSB3YXMgdXNlZC4gVGhlIHR3byBtYWNoaW5l
cyBJIHRlc3Qgb24gdXNlIC1qOQphbmQgLWoyNSBhbmQgSSd2ZSBub3Qgc2VlbiB0aGlzIHlldCBp
biB0aGUgaHVuZHJlZHMgb2YgcnVucyBJJ3ZlIGRvbmUuClNvIEknbSBza2VwdGljYWwgb2YgdGhp
cy4gQWxsIG15IHRlc3RpbmcgaXMgZG9uZSBvbmUgRGViaWFuIDExLgoKPiA+IFdoZW4gSSBsb29r
IGF0IHRoZSBjb250ZW50cyBvZgo+ID4gLi9ncnViLWNvcmUvYm9vdC9pMzg2L3BjLy5kZXBzLWNv
cmUvbHptYV9kZWNvbXByZXNzX2ltYWdlLXN0YXJ0dXBfcmF3LlBvCj4gPiBpbiBhIHN1Y2Nlc3Nm
dWwgYnVpbGQgZGlyZWN0b3J5LCBJIHNlZSB0aGF0IEdDQyBmaWd1cmVkIG91dCB0aGF0Cj4gPiBy
c19kZWNvZGVyLmggaXMgYSBkZXBlbmRlbmN5LiBTbyBJJ20gbm90IHNlZWluZyB5ZXQgd2h5IHlv
dXIgYnVpbGQgaXMKPiA+IGZhaWxpbmcsIGJ1dCB0aGUgYmVsb3cgY2hhbmdlICpzaG91bGQqIGJl
IHVubmVjZXNzYXJ5Lgo+IAo+IEkgdGhpbmsgdGhlIC5QbyBmaWxlcyBhcmUgcmVsZXZhbnQgb25s
eSBmb3IgaW5jcmVtZW50YWwgYnVpbGRzIC0tIHRoZXkKPiBsZXQgdGhlIGJ1aWxkIHN5c3RlbSBk
ZXRlY3Qgd2hpY2ggZmlsZXMgbmVlZCB0byBiZSB1cGRhdGVkIHdoZW4KPiBoZWFkZXJzIGFyZSBt
b2RpZmllZC4KPiAKPiBGb3IgYW4gaW5pdGlhbCBjbGVhbiBidWlsZCwgdGhlIC5QbyBmaWxlcyB3
aWxsIG5vdCBleGlzdC4gQW55Cj4gZGVwZW5kZW5jeSBvbiBnZW5lcmF0ZWQgc291cmNlIGZpbGVz
IHdvdWxkIG5lZWQgdG8gYmUgZGVjbGFyZWQKPiBleHBsaWNpdGx5LgoKWWVzLCBJIG5vdyBiZWxp
ZXZlIHlvdSdyZSByaWdodCwgdGhvdWdoIGl0cyBub3QgMTAwJSBjbGVhciB3aHkgdG8gbWUuClRo
ZSAuUG8gZmlsZXMgYXJlIGluY2x1ZGVkIHZpYSB0aGUgaW5jbHVkZSBtYWtlIGRpcmVjdGl2ZSwg
YW5kIHNvIEkKd291bGQgdGhpbmsgbWFrZSBzaG91bGQgZmFpbCBpZiB0aGV5IGRvIG5vdCBleGlz
dC4gQnV0IGl0IGRvZXMgc2VlbQp0cnVlIHRoYXQgdGhlIC5QbyBmaWxlcyBhcmUgb25seSBnZW5l
cmF0ZWQgYWZ0ZXIgY29tcGlsYXRpb24uIFNvCnBlcmhhcHMgdGhlc2UgcnVsZXMgYXJlIGJlaW5n
IGluY2x1ZGVkIGFmdGVyIGNvbXBpbGF0aW9uLCB3aGljaCBpcyB3aHkKYSBjbGVhbiBidWlsZCB3
b3VsZG4ndCBzZWUgdGhlbSBidXQgYWxzbyB3aHkgbWFrZSBkb2Vzbid0IGZhaWxbMV0uCgpXaGF0
IEknbSBzZWVpbmcgaXMgdGhhdCB0aGUgZ2VuZXJhdGVkIGdydWItY29yZS9NYWtlZmlsZSBoYXMK
cnNfZGVjb2Rlci5oIGluIEJVSUxUX1NPVVJDRVMgKHZpYSBzZXZlcmFsIGxldmVscyBvZiB2YXJp
YWJsZQpleHBhbnNpb25zKS4gVGhpcyBzaG91bGQgbWVhbiB0aGF0IHJzX2RlY29kZXIuaCBpcyBn
ZW5lcmF0ZWQgYmVmb3JlIGFueQpzb3VyY2VzIGFyZSBjb21waWxlZFsyXS4gU28gaXQgbG9va3Mg
Z29vZCB0byBtZS4gSSB3b25kZXIgaWYgT2xhZiBoYXMKYW4gb2xkIHZlcnNpb24gb2YgYXV0b21h
a2UgdGhhdCBoYXMgYSBidWcgaW4gaXQ/CgpbMV0gaHR0cHM6Ly93d3cuZ251Lm9yZy9zb2Z0d2Fy
ZS9tYWtlL21hbnVhbC9odG1sX25vZGUvSW5jbHVkZS5odG1sClsyXSBodHRwczovL3d3dy5nbnUu
b3JnL3NvZnR3YXJlL2F1dG9tYWtlL21hbnVhbC9odG1sX25vZGUvU291cmNlcy5odG1sCgo+IAo+
IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
