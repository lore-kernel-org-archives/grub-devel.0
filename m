Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2510C282DE
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 13:29:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsicC-00013v-Hl; Thu, 13 Mar 2025 09:28:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsic8-00013S-Ho
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:28:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsic6-0000Kp-Vo
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:28:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57476 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2240908AblCMN2j (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 14:28:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 14:28:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] efi: Use shim's loader protocol for EFI image
 verification and loading
Message-ID: <20250313132837.hbjyggrpsae2iubo@tomti.i.net-space.pl>
References: <20250310091222.22102-1-mate.kukri@canonical.com>
 <20250310091222.22102-3-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250310091222.22102-3-mate.kukri@canonical.com>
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

T24gTW9uLCBNYXIgMTAsIDIwMjUgYXQgMDk6MTI6MjJBTSArMDAwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiAtIFVzZSBzaGltIGxvYWRlciBwcm90b2NvbCB0byB2ZXJpZnkgaW1hZ2VzIGluIHRoZSBz
aGltX2xvY2sgdmVyaWZpZXIuCj4gLSBBZGQgQVBJIHRvIGFsbG93IGRvd25zdHJlYW0gY29uc3Vt
ZXJzIHRvIHJlLXVzZSBpbWFnZSBoYW5kbGVzIHByb2R1Y2VkCj4gICBieSB0aGUgdmVyaWZpZXIu
IFRoaXMgaXMgbmVjZXNzYXJ5IHRvIGF2b2lkIGhhdmluZyBpbWFnZXMgbWVhc3VyZWQKPiAgIHR3
aWNlIHRvIHRoZSBUUE0uCj4gLSBSZWdpc3RlciBzaGltIGxvYWRlciBwcm90b2NvbCBhcyBhbiBp
bWFnZSBsb2FkZXIuCgpUaGlzIHN1Z2dlc3RzIHRoYXQgdGhlIHBhdGNoIHNob3VsZCBiZSBzcGxp
dCBpbnRvIHRocmVlIHNlcGFyYXRlIG9uZXMuClBsZWFzZSBkbyB0aGF0LgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
