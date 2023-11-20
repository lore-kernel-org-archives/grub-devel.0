Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EE64CC197A0
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 18:42:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r59DO-0000Uy-1L; Mon, 20 Nov 2023 13:41:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r59DG-0000Ui-8q
 for grub-devel@gnu.org; Mon, 20 Nov 2023 13:41:38 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r59DE-0007wk-II
 for grub-devel@gnu.org; Mon, 20 Nov 2023 13:41:37 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38336 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206627AbjKTSl2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 20 Nov 2023 19:41:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 20 Nov 2023 19:41:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efi: Set shim_lock_enabled even if validation is disabled
Message-ID: <20231120184127.znpatluwsf4deqlt@tomti.i.net-space.pl>
References: <20230719131600.95029-1-julian.klode@canonical.com>
 <20231031181913.6czdnntn3cehth4m@tomti.i.net-space.pl>
 <20231120152045.gaowxy6maid74ajp@jak-t14-g3>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231120152045.gaowxy6maid74ajp@jak-t14-g3>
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

T24gTW9uLCBOb3YgMjAsIDIwMjMgYXQgMDQ6MjE6MDhQTSArMDEwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBPbiBUdWUsIE9jdCAzMSwgMjAyMyBhdCAwNzoxOToxM1BNICswMTAwLCBE
YW5pZWwgS2lwZXIgd3JvdGU6Cj4gPiBPbiBXZWQsIEp1bCAxOSwgMjAyMyBhdCAwMzoxNjowMFBN
ICswMjAwLCBKdWxpYW4gQW5kcmVzIEtsb2RlIHdyb3RlOgo+ID4gPiBJZiB2YWxpZGF0aW9uIGhh
cyBiZWVuIGRpc2FibGVkIHZpYSBNb2tTYlN0YXRlLCBzZWN1cmUgYm9vdCBvbiB0aGUKPiA+ID4g
ZmlybXdhcmUgaXMgc3RpbGwgZW5hYmxlZCwgYW5kIHRoZSBrZXJuZWwgZmFpbHMgdG8gYm9vdC4K
PiA+ID4KPiA+ID4gVGhpcyBpcyBhIGJpdCBoYWNreSwgYmVjYXVzZSBzaGltX2xvY2sgaXMgbm90
ICpmdWxseSogZW5hYmxlZCwgYnV0Cj4gPiA+IGl0IHRyaWdnZXJzIHRoZSByaWdodCBjb2RlIHBh
dGhzLgo+ID4gPgo+ID4gPiBVbHRpbWF0ZWx5LCBhbGwgdGhpcyB3aWxsIGJlIHJlc29sdmVkIGJ5
IHNoaW0gZ2FpbmluZyBpdCdzIG93biBpbWFnZQo+ID4gPiBsb2FkaW5nIGFuZCBzdGFydGluZyBw
cm90b2NvbCwgc28gdGhpcyBpcyBtb3JlIGEgdGVtcG9yYXJ5IHdvcmthcm91bmQuCj4gPiA+Cj4g
PiA+IEZpeGVzOiA2NDI1YzEyY2QgKGVmaTogRmFsbGJhY2sgdG8gbGVnYWN5IG1vZGUgaWYgc2hp
bSBpcyBsb2FkZWQgb24geDg2IGFyY2hzKQo+ID4gPgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBKdWxp
YW4gQW5kcmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fub25pY2FsLmNvbT4KPiA+ID4gLS0tCj4g
PiA+ICBncnViLWNvcmUva2Vybi9lZmkvc2IuYyB8IDEgKwo+ID4gPiAgMSBmaWxlIGNoYW5nZWQs
IDEgaW5zZXJ0aW9uKCspCj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9l
Zmkvc2IuYyBiL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCj4gPiA+IGluZGV4IDYwNTUwYTZkYS4u
ZWExNWQ0NTE0IDEwMDY0NAo+ID4gPiAtLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+ID4g
PiArKysgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwo+ID4gPiBAQCAtOTUsNiArOTUsNyBAQCBn
cnViX2VmaV9nZXRfc2VjdXJlYm9vdCAodm9pZCkKPiA+ID4gICAgaWYgKCEoYXR0ciAmIEdSVUJf
RUZJX1ZBUklBQkxFX1JVTlRJTUVfQUNDRVNTKSAmJiAqbW9rc2JzdGF0ZSA9PSAxKQo+ID4gPiAg
ICAgIHsKPiA+ID4gICAgICAgIHNlY3VyZWJvb3QgPSBHUlVCX0VGSV9TRUNVUkVCT09UX01PREVf
RElTQUJMRUQ7Cj4gPiA+ICsgICAgICBzaGltX2xvY2tfZW5hYmxlZCA9IHRydWU7Cj4gPiAKPiA+
IEkgYW0gbm90IGhhcHB5IHdpdGggdGhpcyBjaGFuZ2UgYnV0IEkgdW5kZXJzdGFuZCB3ZSBuZWVk
IGl0LiBTbywgSSB3aWxsCj4gPiBhY2NlcHQgdGhlIGNoYW5nZSBidXQgaXQgaGFzIHRvIGJlIG1h
cmtlZCBhcyAiVE9ETyIgdGhpbmcgaW4gdGhlIGNvbW1lbnQuCj4gPiBBZGRpdGlvbmFsbHksIHRo
ZSBjb21tZW50IGhhcyB0byBleHBsYWluIHdoeSB3ZSBuZWVkIGl0LiBQbGVhc2UgZG8gbm90Cj4g
PiBmb3JnZXQgQ0MgZGlzdHJvIG1haW50YWluZXJzIGFuZCBvdGhlciBmb2xrcyB3aG8gbWF5IGJl
IGludGVyZXN0ZWQgaW4KPiA+IHRoaXMgY2hhbmdlLiBJZiB5b3UgZG8gdGhhdCB5b3UgY2FuIGFk
ZCBteSBSQi4KPiAKPiBJIGp1c3QgZm91bmQgdGhpcyBlbWFpbCB0b2RheSB3aGlsZSBhY3RpdmVs
eSBzZWFyY2hpbmcgbXkgbm90bXVjaAo+IGZvciByZXBsaWVzIHRvIG15IHRocmVhZHMsIGl0IHNv
bWVob3cgZ290IGZpbHRlcmVkIG91dCBvZiB0aGUgaW5ib3guCj4gCj4gSSBkbyBub3Qga25vdyB3
aG8gdG8gQ0MgdGJoLiBJIGRvIG5vdCBoYXZlIGEgZ2lhbnQgbGlzdCBvZiBncnViCj4gbWFpbnRh
aW5lcnMgZnJvbSBhbGwgZGlzdHJpYnV0aW9uczsgYW5kIEkgd291bGQgZXhwZWN0IHRoZXknZCBi
ZQo+IHJlcXVpcmVkIHRvIGJlIHN1YnNjcmliZWQgaGVyZSBhbnlob3cuLi4KCk15IGV4cGVyaWVu
Y2UgaXMgdGhhdCBwZW9wbGUgdXN1YWxseSBkbyBub3QgY2FyZSBpZiB0aGV5IGFyZSBub3QgQ0Mt
ZWQuClNvLCBwbGVhc2UganVzdCBDQyBmb2xrcyB3aG8geW91IGFyZSBhd2FyZSBjYW4gYmUgaW50
ZXJlc3RlZCBpbiB0YWtpbmcKYSBsb29rIGF0IHRoaXMgcGF0Y2guIEkgZG8gbm90IGV4cGVjdCB0
aGlzIGxpc3Qgd2lsbCBiZSBleGhhdXN0aXZlLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
