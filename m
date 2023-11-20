Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98706C2BB3F
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 15:21:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r565U-0007HA-B0; Mon, 20 Nov 2023 10:21:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r565O-0007G9-Jl
 for grub-devel@gnu.org; Mon, 20 Nov 2023 10:21:19 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1r565M-0006CF-F7
 for grub-devel@gnu.org; Mon, 20 Nov 2023 10:21:18 -0500
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 6AB233F66E
 for <grub-devel@gnu.org>; Mon, 20 Nov 2023 15:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700493672;
 bh=Toi6EBxTVODnzXzD6nvHvsS2n/+GKZglVziKjDQIDck=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=OGVoUWFTQESqSN3Nh+67+3TrP8wovGNi1MuG9Eo1iYx1nBG0AqDmBtffTxrU4L1cI
 5h5Acb5dvfklPWQIuV5+B/c7oAPVKgXKTycYlVsSjOq0yC3qBaqX1pPh5oM6hlwxpr
 qIpKDp1jAj1ywSsNJ14yqJZZXoN7muJyyy5C5vXbUqTp81GpqaCC8w1AoLa0YaNqXY
 pQ4VbPNMKxuql5fcio6JBkEpsvg7Ako1y2WI9uVR1/9N8kUz87nwxNQgydm/XLjbK3
 qeUS/84sSeqFgGujvzlWVDkTntGiW6lDrIxAwdEWmaFAJQUXCAibN7g5vg1irYHYxf
 KMs86TN80q+wg==
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-9ffea524a38so49367766b.0
 for <grub-devel@gnu.org>; Mon, 20 Nov 2023 07:21:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700493671; x=1701098471;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Toi6EBxTVODnzXzD6nvHvsS2n/+GKZglVziKjDQIDck=;
 b=URzGzKIcAE9BGxuD9909hXJp9iOP9e7EMWnhd1I7gTIo/+AScUmus2Y7EYY1i7kfTQ
 YxltGBAT6BniZFnOGy+WqZX3gISHQRUK5XD/G+Vju+vNYkBJfz/ldG3ydD33exHl46F5
 ePmaTYBMcl03dwV96iAbMu2Rr2H7C/MwRWOLI8/mIpZLGFnoXVxqdlEoMwF7cfb7COVY
 IyhaEqfy1eo1QqCNUpm9bv+g6nY57iiV0lDz4lJC5sLDW1pWcAYkIAUwG1ebR4+DH/C4
 FRnnNtugHBlQL30WX047oV2Mzd2mCC6Er6eJCXAPJ4Qlq36M8w9MzVQ4kKJfdb53TAse
 L8JQ==
X-Gm-Message-State: AOJu0Yx3lFatWi3+CeoaRjhD3xGSm6Fec+eyNhL1zjnKrNAIUoqpgANG
 fGe+ddxsL5+cTxE1wPEfWmULwE3bjhy0yhn50AwWX3DHu+Fu3v/lNeER4cepTxy3rWoGbp6n9MQ
 k+vEclOizlq6KGxt2xTCmfWxDIku1yl0kmLKi
X-Received: by 2002:a17:906:2ca:b0:9da:a00f:7337 with SMTP id
 10-20020a17090602ca00b009daa00f7337mr6721177ejk.55.1700493671692; 
 Mon, 20 Nov 2023 07:21:11 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHxaTrYe3jrrbpLV82no+fCerKwyaVRtIbJThhB4VFinTiUEX6mWkeBh4kQkXokZ6iVU88BHw==
X-Received: by 2002:a17:906:2ca:b0:9da:a00f:7337 with SMTP id
 10-20020a17090602ca00b009daa00f7337mr6721159ejk.55.1700493671343; 
 Mon, 20 Nov 2023 07:21:11 -0800 (PST)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::ca91])
 by smtp.gmail.com with ESMTPSA id
 cb26-20020a170906a45a00b0099c53c4407dsm3975464ejb.78.2023.11.20.07.21.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 20 Nov 2023 07:21:10 -0800 (PST)
Date: Mon, 20 Nov 2023 16:21:08 +0100
From: Julian Andres Klode <julian.klode@canonical.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efi: Set shim_lock_enabled even if validation is disabled
Message-ID: <20231120152045.gaowxy6maid74ajp@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20230719131600.95029-1-julian.klode@canonical.com>
 <20231031181913.6czdnntn3cehth4m@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231031181913.6czdnntn3cehth4m@tomti.i.net-space.pl>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.035,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgMDc6MTk6MTNQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgSnVsIDE5LCAyMDIzIGF0IDAzOjE2OjAwUE0gKzAyMDAsIEp1bGlhbiBB
