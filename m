Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB1C1E71D4F
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 16:15:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoQzw-0001Jt-0D; Thu, 05 Oct 2023 12:14:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoQzs-0001JR-UL
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:14:45 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoQzr-0002pU-DU
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:14:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33958 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2204620AbjJEQOf (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Oct 2023 18:14:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Oct 2023 18:14:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Chris Coulson <chris.coulson@canonical.com>,
 Peter Jones <pjones@redhat.com>
Subject: Re: [RFC PATCH] efi: Disable stack smashing protection on
 grub_efi_init()
Message-ID: <20231005161434.qwkw37l3dsmkceii@tomti.i.net-space.pl>
References: <20230718054714.3090126-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230718054714.3090126-1-development@efficientek.com>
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

T24gVHVlLCBKdWwgMTgsIDIwMjMgYXQgMTI6NDc6MTRBTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gR0NDIGlzIGVsZWN0aW5nIHRvIGluc3RydW1lbnQgZ3J1Yl9lZmlfaW5pdCgpIHRv
IGdpdmUgaXQgc3RhY2sgc21hc2hpbmcKPiBwcm90ZWN0aW9uIHdoZW4gY29uZmlndXJpbmcgd2l0
aCAtLWVuYWJsZS1zdGFjay1wcm90ZWN0b3Igb24gdGhlIHg4Nl82NC1lZmkKPiB0YXJnZXQuIElu
IHRoZSBmdW5jdGlvbiBwcm9sb2d1ZSwgdGhlIGNhbmFyeSBhdCB0aGUgdG9wIG9mIHRoZSBzdGFj
ayBmcmFtZQo+IGlzIHNldCB0byB0aGUgdmFsdWUgb2YgdGhlIHN0YWNrIGd1YXJkLiBBbmQgaW4g
dGhlIGVwaWxvZ3VlLCB0aGUgY2FuYXJ5IGlzCj4gY2hlY2tlZCB0byB2ZXJpZnkgaWYgaXQgaXMg
ZXF1YWwgdG8gdGhlIGd1YXJkIGFuZCBpZiBub3QgdG8gY2FsbCB0aGUgc3RhY2sKPiBjaGVjayBm
YWlsIGZ1bmN0aW9uLiBUaGUgaXNzdWUgaXMgdGhhdCBncnViX2VmaV9pbml0KCkgc2V0cyB1cCB0
aGUgZ3VhcmQKPiBieSBpbml0aWFsaXppbmcgaXQgd2l0aCByYW5kb20gYnl0ZXMsIGlmIHRoZSBm
aXJtd2FyZSBzdXBwb3J0cyB0aGUgUk5HCj4gcHJvdG9jb2wuIFNvIGluIGl0cyBwcm9sb2d1ZSB0
aGUgY2FuYXJ5IHdpbGwgYmUgc2V0IHdpdGggdGhlIHZhbHVlIG9mIHRoZQo+IHVuaW5pdGlhbGl6
ZWQgZ3VhcmQsIGxpa2VseSBOVUxMIGJ5dGVzLiBUaGVuIHRoZSBndWFyZCBpcyBpbml0aWFsaXpl
ZCwgYW5kCj4gZmluYWxseSB0aGUgZXBpbG9ndWUgY2hlY2tzIHRoZSBjYW5hcnkgYWdhaW5zdCB0
aGUgZ3VhcmQsIHdoaWNoIHdpbGwgYWxtb3N0Cj4gY2VydGFpbmx5IGJlIGRpZmZlcmVudC4gVGhp
cyBjYXVzZXMgdGhlIGNvZGUgcGF0aCBmb3IgYSBzbWFzaGVkIHN0YWNrIHRvIGJlCj4gdGFrZW4s
IGNhdXNpbmcgdGhlIG1hY2hpbmUgdG8gcHJpbnQgb3V0IGEgbWVzc2FnZSB0aGF0IHN0YWNrIHNt
YXNoaW5nIHdhcwo+IGRldGVjdGVkLCB3YWl0IDUgc2Vjb25kcywgYW5kIHRoZW4gcmVib290LiBE
aXNhYmxlIGdydWJfZWZpX2luaXQoKQo+IGluc3RydW1lbnRhdGlvbiBzbyB0aGVyZSBpcyBubyBz
dGFjayBzbWFzaGluZyBmYWxzZSBwb3NpdGl2ZSBnZW5lcmF0ZWQuCj4KPiBTaWduZWQtb2ZmLWJ5
OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgoKUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
