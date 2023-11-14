Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9F4FCC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 14 Nov 2023 03:18:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2jwQ-0004WL-Ei; Mon, 13 Nov 2023 22:18:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1r2jwL-0004Vw-2Q
 for grub-devel@gnu.org; Mon, 13 Nov 2023 22:18:13 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1r2jwH-0003F7-6f
 for grub-devel@gnu.org; Mon, 13 Nov 2023 22:18:12 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-32dcd3e5f3fso3150365f8f.1
 for <grub-devel@gnu.org>; Mon, 13 Nov 2023 19:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1699931885;
 x=1700536685; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=/mwdJ4Xq0zaRXVegnERp9LD2yapBacROKcpDud9Ls4k=;
 b=1Rsji5AWn+BQTHmbbD+94zgRI9J+mW0oZWIPw0R0sSL2IIap5jUzCbW6zIZR65HtN0
 cDk5HoQgBYCm8WzplJrwP+GsOmSCfd14kxVWwIjjIVydsubNfMG1clpudWvNdgIelRuP
 9/QhXJr2BAVnbM6HuVWn79ZH5m1IvZL3zuKGvRUhirS74Bdqfy9FS37KsfwIPfm2Ero0
 fMjs5JyZwE8BNkFVKxV2vt3o90R7JDSdd88LVAdQFfgpg1Nk9zojEN/S0HYLZabaitly
 YWpsSoh6Qr9MHDDeiZktt7As1VcFg587N6xCJs3SYwnyYMjRaD/Dqse1zl6s1uDzMgR7
 QbkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1699931885; x=1700536685;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/mwdJ4Xq0zaRXVegnERp9LD2yapBacROKcpDud9Ls4k=;
 b=b6abFV3nNwwaW+LJpfbXIduo7+Y0ZA4A/QMdo5tdJvorvUzZIpuBoloPY4TZzs1+3o
 G18qlTSO/hrJXWjXNz4Tq1/nTCfpiAElzU1nx2NrejQCuE3BHzYt101WQJdvrjHEWgyZ
 QPUkuzQf0WZEHvrManyxenFxi93GSIsU1coAfucarmvsPrdRy1awTfYWpX77WEK4/mQB
 KxBX2CxmpbEVvoO95EBcbN6WB9TeQ1yD914pVfLCvyG4uw9p2PiBPKU8khQHgupfqvII
 4yeQY8/9vn/6ozoX15G8rJ19k9yyTzz6QslMn9UOb2W04dECF/SceKsg6PvabIw44lms
 +igg==
X-Gm-Message-State: AOJu0YxjAsFmkg4pkZy5Rt6rYnC9J3gRJslEyNcTeYTukH1zHJQlAw0a
 uJ76RH0GO571KpGCDax7dLi9yg==
X-Google-Smtp-Source: AGHT+IE5jsKaXj5EC7OZTHJjDmVTo8LZ4PeXyoisu/MNfvu1A8WbEYAuSnFoLyignqPtm+0XwnNBlw==
X-Received: by 2002:a5d:4445:0:b0:32d:a3ee:6f73 with SMTP id
 x5-20020a5d4445000000b0032da3ee6f73mr5250783wrr.42.1699931885550; 
 Mon, 13 Nov 2023 19:18:05 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 e16-20020adfa450000000b0032d8034724esm6651884wra.94.2023.11.13.19.18.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Nov 2023 19:18:05 -0800 (PST)
Date: Mon, 13 Nov 2023 21:17:48 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, Chris Coulson
 <chris.coulson@canonical.com>, The development of GNU GRUB
 <grub-devel@gnu.org>
Subject: Re: [PATCH] efi: Initialize canary to non-zero value
Message-ID: <20231113211748.0ca1369b@crass-HP-ZBook-15-G2>
In-Reply-To: <20231113161850.ua3m7friwwujv2kl@tomti.i.net-space.pl>
References: <20231112032342.2889770-1-development@efficientek.com>
 <cd0c4bfb-314d-4d6c-a342-1eed700a15a1@gmx.de>
 <20231113161850.ua3m7friwwujv2kl@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=development@efficientek.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCAxMyBOb3YgMjAyMyAxNzoxODo1MCArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBTdW4sIE5vdiAxMiwgMjAyMyBhdCAwODoyMjo0MkFN
