Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE5D0EEAA6E
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 20:00:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgsV2-0002Xn-QY; Thu, 14 Sep 2023 15:59:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qgsUv-0002Wc-UR
 for grub-devel@gnu.org; Thu, 14 Sep 2023 15:59:34 -0400
Received: from mail-ua1-x932.google.com ([2607:f8b0:4864:20::932])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qgsUk-0000Ds-Th
 for grub-devel@gnu.org; Thu, 14 Sep 2023 15:59:33 -0400
Received: by mail-ua1-x932.google.com with SMTP id
 a1e0cc1a2514c-7a0254de2fdso478731241.1
 for <grub-devel@gnu.org>; Thu, 14 Sep 2023 12:59:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1694721555;
 x=1695326355; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Vc4bIKAYOdGn8PD3TgdRBel4LxbXU5bdsUCJxD2VHpE=;
 b=NRQIRM2UN0VXP7CZDcBacJomvbPu+C4cJQ6ZqgqFm1QHrjL9Eg57Dh03nANkFVPZVU
 tw2d9ku5KulpTl19dVAhpiTcCwKG5veaetvqXifhQ8gJHa0PFP8juBbf6pceHV4URrk+
 vxW5nPnE6mbk/CYIbSkPZ+cyMZofnjXqapnHLDjPkO3OKrXY1ORWHC0EE59aFHeQg5Xn
 sMAbowaqmtAqVlOOmWB/fCFmfFpMdOV1mXlFgu/8U397eID9FYgcw3eayfr1+IhcfYvE
 HllaC/mMGqBF5Xf88GaB253+lV6lp8ibTF5LKabUp6XyXFWBN+gw03BKz4m63Wy2drBj
 7aVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694721555; x=1695326355;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Vc4bIKAYOdGn8PD3TgdRBel4LxbXU5bdsUCJxD2VHpE=;
 b=TcJz6AHNvaiLatQ6N3mHO5p361bY60p6FCGyQnpGShPbxNPUJekULqOSNWti0CYviN
 LTvO3MnJL4htiicUsW0Ezk7h9HCb9cpDSCSFo0eOPv2bbd4FabsLoHwjjPEIBAQU4SuY
 kaitSnNlg7unTRou4vZpv7ZrfqgplDU5zPO4zFwlekHdPHFREfdjXzGnp6RfQeqApeP1
 oNz0d70OrNrp2k5vboyyDD4VLgJhqB4Vu08txNtOn5tqNgi4uuOKYWf+lexaLl/s6Piu
 1vH8m31Eg+KlfKPh+q41SxSs5Fen3j98tKYl1VmCvub9A2lj38LCtNVWmJh6H42aydZA
 4qxw==
X-Gm-Message-State: AOJu0YxoKKKkRoPjkZbN25aeB8Dy2NKAWuvPHFDHHnWQm/sJp+KqGFIn
 Rx6zCZoichTDxf2OOlKdmOXsIg==
X-Google-Smtp-Source: AGHT+IHFp4Ll118tUJDSuWSHBDHSeap6A4EtCcDqgtipH2J3NdeGZubBJ7fTzGj5qxJYCRhGUColpw==
X-Received: by 2002:a1f:4f04:0:b0:490:100:abc with SMTP id
 d4-20020a1f4f04000000b0049001000abcmr6103500vkb.5.1694721555520; 
 Thu, 14 Sep 2023 12:59:15 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 n8-20020ac5c248000000b0048fc30bf520sm348582vkk.10.2023.09.14.12.59.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Sep 2023 12:59:15 -0700 (PDT)
Date: Thu, 14 Sep 2023 14:59:04 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
Subject: Re: [RFC PATCH] configure: Enable -fno-omit-frame-pointer for
 backtrace module
Message-ID: <20230914145904.6729cf63@crass-HP-ZBook-15-G2>
In-Reply-To: <20230914150408.5udza5sz64dim5gs@tomti.i.net-space.pl>
References: <20230811222225.1647858-1-development@efficientek.com>
 <CAEaD8JMCc0Kjg0Xgs40DJhrBNfeoAOMK+CaQfkdgp5jg=TYy8w@mail.gmail.com>
 <20230814004733.3bc877f5@crass-HP-ZBook-15-G2>
 <20230914150408.5udza5sz64dim5gs@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::932;
 envelope-from=development@efficientek.com; helo=mail-ua1-x932.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gVGh1LCAxNCBTZXAgMjAyMyAxNzowNDowOCArMDIwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBNb24sIEF1ZyAxNCwgMjAyMyBhdCAxMjo0NzozM0FN