bmRyZXMgS2xvZGUgd3JvdGU6Cj4gPiBJZiB2YWxpZGF0aW9uIGhhcyBiZWVuIGRpc2FibGVkIHZp
YSBNb2tTYlN0YXRlLCBzZWN1cmUgYm9vdCBvbiB0aGUKPiA+IGZpcm13YXJlIGlzIHN0aWxsIGVu
YWJsZWQsIGFuZCB0aGUga2VybmVsIGZhaWxzIHRvIGJvb3QuCj4gPgo+ID4gVGhpcyBpcyBhIGJp
dCBoYWNreSwgYmVjYXVzZSBzaGltX2xvY2sgaXMgbm90ICpmdWxseSogZW5hYmxlZCwgYnV0Cj4g
PiBpdCB0cmlnZ2VycyB0aGUgcmlnaHQgY29kZSBwYXRocy4KPiA+Cj4gPiBVbHRpbWF0ZWx5LCBh
bGwgdGhpcyB3aWxsIGJlIHJlc29sdmVkIGJ5IHNoaW0gZ2FpbmluZyBpdCdzIG93biBpbWFnZQo+
ID4gbG9hZGluZyBhbmQgc3RhcnRpbmcgcHJvdG9jb2wsIHNvIHRoaXMgaXMgbW9yZSBhIHRlbXBv
cmFyeSB3b3JrYXJvdW5kLgo+ID4KPiA+IEZpeGVzOiA2NDI1YzEyY2QgKGVmaTogRmFsbGJhY2sg
dG8gbGVnYWN5IG1vZGUgaWYgc2hpbSBpcyBsb2FkZWQgb24geDg2IGFyY2hzKQo+ID4KPiA+IFNp
Z25lZC1vZmYtYnk6IEp1bGlhbiBBbmRyZXMgS2xvZGUgPGp1bGlhbi5rbG9kZUBjYW5vbmljYWwu
Y29tPgo+ID4gLS0tCj4gPiAgZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgfCAxICsKPiA+ICAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2tlcm4vZWZpL3NiLmMgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+ID4gaW5kZXggNjA1NTBh
NmRhLi5lYTE1ZDQ1MTQgMTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+
ID4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKPiA+IEBAIC05NSw2ICs5NSw3IEBAIGdy
dWJfZWZpX2dldF9zZWN1cmVib290ICh2b2lkKQo+ID4gICAgaWYgKCEoYXR0ciAmIEdSVUJfRUZJ
X1ZBUklBQkxFX1JVTlRJTUVfQUNDRVNTKSAmJiAqbW9rc2JzdGF0ZSA9PSAxKQo+ID4gICAgICB7
Cj4gPiAgICAgICAgc2VjdXJlYm9vdCA9IEdSVUJfRUZJX1NFQ1VSRUJPT1RfTU9ERV9ESVNBQkxF
RDsKPiA+ICsgICAgICBzaGltX2xvY2tfZW5hYmxlZCA9IHRydWU7Cj4gCj4gSSBhbSBub3QgaGFw
cHkgd2l0aCB0aGlzIGNoYW5nZSBidXQgSSB1bmRlcnN0YW5kIHdlIG5lZWQgaXQuIFNvLCBJIHdp
bGwKPiBhY2NlcHQgdGhlIGNoYW5nZSBidXQgaXQgaGFzIHRvIGJlIG1hcmtlZCBhcyAiVE9ETyIg
dGhpbmcgaW4gdGhlIGNvbW1lbnQuCj4gQWRkaXRpb25hbGx5LCB0aGUgY29tbWVudCBoYXMgdG8g
ZXhwbGFpbiB3aHkgd2UgbmVlZCBpdC4gUGxlYXNlIGRvIG5vdAo+IGZvcmdldCBDQyBkaXN0cm8g
bWFpbnRhaW5lcnMgYW5kIG90aGVyIGZvbGtzIHdobyBtYXkgYmUgaW50ZXJlc3RlZCBpbgo+IHRo
aXMgY2hhbmdlLiBJZiB5b3UgZG8gdGhhdCB5b3UgY2FuIGFkZCBteSBSQi4KCkkganVzdCBmb3Vu
ZCB0aGlzIGVtYWlsIHRvZGF5IHdoaWxlIGFjdGl2ZWx5IHNlYXJjaGluZyBteSBub3RtdWNoCmZv
ciByZXBsaWVzIHRvIG15IHRocmVhZHMsIGl0IHNvbWVob3cgZ290IGZpbHRlcmVkIG91dCBvZiB0
aGUgaW5ib3guCgpJIGRvIG5vdCBrbm93IHdobyB0byBDQyB0YmguIEkgZG8gbm90IGhhdmUgYSBn
aWFudCBsaXN0IG9mIGdydWIKbWFpbnRhaW5lcnMgZnJvbSBhbGwgZGlzdHJpYnV0aW9uczsgYW5k
IEkgd291bGQgZXhwZWN0IHRoZXknZCBiZQpyZXF1aXJlZCB0byBiZSBzdWJzY3JpYmVkIGhlcmUg
YW55aG93Li4uCgotLSAKZGViaWFuIGRldmVsb3BlciAtIGRlYi5saS9qYWsgfCBqYWstbGludXgu
b3JnIC0gZnJlZSBzb2Z0d2FyZSBkZXYKdWJ1bnR1IGNvcmUgZGV2ZWxvcGVyICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgaSBzcGVhayBkZSwgZW4KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
