Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED4E9EB64DD
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 15:43:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUUIG-0008Qi-RA; Fri, 11 Aug 2023 11:43:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUIF-0008QO-DZ
 for grub-devel@gnu.org; Fri, 11 Aug 2023 11:43:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUIE-0004CB-3m
 for grub-devel@gnu.org; Fri, 11 Aug 2023 11:43:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44310 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183245AbjHKPnK (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Aug 2023 17:43:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Aug 2023 17:43:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: pmenzel@molgen.mpg.de, xxc3ncoredxx@gmail.com, grub-devel@gnu.org
Subject: Re: [PATCH v3] docs: Improve initrd documentation
Message-ID: <20230811154309.zlxectm352nsi3vi@tomti.i.net-space.pl>
References: <20230802005851.2256674-1-development@efficientek.com>
 <ZMnaWneIBfs_ZWiA@dj3ntoo>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZMnaWneIBfs_ZWiA@dj3ntoo>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gVHVlLCBBdWcgMDEsIDIwMjMgYXQgMTE6MjM6NTRQTSAtMDUwMCwgT3NrYXJpIFBpcmhvbmVu
IHdyb3RlOgo+IE9uIFR1ZSwgQXVnIDAxLCAyMDIzIGF0IDE5OjU4OjUxIC0wNTAwLCBHbGVubiBX
YXNoYnVybiB3cm90ZToKPiA+IEEgbGlzdCBvZiBpbXByb3ZlbWVudHM6Cj4gPiAgKiBSZW1vdmUg
cmVmZXJlbmNlIHRvICJpbml0aWFsIHJhbWRpc2siIGFuZCByZXBsYWNlIHdpdGggImluaXRyZCIu
IFRoaXMKPiA+ICAgIHRoZW4gY292ZXJzIHRoZSBjYXNlIG9mIHJhbWRpc2sgYW5kIHJhbWZzLCB3
aGljaCBpcyB0aGUgdXN1YWwgbWV0aG9kCj4gPiAgICB3aXRoIGtlcm5lbHMgMi42IGFuZCBuZXdl
ci4KPiA+ICAqIEFkZCBzZW50ZW5jZSB3aXRoIFVSTCB0byBpbml0cmQgZG9jdW1lbnRhdGlvbiBM
aW51eCBrZXJuZWwuCj4gPiAgKiBBZGQgYSBzZWN0aW9uIGRvY3VtZW50aW5nIGhvdyB0byBoYXZl
IHRoZSBpbml0cmQgY29tbWFuZCBnZW5lcmF0ZSBhCj4gPiAgICBuZXctc3R5bGUgaW5pdHJkIHZp
YSBhIHNwZWNpYWxseSBjcmFmdGVkIGFyZ3VtZW50IGFuZCBpbmNsdWRlIGFuIGV4YW1wbGUuCj4g
PiAgKiBVcGRhdGUgaW5pdHJkMTYgdG8gcmVmZXIgdG8gdGhlIGluaXRyZCBzZWN0aW9uIGFuZCBt
YWtlIG5vdGUgdGhhdAo+ID4gICAgaW5pdHJkMTYgaXMgb25seSBvbiB0aGUgcGMgcGxhdGZvcm0u
Cj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmlj
aWVudGVrLmNvbT4KPiA+IFJldmlld2VkLWJ5OiBPc2thcmkgUGlyaG9uZW4gPHh4YzNuY29yZWR4
eEBnbWFpbC5jb20+Cj4gPiBSZXZpZXdlZC1ieTogUGF1bCBNZW56ZWwgPHBtZW56ZWxAbW9sZ2Vu
Lm1wZy5kZT4KPgo+IExHVE0KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