IC0wNTAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IE9uIFNhdCwgMTIgQXVnIDIwMjMgMDE6
NTc6NDIgKzAyMDAKPiA+ICJWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyIgPHBoY29kZXJA
Z21haWwuY29tPiB3cm90ZToKPiA+Cj4gPiA+IExlIHNhbS4gMTIgYW/Du3QgMjAyMywgMDA6MjIs
IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+IGEKPiA+ID4gw6lj
cml0IDoKPiA+ID4KPiA+ID4gPiBUaGUgYmFja3RyYWNlIG1vZHVsZSBpcyB3cml0dGVuIGFzc3Vt
aW5nIHRoYXQgdGhlIGZyYW1lIHBvaW50ZXIgaXMgaW4gJWVicC4KPiA+ID4gPiBCeSBkZWZhdWx0
LCAtT3Mgb3B0aW1pemF0aW9uIGxldmVsIGlzIHVzZWQsIHdoaWNoIGVuYWJsZXMgdGhlIGdjYyBv
cHRpb24KPiA+ID4gPiAtZm9taXQtZnJhbWUtcG9pbnRlci4gVGhpcyBicmVhayB0aGUgYmFja3Ry
YWNlIGZ1bmN0aW9uYWxpdHkuIEVuYWJsaW5nCj4gPiA+ID4gdGhpcyBtYXkgY2F1c2UgYW4gdW5u
b3RpY2VhYmxlIHBlcmZvcm1hbmNlIGNvc3QgYW5kIHZpcnR1YWxseSBubyBzaXplCj4gPiA+ID4g
aW5jcmVhc2UuCj4gPiA+ID4KPiA+ID4gRG8geW91IGhhdmUgbnVtYmVycyBvbiBjb3JlLmltZyBz
aXplIG9uIGkzODYtcGM/Cj4gPgo+ID4gTm8sIEkgZG9uJ3QgYmVjYXVzZSBJJ20gbm90IHJlYWxs
eSB1c2luZyBpMzg2LXBjLiBIb3dldmVyLCBkbyB0aGVzZSBudW1iZXJzIHdvcmsKPiA+IGZvciB5
b3UgaW5zdGVhZD8gT3IgYXJlIHlvdSB3YW50aW5nIHRvIHNlZSBpZiB0aGUgY29yZS5pbWcgZ2V0
cyB0b28gbGFyZ2U/Cj4gPgo+ID4gPT09PSBXaXRoIGZyYW1lIHBvaW50ZXIKPiA+ICQgZHUgLWJj
IGdydWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjLyoubW9kIHwgdGFpbCAtbiAxCj4gPiAxOTMy
ODUyIHRvdGFsCj4gPiAkIGR1IC1iYyBncnViLWkzODYtcGMvbGliL2dydWIvaTM4Ni1wYy9rZXJu
ZWwuaW1nCj4gPiAzNDY3MiAgIGdydWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjL2tlcm5lbC5p
bWcKPiA+IDQzMTUyICAgdG90YWwKPiA+Cj4gPiA9PT09IE5vIGZyYW1lIHBvaW50ZXIKPiA+ICQg
ZHUgLWJjIGdydWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjLyoubW9kIHwgdGFpbCAtbiAxCj4g
PiAxOTIzMjM2IHRvdGFsCj4gPiAkIGR1IC1iYyBncnViLWkzODYtcGMvbGliL2dydWIvaTM4Ni1w
Yy9rZXJuZWwuaW1nCj4gPiAzNDUxMiAgIGdydWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjL2tl
cm5lbC5pbWcKPiAKPiBJIHdvdWxkIG5vdCBib3RoZXIgbXVjaCBoZXJlIGJlY2F1c2Ugd2UgZG8g
bm90IHN1cHBvcnQgc21hbGwgTUJSIGdhcHMgZm9yCj4gcXVpdGUgbG9uZyB0aW1lLiBTbywgUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCj4gCj4g
VGhvdWdoLi4uCj4gCj4gPiBHbGVubgo+ID4KPiA+ID4gPgo+ID4gPiA+IFNpZ25lZC1vZmYtYnk6
IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gPiA+ID4gLS0t
Cj4gPiA+ID4gVGhlIGJhY2t0cmFjZSBjb21tYW5kIG9uIHg4Nl82NCBhbmQgcHJvYmFibHkgaTM4
NiBpcyBicm9rZW4gZHVlIHRvIHRoZQo+ID4gPiA+IGFib3ZlIHJhdGlvbmFsZS4gSSd2ZSBub3Qg
dmVyaWZpZWQsIGJ1dCBwcmVzdW1hYmx5IHRoZSBiYWNrdHJhY2UgdGhhdCB1c2VkCj4gPiA+ID4g
dG8gYmUgcHJpbnRlZCBmb3IgYW4gdW5oYW5kbGVkIENQVSBleGNlcHRpb24gaXMgYWxzbyBicm9r
ZW4uIERvIGFueSBkaXN0cm9zCj4gPiA+ID4gaGFuZGxlIHRoaXM/Cj4gPiA+ID4KPiA+ID4gPiBD
b25zaWRlcmluZyB0aGF0ICh0byBteSBrbm93bGVkZ2UpIG5vIG9uZSBoYXMgY29tcGxhaW5lZCBh
Ym91dCB0aGlzIGluIHRoZQo+ID4gPiA+IG92ZXIgMTMgeWVhcnMgdGhhdCAtT3MgaGFzIGJlZW4g
dXNlZCwgaGFzIHRoaXMgY29kZSBhY3R1YWxseSBiZWVuIHVzZWZ1bD8KPiA+ID4gPiBJcyBpdCB3
b3J0aCBkaXNhYmxpbmcgLWZvbWl0LWZyYW1lLXBvaW50ZXI/IFRob3VnaCwgSSBkb24ndCBzZWUg
bXVjaAo+ID4gPiA+IGRvd25zaWRlCj4gPiA+ID4gcmlnaHQgbm93IGluIGRpc2FibGluZyBpdC4g
QWx0ZXJuYXRpdmVseSwgd2UgY291bGQgZGlzYWJsZS9yZW1vdmUgdGhlCj4gPiA+ID4gYmFja3Ry
YWNlIGNvZGUuIEkgdGhpbmsgaXQgd291bGQgYmUgbmljZSB0byBrZWVwIGl0IGFuZCBoYXZlIGl0
IHdvcmtpbmcuCj4gPiA+ID4KPiA+ID4gPiBOb3dhZGF5cywgcHJlc3VtYWJseSBRRU1VIG1ha2Vz
IHRoZSBHREIgc3R1YiByYXJlbHkgdXNlZCBhcyBJIGltYWdpbmUgbW9zdAo+ID4gPiA+IGFyZSBk
ZXZlbG9waW5nIGluIGEgdmlydWFsIG1hY2hpbmUuIEFsc28sIHRoZSBHREIgc3R1YiBkb2VzIG5v
dCB3b3JrIGluCj4gPiA+ID4gVUVGSQo+ID4gPiA+IHNvIGlmIGFueW9uZSBpcyB1c2luZyBpdCBv
biByZWFsIGhhcmR3YXJlLCB0aGV5IGFyZSBkb2luZyBzbyBvbiBwcmV0dHkgb2xkCj4gPiA+ID4g
bWFjaGluZXMuIFRoZSBsYWNrIG9mIGEgR0RCIHN0dWIgZG9lcyBub3Qgc2VlbSB0byBiZSBhIHBh
aW4gcG9pbnQgYmVjYXVzZQo+ID4gPiA+IG5vIG9uZSBoYXMgZ290IGl0IHdvcmtpbmcgb24gVUVG
SS4KPiA+ID4gPgo+ID4gPiA+IFRoaXMgcGF0Y2ggZ2V0cyB0aGUgYmFja3RyYWNlIGNvbW1hbmQg
d29ya2luZyBvbiB4ODZfNjQtZWZpIGluIFFFTVUgZm9yIG1lLgo+ID4gPiA+IEhvd2V2ZXIsIGl0
IGhhbmdzIHdoZW4gcnVuIG9uIG15IGxhcHRvcC4gTm90IHN1cmUgd2hhdCdzIGdvaW5nIG9uIHRo
ZXJlLgo+IAo+IC4uLiBJIHdvdWxkIG1vdmUgZXZlcnl0aGluZyB1cCB1bnRpbCBoZXJlIHRvIHRo
ZSBjb21taXQgbWVzc2FnZS4gSWYgeW91IGFyZQo+IE9LIHdpdGggaXQgSSBjYW4gZG8gaXQgZm9y
IHlvdS4KCkknbGwgbGV0IHlvdSB0YWtlIGNhcmUgb2YgaXQsIHRoYW5rcy4KCkdsZW5uCgo+IAo+
ID4gPiA+IEFsc28sIEkndmUgbm90aWNlZCB0aGF0IHJlY2VudHMgYnVpbGRzIGhhdmUgY2F1c2Vk
IGEgYmlnIHNsb3cgZG93biBpbiB0aGUKPiA+ID4gPiBhbHJlYWR5IHNsb3cgTFVLUyB1bmxvY2sg
Y29kZSBvbiByZWFsIGhhcmR3YXJlLCBidXQgbm90IG5vdGljZWFibGUgaW4gUUVNVS4KPiA+ID4g
PiBJdCBzZWVtcyB0byBvY2N1ciB3aXRoIGFuZCB3aXRob3V0IHRoaXMgcGF0Y2guIEkgbWVudGlv
biB0aGlzIGlmIG90aGVycwo+ID4gPiA+IHdvdWxkIGJlIGludGVyZXN0ZWQgaW4gdGVzdGluZyB0
aGlzLgo+IAo+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
