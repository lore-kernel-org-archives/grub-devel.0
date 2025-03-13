Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EB627C282DE
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 13:09:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsiIg-0004Ht-1h; Thu, 13 Mar 2025 09:08:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsiIc-0004GH-7B
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:08:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsiIa-0006aA-Lg
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:08:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57424 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198127AblCMNIW (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 14:08:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 14:08:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Yann Diorcet <diorcet.yann@gmail.com>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org
Subject: Re: [PATCH] key_protector: Add systemd TPM2 Key Protector
Message-ID: <20250313130819.ddcmc7bpyvnar2y5@tomti.i.net-space.pl>
References: <b2ad8baf-ea16-4922-b805-15165e3024c3@gmail.com>
 <l6zssztduyxf3gehm4urfztksnlyzsrmsdmuw4dyocdbz7a3rl@5dlysbbxudv7>
 <CACPcEYntq-VwBDKVO830ogp1LWtYrazKdpz94wcY2TSo7DWa+w@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CACPcEYntq-VwBDKVO830ogp1LWtYrazKdpz94wcY2TSo7DWa+w@mail.gmail.com>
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

T24gV2VkLCBNYXIgMTIsIDIwMjUgYXQgMDg6NDA6MzZBTSArMDEwMCwgWWFubiBEaW9yY2V0IHdy
b3RlOgo+IEdvb2QgaWRlYSwgSSB3aWxsIHJld29yayB0aGUgcGF0Y2ggd2l0aCB0aGUgZmV3IG1v
ZGlmaWNhdGlvbnMgdGhhdCBJIHRhbGtlZAo+IGFib3V0LgoKSWYgeW91IGFyZSBnb2luZyB0byBk
byB0aGF0IG1heSBJIGFzayB5b3UgdG8gc3BsaXQgdGhpcyBwYXRjaCBpbnRvCnNtYWxsZXIgb25l
cyBkb2luZyBvbmx5IG9uZSBsb2dpY2FsIHRoaW5nIGF0IGEgdGltZT8KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
