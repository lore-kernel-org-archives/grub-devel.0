Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E669C48BF6
	for <grub-devel@archiver.kernel.org>; Thu, 29 Feb 2024 16:16:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rfj4b-0007e2-Iq; Thu, 29 Feb 2024 11:15:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rfj4Y-0007b5-BQ
 for grub-devel@gnu.org; Thu, 29 Feb 2024 11:15:50 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rfj4W-0003pC-Ti
 for grub-devel@gnu.org; Thu, 29 Feb 2024 11:15:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49304 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2221416AbkB2QPm (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 29 Feb 2024 17:15:42 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 29 Feb 2024 17:15:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexey Kuznetsov <kuznetsov.alexey@gmail.com>
Cc: development@efficientek.com,
 The development of GNU GRUB <grub-devel@gnu.org>,
 John Lane <john@lane.uk.net>
Subject: Re: grub keyfile read errors support
Message-ID: <20240229161541.xrryod6qoisdr3dq@tomti.i.net-space.pl>
References: <8cbd6a207571c32420f654973e58412d7a174dbc.camel@gmail.com>
 <20240226214305.11398d0c@crass-HP-ZBook-15-G2>
 <CAO1Zr+rnZdjEsrj7a-016DYSL3dq4gYukw_OhEdVFdN4ixSH4g@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAO1Zr+rnZdjEsrj7a-016DYSL3dq4gYukw_OhEdVFdN4ixSH4g@mail.gmail.com>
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

T24gVHVlLCBGZWIgMjcsIDIwMjQgYXQgMDY6NTc6MTdBTSArMDMwMCwgQWxleGV5IEt1em5ldHNv
diB3cm90ZToKPiA+ID4gSWYgc28uIFRoZW4gd2h5IGRvZXMgeW91ciBhbGxvdyB1c2VycyB0byBy
ZW1vdmUgYSByZW1vdmFibGUga2V5Pwo+ID4KPiA+IEkgZG9uJ3QgdW5kZXJzdGFuZCB0aGlzLCBj
YW4geW91IHJlcGhyYXNlIHRoZSBxdWVzdGlvbj8KPgo+IEkgaGF2ZSB0d28gc2VwYXJhdGUgZHJp
dmVzOiBhIGJvb3QgZGV2aWNlIGFuZCBhIHVzYiBmbGFzaCBkcml2ZSB3aXRoIGEga2V5LiBJZgo+
IEkgaGF2ZSBhIHVzYiBmbGFzaCBkcml2ZSBhdHRhY2hlZCwgZ3J1YiBzaG91bGQgYXV0b21hdGlj
YWxseSB1bmxvY2sgdGhlIG1haW4KPiBkcml2ZSB1c2luZyBzdWNoIGEga2V5LCBpZiB1c2IgZmxh
c2ggaXNuJ3QgaGVyZSAtIGdydWIgc2hvdWxkIGFzayBmb3IgYQo+IHBhc3N3b3JkIGZvciB0aGUg
bWFpbiBkcml2ZSwgbm90IGZhaWxpbmcgbG9hZGluZyB0aGUgd2hvbGUgc3lzdGVtIHRvIHRoZSBn
cnViCj4gcmVzY3VlLgoKV2hlbiB5b3UgZW1iZWQgcmVxdWlyZWQgbW9kdWxlcyBpbnRvIHRoZSBH
UlVCIGltYWdlIHRoZW4geW91ciBwcm9ibGVtCnNob3VsZCBiZSBzb2x2ZWQuIE9yIGZvciBzaW1w
bGljaXR5IHVzZSBzdGFuZGFsb25lIEdSVUIgaW1hZ2UuIEkgZXhwZWN0CnRoZSBHUlVCIGZhaWxz
IGJlY2F1c2UgaXQgZG9lcyBub3QgaGF2ZSBhY2Nlc3MgdG8gdGhlIG5vcm1hbC5tb2Qgd2hpY2gK
bGl2ZXMgb24geW91ciBlbmNyeXB0ZWQgcGFydGl0aW9uLiBZb3Ugc2hvdWxkIGF2b2lkIHRoYXQu
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
