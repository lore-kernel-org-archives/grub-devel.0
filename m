Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F6F9C001B0
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 05:48:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVQQg-0006YB-N3; Mon, 14 Aug 2023 01:47:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVQQd-0006Xx-47
 for grub-devel@gnu.org; Mon, 14 Aug 2023 01:47:47 -0400
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVQQb-0008UV-1n
 for grub-devel@gnu.org; Mon, 14 Aug 2023 01:47:46 -0400
Received: by mail-qk1-x731.google.com with SMTP id
 af79cd13be357-76c9334baedso242487585a.2
 for <grub-devel@gnu.org>; Sun, 13 Aug 2023 22:47:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1691992062;
 x=1692596862; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=sbM/n3vzDJmT3RHXGT7QdYSGlbbORaMXyR6MNb/62sw=;
 b=FSKHR0R8/CtsilQauQaAB/WYC9ia7FtCOvqB5eywqiJjjlRptFTe3m62daf2EprjIo
 WK9dntFoUNybcWmxVfgd4DmNNvJrCjZhn3u1ss2If+6gY9KGvyavET8fohP0zKmcGDea
 miqtboqdTIkQoYwxk7Yd0049l0g4T68wjOeHnUPhKZw2r1Ww2PmbAqO0fLHZHDXiW2zC
 79wM33KMBsBzcsOEKRDgKFHx4RBrX38wW/eeWiaCW09+AXCOSimFEWGjRB9cEyIRRCnq
 BuepI9/fNv7kt6grBywobsMvqRBBeDX5at9VFtFLk5CwSFXpJrUiXT2rd1cHEpd8FcSS
 j9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691992062; x=1692596862;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=sbM/n3vzDJmT3RHXGT7QdYSGlbbORaMXyR6MNb/62sw=;
 b=geWGDrz82kongC8h+vxfx5F93t+UWzdcofuICjOrRJIGYMESwr3n/vL/5vlXxnMSzj
 T3eYhBlB6Qy6YbVxtAkKbXzu6ibYF92fW3UlcURHFCrNWZBTjsPb5nTqbfSzsDHzDL6b
 l4MyjGUzNSvNUnF7eIj3pvPVG+MPKag7H1WHVfuCmt9/UBogoava4fRMmxxT81y5DNSZ
 J6zaISoWV4NR45C+pm6J21p5fonZz+Nj8e1JC7rt5sQRnz8e2bknMp2HgqMJ5ZOrOKeu
 icmvmqgmg/1usJRewrT83PkQZTt35D42mvLYVgHsNO/coN8AThlHphqNE+v6pnINL3kz
 1X/Q==
X-Gm-Message-State: AOJu0Yz5wljqA9aaRsNDKWE5+zk5ya1Vi8deJwJusw1wLOJCrD75t5VL
 oh9Hd0OEbkgJzy/NJK+KZDIeAQ==
X-Google-Smtp-Source: AGHT+IFdm/IM42qjXg4+VG9XK3XOaGaLZvo9QZBzquni7OJxnLpoxXRlmEybuv8aQwCS9aGM95C4ww==
X-Received: by 2002:a05:620a:4587:b0:768:163c:31b4 with SMTP id
 bp7-20020a05620a458700b00768163c31b4mr11637661qkb.57.1691992062267; 
 Sun, 13 Aug 2023 22:47:42 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 w5-20020ab055c5000000b0078720f2aa72sm1383313uaa.37.2023.08.13.22.47.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Aug 2023 22:47:41 -0700 (PDT)
Date: Mon, 14 Aug 2023 00:47:33 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [RFC PATCH] configure: Enable -fno-omit-frame-pointer for
 backtrace module
Message-ID: <20230814004733.3bc877f5@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JMCc0Kjg0Xgs40DJhrBNfeoAOMK+CaQfkdgp5jg=TYy8w@mail.gmail.com>
References: <20230811222225.1647858-1-development@efficientek.com>
 <CAEaD8JMCc0Kjg0Xgs40DJhrBNfeoAOMK+CaQfkdgp5jg=TYy8w@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCAxMiBBdWcgMjAyMyAwMTo1Nzo0MiArMDIwMAoiVmxhZGltaXIgJ3BoY29kZXInIFNl
cmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IExlIHNhbS4gMTIgYW/Du3Qg
MjAyMywgMDA6MjIsIEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+
IGEKPiDDqWNyaXQgOgo+IAo+ID4gVGhlIGJhY2t0cmFjZSBtb2R1bGUgaXMgd3JpdHRlbiBhc3N1
bWluZyB0aGF0IHRoZSBmcmFtZSBwb2ludGVyIGlzIGluICVlYnAuCj4gPiBCeSBkZWZhdWx0LCAt
T3Mgb3B0aW1pemF0aW9uIGxldmVsIGlzIHVzZWQsIHdoaWNoIGVuYWJsZXMgdGhlIGdjYyBvcHRp
b24KPiA+IC1mb21pdC1mcmFtZS1wb2ludGVyLiBUaGlzIGJyZWFrIHRoZSBiYWNrdHJhY2UgZnVu
Y3Rpb25hbGl0eS4gRW5hYmxpbmcKPiA+IHRoaXMgbWF5IGNhdXNlIGFuIHVubm90aWNlYWJsZSBw
ZXJmb3JtYW5jZSBjb3N0IGFuZCB2aXJ0dWFsbHkgbm8gc2l6ZQo+ID4gaW5jcmVhc2UuCj4gPgo+
IERvIHlvdSBoYXZlIG51bWJlcnMgb24gY29yZS5pbWcgc2l6ZSBvbiBpMzg2LXBjPwoKTm8sIEkg
ZG9uJ3QgYmVjYXVzZSBJJ20gbm90IHJlYWxseSB1c2luZyBpMzg2LXBjLiBIb3dldmVyLCBkbyB0
aGVzZSBudW1iZXJzIHdvcmsKZm9yIHlvdSBpbnN0ZWFkPyBPciBhcmUgeW91IHdhbnRpbmcgdG8g
c2VlIGlmIHRoZSBjb3JlLmltZyBnZXRzIHRvbyBsYXJnZT8KCj09PT0gV2l0aCBmcmFtZSBwb2lu
dGVyCiQgZHUgLWJjIGdydWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjLyoubW9kIHwgdGFpbCAt
biAxCjE5MzI4NTIgdG90YWwKJCBkdSAtYmMgZ3J1Yi1pMzg2LXBjL2xpYi9ncnViL2kzODYtcGMv
a2VybmVsLmltZwozNDY3MiAgIGdydWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjL2tlcm5lbC5p
bWcKNDMxNTIgICB0b3RhbAoKPT09PSBObyBmcmFtZSBwb2ludGVyCiQgZHUgLWJjIGdydWItaTM4
Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjLyoubW9kIHwgdGFpbCAtbiAxCjE5MjMyMzYgdG90YWwKJCBk
dSAtYmMgZ3J1Yi1pMzg2LXBjL2xpYi9ncnViL2kzODYtcGMva2VybmVsLmltZwozNDUxMiAgIGdy
dWItaTM4Ni1wYy9saWIvZ3J1Yi9pMzg2LXBjL2tlcm5lbC5pbWcKCkdsZW5uCgo+ID4KPiA+IFNp
Z25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+
Cj4gPiAtLS0KPiA+IFRoZSBiYWNrdHJhY2UgY29tbWFuZCBvbiB4ODZfNjQgYW5kIHByb2JhYmx5
IGkzODYgaXMgYnJva2VuIGR1ZSB0byB0aGUKPiA+IGFib3ZlIHJhdGlvbmFsZS4gSSd2ZSBub3Qg
dmVyaWZpZWQsIGJ1dCBwcmVzdW1hYmx5IHRoZSBiYWNrdHJhY2UgdGhhdCB1c2VkCj4gPiB0byBi
ZSBwcmludGVkIGZvciBhbiB1bmhhbmRsZWQgQ1BVIGV4Y2VwdGlvbiBpcyBhbHNvIGJyb2tlbi4g
RG8gYW55IGRpc3Ryb3MKPiA+IGhhbmRsZSB0aGlzPwo+ID4KPiA+IENvbnNpZGVyaW5nIHRoYXQg
KHRvIG15IGtub3dsZWRnZSkgbm8gb25lIGhhcyBjb21wbGFpbmVkIGFib3V0IHRoaXMgaW4gdGhl
Cj4gPiBvdmVyIDEzIHllYXJzIHRoYXQgLU9zIGhhcyBiZWVuIHVzZWQsIGhhcyB0aGlzIGNvZGUg
YWN0dWFsbHkgYmVlbiB1c2VmdWw/Cj4gPiBJcyBpdCB3b3J0aCBkaXNhYmxpbmcgLWZvbWl0LWZy
YW1lLXBvaW50ZXI/IFRob3VnaCwgSSBkb24ndCBzZWUgbXVjaAo+ID4gZG93bnNpZGUKPiA+IHJp
Z2h0IG5vdyBpbiBkaXNhYmxpbmcgaXQuIEFsdGVybmF0aXZlbHksIHdlIGNvdWxkIGRpc2FibGUv
cmVtb3ZlIHRoZQo+ID4gYmFja3RyYWNlIGNvZGUuIEkgdGhpbmsgaXQgd291bGQgYmUgbmljZSB0
byBrZWVwIGl0IGFuZCBoYXZlIGl0IHdvcmtpbmcuCj4gPgo+ID4gTm93YWRheXMsIHByZXN1bWFi
bHkgUUVNVSBtYWtlcyB0aGUgR0RCIHN0dWIgcmFyZWx5IHVzZWQgYXMgSSBpbWFnaW5lIG1vc3QK
PiA+IGFyZSBkZXZlbG9waW5nIGluIGEgdmlydWFsIG1hY2hpbmUuIEFsc28sIHRoZSBHREIgc3R1
YiBkb2VzIG5vdCB3b3JrIGluCj4gPiBVRUZJCj4gPiBzbyBpZiBhbnlvbmUgaXMgdXNpbmcgaXQg
b24gcmVhbCBoYXJkd2FyZSwgdGhleSBhcmUgZG9pbmcgc28gb24gcHJldHR5IG9sZAo+ID4gbWFj
aGluZXMuIFRoZSBsYWNrIG9mIGEgR0RCIHN0dWIgZG9lcyBub3Qgc2VlbSB0byBiZSBhIHBhaW4g
cG9pbnQgYmVjYXVzZQo+ID4gbm8gb25lIGhhcyBnb3QgaXQgd29ya2luZyBvbiBVRUZJLgo+ID4K
PiA+IFRoaXMgcGF0Y2ggZ2V0cyB0aGUgYmFja3RyYWNlIGNvbW1hbmQgd29ya2luZyBvbiB4ODZf
NjQtZWZpIGluIFFFTVUgZm9yIG1lLgo+ID4gSG93ZXZlciwgaXQgaGFuZ3Mgd2hlbiBydW4gb24g
bXkgbGFwdG9wLiBOb3Qgc3VyZSB3aGF0J3MgZ29pbmcgb24gdGhlcmUuCj4gPgo+ID4gQWxzbywg
SSd2ZSBub3RpY2VkIHRoYXQgcmVjZW50cyBidWlsZHMgaGF2ZSBjYXVzZWQgYSBiaWcgc2xvdyBk
b3duIGluIHRoZQo+ID4gYWxyZWFkeSBzbG93IExVS1MgdW5sb2NrIGNvZGUgb24gcmVhbCBoYXJk
d2FyZSwgYnV0IG5vdCBub3RpY2VhYmxlIGluIFFFTVUuCj4gPiBJdCBzZWVtcyB0byBvY2N1ciB3
aXRoIGFuZCB3aXRob3V0IHRoaXMgcGF0Y2guIEkgbWVudGlvbiB0aGlzIGlmIG90aGVycwo+ID4g
d291bGQgYmUgaW50ZXJlc3RlZCBpbiB0ZXN0aW5nIHRoaXMuCj4gPgo+ID4gR2xlbm4KPiA+IC0t
LQo+ID4gIGNvbmZpZ3VyZS5hYyB8IDEzICsrKysrKysrKysrKysKPiA+ICAxIGZpbGUgY2hhbmdl
ZCwgMTMgaW5zZXJ0aW9ucygrKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9j
b25maWd1cmUuYWMKPiA+IGluZGV4IDI3OGU1YTgxZjgwNS4uNTQ1Y2Y2OWMyNzJhIDEwMDY0NAo+
ID4gLS0tIGEvY29uZmlndXJlLmFjCj4gPiArKysgYi9jb25maWd1cmUuYWMKPiA+IEBAIC0xMDIw
LDYgKzEwMjAsMTkgQEAgaWYgdGVzdCB4IiR0YXJnZXRfY3B1IiA9IHhzcGFyYzY0IDsgdGhlbgo+
ID4gICAgVEFSR0VUX0xERkxBR1M9IiRUQVJHRVRfTERGTEFHUyAkZ3J1Yl9jdl90YXJnZXRfY2Nf
bW5vX3JlbGF4Igo+ID4gIGZpCj4gPgo+ID4gKyMgVGhlIGJhY2t0cmFjZSBtb2R1bGUgcmVsaWVz
IG9uIGZyYW1lIHBvaW50ZXJzIGFuZCB0aGUgZGVmYXVsdAo+ID4gb3B0aW1pemF0aW9uCj4gPiAr
IyBsZXZlbCwgLU9zLCBvbWl0cyB0aGVtLiBNYWtlIHN1cmUgdGhleSBhcmUgZW5hYmxlZC4KPiA+
ICtBQ19DQUNIRV9DSEVDSyhbd2hldGhlciAtZm5vLW9taXQtZnJhbWUtcG9pbnRlciB3b3Jrc10s
Cj4gPiBbZ3J1Yl9jdl9jY19mbm9fb21pdF9mcmFtZV9wb2ludGVyXSwgWwo+ID4gKyAgQ0ZMQUdT
PSIkVEFSR0VUX0NGTEFHUyAtZm5vLW9taXQtZnJhbWUtcG9pbnRlciIKPiA+ICsgIEFDX0NPTVBJ
TEVfSUZFTFNFKFtBQ19MQU5HX1BST0dSQU0oW1tdXSwgW1tdXSldLAo+ID4gKyAgICAgIFtncnVi
X2N2X2NjX2Zub19vbWl0X2ZyYW1lX3BvaW50ZXI9eWVzXSwKPiA+ICsgICAgICBbZ3J1Yl9jdl9j
Y19mbm9fb21pdF9mcmFtZV9wb2ludGVyPW5vXSkKPiA+ICtdKQo+ID4gKwo+ID4gK2lmIHRlc3Qg
IngkZ3J1Yl9jdl9jY19mbm9fb21pdF9mcmFtZV9wb2ludGVyIiA9IHh5ZXM7IHRoZW4KPiA+ICsg
IFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1mbm8tb21pdC1mcmFtZS1wb2ludGVyIgo+
ID4gK2ZpCj4gPiArCj4gPiAgIyBCeSBkZWZhdWx0LCBHQ0MgNC40IGdlbmVyYXRlcyAuZWhfZnJh
bWUgc2VjdGlvbnMgY29udGFpbmluZyB1bndpbmQKPiA+ICAjIGluZm9ybWF0aW9uIGluIHNvbWUg
Y2FzZXMgd2hlcmUgaXQgcHJldmlvdXNseSBkaWQgbm90LiBHUlVCIGRvZXNuJ3QgbmVlZAo+ID4g
ICMgdGhlc2UgYW5kIHRoZXkganVzdCB1c2UgdXAgdml0YWwgc3BhY2UuIFJlc3RvcmUgdGhlIG9s
ZCBjb21waWxlcgo+ID4gLS0KPiA+IDIuMzQuMQo+ID4KPiA+CgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
