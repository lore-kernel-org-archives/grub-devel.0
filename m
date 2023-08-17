Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84431C3065A
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 15:47:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWfDW-0002BN-Re; Thu, 17 Aug 2023 11:47:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qWfDV-0002B7-6Q
 for grub-devel@gnu.org; Thu, 17 Aug 2023 11:47:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qWfDT-0007Kw-2i
 for grub-devel@gnu.org; Thu, 17 Aug 2023 11:47:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34830 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198321AbjHQP2a (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Aug 2023 17:28:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Aug 2023 17:28:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Add serial test
Message-ID: <20230817152829.veakoox3imyrmf7n@tomti.i.net-space.pl>
References: <cover.1692070122.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1692070122.git.development@efficientek.com>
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

T24gTW9uLCBBdWcgMTQsIDIwMjMgYXQgMTA6MzM6NTBQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gUHJldHR5IHNlbGYgZXhwbGFuYXRvcnkuIFRoZSBmaXJzdCBwYXRjaCBhbGxvd3Mg
ZXhwbGljaXRseSB0ZWxsaW5nIGdydWItc2hlbGwKPiB3aGljaCB0ZXJtaW5hbCBvdXRwdXQgZGV2
aWNlIHRvIHVzZSBzbyB3ZSBjYW4gdGVzdCB0aGF0IHRoZSByaWdodCBieXRlcyBhcmUKPiBnZXR0
aW5nIHdyaXR0ZW4gdGhlcmUuIFRoZSBzZWNvbmQgcGF0Y2gsIHdoaWNoIGlzIHRoZSBzZXJpYWwg
dGVzdCwgcnVucwo+IGdydWItc2hlbGwgb25jZSBiZWZvcmUgdGhlIHJlYWwgdGVzdCB0byBpZGVu
dGlmeSB0aGUgUENJIGlkIG9mIHRoZSBzZXJpYWwKPiBkZXZpY2UgdGhhdCBzaG91bGRiZSB1c2Vk
IGluIHRoZSByZWFsIHRlc3QuIFRoaXMgaXMgbmVlZGVkIGJlY2F1c2UgdGhlIGlkCj4gdmFyeXMg
YWNyb3NzIHRhcmdldHMuCj4KPiBHbGVubgo+Cj4gR2xlbm4gV2FzaGJ1cm4gKDIpOgo+ICAgdGVz
dHMvdXRpbC9ncnViLXNoZWxsOiBBbGxvdyBleHBsaWNpdGx5IHVzaW5nIG90aGVyIHNlcmlhbCBw
b3J0cyBmb3IKPiAgICAgb3V0cHV0Cj4gICB0ZXN0czogQWRkIHNlcmlhbF90ZXN0CgpGb3IgYm90
aCBwYXRjaGVzIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPi4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
