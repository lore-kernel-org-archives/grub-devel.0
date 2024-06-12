Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 494F9C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 16:10:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQYG-0005Wj-Ap; Wed, 12 Jun 2024 12:10:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQYD-0005WH-Vg
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:10:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQYC-00033l-Cx
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:10:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48530 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170355AbkFLQKN (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 18:10:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 18:10:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v16 03/20] libtasn1: disable code not needed in grub
Message-ID: <20240612161012.6yauszhvbctz3zal@tomti.i.net-space.pl>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-4-glin@suse.com>
 <ZmCByGqqnTX5rocX@tomti.i.net-space.pl>
 <20240607030731.6uhmo37emosamrro@GaryLaptop>
 <ZmMV3iX3UsG9AD3o@tomti.i.net-space.pl>
 <20240611071056.sicgcjp55b4znvot@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240611071056.sicgcjp55b4znvot@GaryLaptop>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gVHVlLCBKdW4gMTEsIDIwMjQgYXQgMDM6MTA6NTZQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gT24gRnJpLCBKdW4gMDcsIDIwMjQgYXQgMDQ6MTQ6NTRQTSArMDIw
MCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gT24gRnJpLCBKdW4gMDcsIDIwMjQgYXQgMTE6MDc6
MzFBTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6Cj4gPiA+IE9uIFdlZCwgSnVuIDA1LCAyMDI0IGF0
IDA1OjE4OjMyUE0gKzAyMDAsIERhbmllbCBLaXBlciB3cm90ZToKPiA+ID4gPiBPbiBXZWQsIE1h
eSAxNSwgMjAyNCBhdCAwMTowNjo1NVBNICswODAwLCBHYXJ5IExpbiB3cm90ZToKPiA+ID4gPiA+
IEZyb206IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+ID4gPiA+ID4KPiA+ID4gPiA+
IFdlIGRvbid0IGV4cGVjdCB0byBiZSBhYmxlIHRvIHdyaXRlIEFTTi4xLCBvbmx5IHJlYWQgaXQs
Cj4gPiA+ID4gPiBzbyB3ZSBjYW4gZGlzYWJsZSBzb21lIGNvZGUuCj4gPiA+ID4gPgo+ID4gPiA+
ID4gRG8gdGhhdCB3aXRoICNpZiAwLyNlbmRpZiwgcmF0aGVyIHRoYW4gZGVsZXRpb24uIFRoaXMg
bWVhbnMKPiA+ID4gPiA+IHRoYXQgdGhlIGRpZmZlcmVuY2UgYmV0d2VlbiB1cHN0cmVhbSBhbmQg
Z3J1YiBpcyBzbWFsbGVyLAo+ID4gPiA+ID4gd2hpY2ggc2hvdWxkIG1ha2UgdXBkYXRpbmcgbGli
dGFzbjEgZWFzaWVyIGluIHRoZSBmdXR1cmUuCj4gPiA+ID4gPgo+ID4gPiA+ID4gV2l0aCB0aGVz
ZSBleGNsdXNpb25zIHdlIGFsc28gYXZvaWQgdGhlIG5lZWQgZm9yIG1pbm1heC5oLAo+ID4gPiA+
ID4gd2hpY2ggaXMgY29udmVuaWVudCBiZWNhdXNlIGl0IG1lYW5zIHdlIGRvbid0IGhhdmUgdG8K
PiA+ID4gPiA+IGltcG9ydCBpdCBmcm9tIGdudWxpYi4KPiA+ID4gPgo+ID4gPiA+IFRoaXMgYW5k
IHR3byBmb2xsb3dpbmcgcGF0Y2hlcyBzaG91bGQgYmUgcHV0IGluIHNlcGFyYXRlIGZpbGVzIGlu
IHRoZQo+ID4gPiA+IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcyBkaXJlY3RvcnkuIFRo
ZSBnbnVsaWIgaXMgZ29vZCBleGFtcGxlCj4gPiA+ID4gaG93IGl0IHNob3VsZCBiZSBkb25lLgo+
ID4gPiA+Cj4gPiA+IFRob3NlIHBhdGNoZXMgYXJlIGFkZGVkIHRvIGxpYnRhc24xLXBhdGNoZXMg
aW4gYW5vdGhlciBwYXRjaCB3aXRoIHRoZQo+ID4gPiB0aXRsZSAibGlidGFzbjE6IEFkZCB0aGUg
ZG9jdW1lbnRhdGlvbiIgd2hpY2ggbWVudGlvbnMgaG93IGxpYnRhc24xIGlzCj4gPiA+IHVwZGF0
ZWQuCj4gPgo+ID4gT0ssIHRoZW4gdXNlIHRoZW0gYXMgZ251bGliIGRvZXMuIE9mIGNvdXJzZSBh
ZGQgdGhlIHBhdGNoZXMgb25lIGJ5IG9uZQo+ID4gdG8gdGhlIEdSVUIgc291cmNlIGNvZGUuCj4g
Pgo+IERvZXMgaXQgbWVhbiB0aGF0IEkgc2hvdWxkIHVzZSBib290c3RyYXAgdG8gY2hlY2sgb3V0
IGxpYnRhc24xIGFuZCB0aGVuCj4gYXBwbHkgdGhlIHBhdGNoZXM/CgpObywgZm9yIHRpbWUgYmVp
bmcgaXQgaXMgZW5vdWdoIHRvIGhhdmUgc3RhdGljIGxpYnRhc24xIHdpdGggdGhlIHBhdGNoZXMK
YXBwbGllZCBvbiB0b3Agb2YgdGhhdCBsaWIgZHVyaW5nIGJvb3RzdHJhcCBydW4uCgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
