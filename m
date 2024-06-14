Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 552A9C27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 17:12:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sIATP-0007s7-SJ; Fri, 14 Jun 2024 13:12:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sIATH-0007rM-HL
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:12:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sIATG-0001WM-68
 for grub-devel@gnu.org; Fri, 14 Jun 2024 13:12:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37590 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170355AbkFNRMN (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jun 2024 19:12:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jun 2024 19:12:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Tony Jones <tonyj@suse.com>
Subject: Re: [PATCH] ofnet: Remove 200 ms timeout in get_card_packet to
 reduce input latency
Message-ID: <20240614171212.7nwkkygjd7vitvne@tomti.i.net-space.pl>
References: <20240506023422.6891-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240506023422.6891-1-mchang@suse.com>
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

T24gTW9uLCBNYXkgMDYsIDIwMjQgYXQgMTA6MzQ6MjJBTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBXaGVuIGdydWIgaW1hZ2UgaXMgbmV0Ym9vdGVkIG9uIHBw
YzY0bGUsIHRoZSBrZXlib2FyZCBpbnB1dCBleGhpYml0cwo+IHNpZ25pZmljYW50IGxhdGVuY3ks
IHJlcG9ydHMgZXZlbiBzYXkgdGhhdCBjaGFyYWN0ZXJzIGFyZSBwcm9jZXNzZWQKPiBhYm91dCBv
bmNlIHBlciBzZWNvbmQuIFRoaXMgaXNzdWUgbWFrZXMgaW50ZXJhY3RpdmVseSB0cnlpbmcgdG8g
ZGVidWcgYQo+IHBwYzY0bGUgY29uZmlnIHZlcnkgZGlmZmljdWx0Lgo+Cj4gSXQgc2VlbXMgdGhh
dCB0aGUgbGF0ZW5jeSBpcyBsYXJnZWx5IGNhdXNlZCBieSBhIDIwMCBtcyB0aW1lb3V0IGluIHRo
ZQo+IGlkbGUgZXZlbnQgbG9vcCwgZHVyaW5nIHdoaWNoIHRoZSBuZXR3b3JrIGNhcmQgaW50ZXJm
YWNlIGlzIGNvbnNpc3RlbnRseQo+IHBvbGxlZCBmb3IgaW5jb21pbmcgcGFja2V0cy4gT2Z0ZW4s
IG5vIHBhY2tldHMgYXJyaXZlIGR1cmluZyB0aGlzCj4gcGVyaW9kLCBzbyB0aGUgdGltZW91dCBu
ZWFybHkgYWx3YXlzIGV4cGlyZXMsIHdoaWNoIGJsb2NrcyB0aGUgcmVzcG9uc2UKPiB0byBrZXkg
aW5wdXRzLgo+Cj4gRnVydGhlcm1vcmUsIHRoaXMgMjAwIG1zIHRpbWVvdXQgbWlnaHQgbm90IG5l
ZWQgdG8gYmUgZW5mb3JjZWQgYXQgdGhpcwo+IGJhc2ljIGxheWVyLCBjb25zaWRlcmluZyB0aGF0
IGdydWIgcGVyZm9ybXMgc3luY2hyb25vdXMgcmVhZHMgYW5kIGl0cwo+IHRpbWVvdXQgbWFuYWdl
bWVudCBpcyBhY3R1YWxseSBoYW5kbGVkIGJ5IGhpZ2hlciBsYXllcnMsIG5vdCBkaXJlY3RseSBp
bgo+IHRoZSBjYXJkIGluc3RhbmNlLiBBZGRpdGlvbmFsbHksIHRoZSBpZGxlIHBvbGxpbmcsIHdo
aWNoIHJlYWN0cyB0bwo+IHVuc29saWNpdGVkIHBhY2tldHMgbGlrZSBJQ01QIGFuZCBTTEFBQywg
d291bGQgYmUgZmluZSBhdCBhIGxlc3MKPiBmcmVxdWVudCBwb2xsaW5nIGludGVydmFsLCByYXRo
ZXIgdGhhbiBuZWVkaW5nIGEgdGltZW91dCBmb3IgcmVjZWl2aW5nIGEKPiByZXNwb25zZS4KPgo+
IEZvciB0aGVzZSByZWFzb25zLCB3ZSBiZWxpZXZlIHRoZSB0aW1lb3V0IGluIGdldF9jYXJkX3Bh
Y2tldCBzaG91bGQgYmUKPiBlZmZlY3RpdmVseSByZW1vdmVkLiBBY2NvcmRpbmcgdG8gdGVzdCBy
ZXN1bHRzLCB0aGUgZGVsYXkgaGFzCj4gZGlzYXBwZWFyZWQsIGFuZCBpdCBpcyBub3cgbXVjaCBl
YXNpZXIgdG8gdXNlIGludGVyYWN0aXZlbHkuCj4KPiBTaWduZWQtT2ZmLWJ5OiBNaWNoYWVsIENo
YW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gVGVzdGVkLWJ5OiBUb255IEpvbmVzIDx0b255akBzdXNl
LmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
PgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
