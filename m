Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AF294D5CCB9
	for <grub-devel@archiver.kernel.org>; Wed, 30 Oct 2024 15:25:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6AZN-00050F-Ls; Wed, 30 Oct 2024 11:25:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6AZM-0004zr-QK
 for grub-devel@gnu.org; Wed, 30 Oct 2024 11:25:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6AZL-0002Gb-EV
 for grub-devel@gnu.org; Wed, 30 Oct 2024 11:25:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53364 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2244518AbkJ3PZJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Oct 2024 16:25:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Oct 2024 16:25:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 0/3] docs: Small Fixes for Network, Secure Boot, PXE
Message-ID: <20241030152508.xnolm4cuhr7n64zg@tomti.i.net-space.pl>
References: <20241025013754.10532-1-adhamilt@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241025013754.10532-1-adhamilt@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVGh1LCBPY3QgMjQsIDIwMjQgYXQgMDg6Mzc6NTFQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEN1cnJlbnRseSB0aGUgR1JVQiBNYW51YWwgaGFzIGEgZmV3IHNtYWxsIGlzc3Vl
cyBjYXB0dXJlZCBpbiBidWcKPiByZXBvcnRzICg1NDQ4MCwgNjIwMDQsIGFuZCA2NTE1MikuIFRo
ZXNlIGFyZSByZWxhdGVkIHRvIGlzc3VlcyBpbgo+IGRvY3VtZW50YXRpb24gZm9yIGVudmlyb25t
ZW50IHZhcmlhYmxlcyAicHhlX2RlZmF1bHRfc2VydmVyIiwKPiAicHhlX2RlZmF1bHRfZ2F0ZXdh
eSI7IGluY29ycmVjdCBzdGF0ZW1lbnQgdGhhdCAiY2hhaW5sb2FkZXIiIGRvZXMKPiBub3Qgc3Vw
cG9ydCBzZWN1cmUgYm9vdDsgYW5kIGFuIGlzc3VlIGluIG5ldHdvcmsgYm9vdCBkb2N1bWVudGF0
aW9uCj4gZm9yIHRoZSBzZWFyY2hlZCBncnViLmNmZyBuYW1lLgo+Cj4gVGhlc2UgaXNzdWVzIGhh
dmUgYmVlbiB1cGRhdGVkIGluIHRoZSBncnViIG1hbnVhbCwgZ3J1Yi50ZXhpLgo+Cj4gRnJvbSB1
c2VyIHBlcnNwZWN0aXZlLCB0aGlzIHBhdGNoIGltcHJvdmVzIC8gIGNvcnJlY3RzIC8gY2xhcmlm
aWVzCj4gZG9jdW1lbnRhdGlvbiBhcm91bmQgUFhFLCBTZWN1cmUgQm9vdCwgYW5kIE5ldHdvcmsg
Ym9vdGluZy4KPgo+IENoYW5nZXMgaW4gdjM6Cj4gCS0gU3BsaXQgcGF0Y2hlcyBieSBidWcgcmVw
b3J0IGZpeGVkLgo+IAktIENvcnJlY3RlZCAiQ2xvc2VzIiB0byAiRml4ZXMiIGluIGNvbW1pdHMu
Cj4gQ2hhbmdlcyBpbiB2MjoKPiAJLSBSZWdlbmVyYXRlIHBhdGNoIGFnYWluc3QgY3VycmVudCBt
YXN0ZXIgYnJhbmNoLgoKQSBwYXRjaCB0aXRsZSBzaG91bGQgcmVmbGVjdCB3aGF0IHRoZSBwYXRj
aCBkby4gSXQgc2hvdWxkIG5vdCBiZSBhIGNvcHkKb2YgY292ZXIgbGV0dGVyLiBJZiB5b3UgZml4
IHRoYXQgZm9yIGV2ZXJ5IHBhdGNoIHlvdSBjYW4gYWRkCiJSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4iIHRvIGFsbCBvZiB0aGVtLgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