ICswMTAwLCBIZWlucmljaCBTY2h1Y2hhcmR0IHdyb3RlOgo+ID4gT24gMTEvMTIvMjMgMDQ6MjMs
IEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+ID4gPiBUaGUgY2FuYXJ5LCBfX3N0YWNrX2Noa19ndWFy
ZCwgaXMgaW4gdGhlIEJTUyBhbmQgc28gd2lsbCBnZXQgaW5pdGlhbGl6ZWQgdG8KPiA+ID4gemVy
byBpZiBpdCBpcyBub3QgZXhwbGljaXRseSBpbml0aWFsaXplZC4gSWYgdGhlIFVFRkkgZmlybXdh
cmUgZG9lcyBub3QKPiA+ID4gc3VwcG9ydCB0aGUgUk5HIHByb3RvY29sLCB0aGVuIHRoZSBjYW5h
cnkgd2lsbCBub3QgYmUgcmFuZG9taXplZCBhbmQgd2lsbAo+ID4gPiBiZSB1c2VkIGFzIHplcm8u
IFRoaXMgc2VlbXMgbGlrZSBhIHBvc3NpYmx5IGVhc2llciB2YWx1ZSB0byB3cml0ZSBieSBhbgo+
ID4gPiBhdHRhY2tlci4gSW5pdGlhbGl6ZSBjYW5hcnkgdG8gc3RhdGljIHJhbmRvbSBieXRlcywg
c28gdGhhdCBpdCBpcyBzdGlsbAo+ID4gPiByYW5kb20gd2hlbiB0aGVyZSBpcyBub3QgUk5HIHBy
b3RvY29sLgoKVWdoLiBzL25vdC9uby8KCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IEdsZW5u
IFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gPgo+ID4gUmV2aWV3ZWQt
Ynk6IEhlaW5yaWNoIFNjaHVjaGFyZHQgPHh5cHJvbi5nbHBrQGdteC5kZT4KPiAKPiBSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiAKPiA+ID4gLS0t
Cj4gPiA+ICAgZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyB8IDIgKy0KPiA+ID4gICAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPiA+ID4KPiA+ID4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9lZmkvaW5p
dC5jCj4gPiA+IGluZGV4IDBlMjhiZWExN2E3Ni4uYjg1ZDk4Y2E0N2ZkIDEwMDY0NAo+ID4gPiAt
LS0gYS9ncnViLWNvcmUva2Vybi9lZmkvaW5pdC5jCj4gPiA+ICsrKyBiL2dydWItY29yZS9rZXJu
L2VmaS9pbml0LmMKPiA+ID4gQEAgLTQxLDcgKzQxLDcgQEAgc3RhdGljIGdydWJfZ3VpZF90IHJu
Z19wcm90b2NvbF9ndWlkID0gR1JVQl9FRklfUk5HX1BST1RPQ09MX0dVSUQ7Cj4gPiA+Cj4gPiA+
ICAgc3RhdGljIGdydWJfZWZpX3VpbnQ4X3Qgc3RhY2tfY2hrX2d1YXJkX2J1ZlszMl07Cj4gPiA+
Cj4gPiA+IC1ncnViX2FkZHJfdCBfX3N0YWNrX2Noa19ndWFyZDsKPiA+ID4gK2dydWJfYWRkcl90
IF9fc3RhY2tfY2hrX2d1YXJkID0gKGdydWJfYWRkcl90KSAweDkyZjJiN2UyZjE5M2IyNWM7CgpK
dXN0IG5vdyByZWZsZWN0aW5nIG9uIHRoaXMgSSBoYWQgdGhlIGlkZWEgdGhhdCBwZXJoYXBzIGV2
ZW4gYmV0dGVyIGlzCnRvIGhhdmUgdGhpcyByYW5kb21seSBnZW5lcmF0ZWQgYXQgYnVpbGQgdGlt
ZSBhbmQgaW5zZXJ0ZWQgYXMgYW4KYXV0b2NvbmYgdmFyaWFibGUuIFRoZW4gZXZlcnkgYnVpbGQg
d291bGQgaGF2ZSBhIGRpZmZlcmVudCBjYW5hcnkuCkkgdGhpbmsgSSdsbCBzZW5kIGEgcGF0Y2gg
Zm9yIHRoaXMgc29vbi4KCj4gCj4gSSB3b3VsZCBhZGQgbGFzdCBzZW50ZW5jZSBmcm9tIHRoZSBj
b21taXQgbWVzc2FnZSBiZWZvcmUgdGhpcyBsaW5lLgo+IEkgY2FuIGRvIGl0IGZvciB5b3UgYmVm
b3JlIHB1c2guLi4KClN1cmUuIEFuZCBwbGVhc2UgcmVtb3ZlIHRoZSAndCcgbWVudGlvbmVkIGFi
b3ZlIGluIHRoZSBjb21taXQgbWVzc2FnZS4KCkdsZW5uCgo+IAo+ID4gPgo+ID4gPiAgIHZvaWQg
X19hdHRyaWJ1dGVfXyAoKG5vcmV0dXJuKSkKPiA+ID4gICBfX3N0YWNrX2Noa19mYWlsICh2b2lk
KQo+IAo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
