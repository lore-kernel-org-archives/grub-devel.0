Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15663C47258
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 15:08:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSINP-0002An-52; Tue, 23 Jan 2024 10:07:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSINM-0002AC-EH
 for grub-devel@gnu.org; Tue, 23 Jan 2024 10:07:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSINK-0000Wl-R6
 for grub-devel@gnu.org; Tue, 23 Jan 2024 10:07:44 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53794 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2212126AbkAWPHm (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Jan 2024 16:07:42 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Jan 2024 16:07:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Dave Pickens <drummer@pobox.com>
Cc: grub-devel@gnu.org
Subject: Re: Severe bug in grub-2.12-for-windows
Message-ID: <20240123150741.7lpvjzg522ylubtg@tomti.i.net-space.pl>
References: <92ef2aea-3848-4e64-94dd-a668bd99c2e5@pobox.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <92ef2aea-3848-4e64-94dd-a668bd99c2e5@pobox.com>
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

SGksCgpTb3JyeSBmb3IgbGF0ZSByZXBseSBidXQgSSB3YXMgb24gdmFjYXRpb24uLi4KCk9uIFN1
biwgRGVjIDMxLCAyMDIzIGF0IDAxOjEwOjQ3UE0gLTA1MDAsIERhdmUgUGlja2VucyB3cm90ZToK
PiBIaSwKPgo+IEkgYW0gdGhlIGF1dGhvciBvZiBHcnViMldpbi4KPgo+IEluIG9yZGVyIHRvIGdl
bmVyYXRlIGtlcm5lbHMgZnJvbSBhIFdpbmRvd3MgZW52aXJvbm1lbnQsIEkgcmVseSBoZWF2aWx5
IG9uIHRoZQo+IFdpbmRvd3MgdmVyc2lvbiAoZ3J1Yi0yLjEyLWZvci13aW5kb3dzKQo+Cj4gSW4g
dGVzdGluZywgSSBoYXZlIGRpc2NvdmVyZWQgdGhhdCB0aGUgRUZJIDY0IGJpdCBrZXJuZWwgZ2Vu
ZXJhdGVkIGJ5IHRoZSBncnViLQo+IG1raW1hZ2UuZXhlIG1vZHVsZSB3aWxsIG5vdCBib290Lgo+
IFRoZSBFRkkgMzIgYml0IGFuZCBub24gRUZJIGkzODYtcGMga2VybmVscyB3b3JrIHdlbGwgYW5k
IGJvb3Qgd2l0aCBubyBwcm9ibGVtLgo+Cj4gSSBoYXZlIHN1Ym1pdHRlZCBidWcgcmVwb3J0ICM2
NTA3MiB3aXRoIGRldGFpbHMsIGEgc2NyZWVuc2hvdCBhbmQgdGhlIHNjcmlwdAo+IHVzZWQgdG8g
Z2VuZXJhdGUgdGhlIGtlcm5lbHMuCj4gVGhlIHRleHQgb2YgdGhlIGJ1ZyByZXBvcnQgaXMgc2hv
d24gYmVsb3cuCj4KPiBBbnkgaGVscCBmcm9tIHlvdSB3b3VsZCBiZSBncmVhdGx5IGFwcHJlY2lh
dGVkIGFzIEkgd291bGQgbGlrZSB0byBpbmNsdWRlIHRoZQo+IDIuMTIga2VybmVscyBpbiBteSBz
b2Z0d2FyZSBzb29uLgoKSSB3aWxsIHRha2UgYSBsb29rIGF0IHRoaXMgaXNzdWUgaW4gdGhlIGZv
bGxvd2luZyBkYXlzLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
