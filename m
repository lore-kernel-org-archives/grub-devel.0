Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 06854C021BF
	for <grub-devel@archiver.kernel.org>; Wed, 26 Feb 2025 13:32:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tnHW2-0008AQ-L7; Wed, 26 Feb 2025 08:31:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tnHVv-00088r-8h
 for grub-devel@gnu.org; Wed, 26 Feb 2025 08:31:51 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tnHVt-00028D-KT
 for grub-devel@gnu.org; Wed, 26 Feb 2025 08:31:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34368 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2258158AblBZNbr (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 26 Feb 2025 14:31:47 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 26 Feb 2025 14:31:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Duan Yayong <duanyayong@bytedance.com>
Cc: grub-devel@gnu.org, shekairui@bytedance.com,
 jinke.fan@bytedance.com, huchunhua.435@bytedance.com,
 likunkun.123@bytedance.com, Li Yongqiang <liyongqiang@huaqin.com>,
 Sun Ming <simon.sun@huaqin.com>
Subject: Re: [PATCH] Bugfix: grub menu gets stuck
Message-ID: <20250226133145.p5ckt5heck6vdglr@tomti.i.net-space.pl>
References: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
 <20241128034825.86394-1-duanyayong@bytedance.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241128034825.86394-1-duanyayong@bytedance.com>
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

T24gVGh1LCBOb3YgMjgsIDIwMjQgYXQgMTE6NDg6MjZBTSArMDgwMCwgRHVhbiBZYXlvbmcgdmlh
IEdydWItZGV2ZWwgd3JvdGU6Cj4gQWRkaW5nICJpZiAoZ3J1Yl90c2NfcmF0ZSA9PSAwKSIganVk
Z2VtZW50IGp1c3QgaW4gY2FzZSBvdGhlciB1bmtub3duCj4gaW5zdHJ1Y3Rpb24gZXhjZXB0aW9u
LCBzbyB0aGF0Cj4gImdydWJfdHNjX2NhbGlicmF0ZV9mcm9tX3BpdHx8Z3J1Yl90c2NfY2FsaWJy
YXRlX2Zyb21fZWZpIiBnZXR0aW5nCj4gImdydWJfdHNjX3JhdGUiIG1ldGhvZHMgaGF2ZSBhIG9w
cG9ydHVuaXR5IHRvIGJlIHBlcmZvcm1lZCBidXQKPiBjYXVzaW5nIGdydWIgbWVudSBzdHVja2lu
Zy4KPgo+IFNpZ25lZC1vZmYtYnk6IER1YW4gWWF5b25nIDxkdWFueWF5b25nQGJ5dGVkYW5jZS5j
b20+Cj4gU2lnbmVkLW9mZi1ieTogTGkgWW9uZ3FpYW5nIDxsaXlvbmdxaWFuZ0BodWFxaW4uY29t
Pgo+IFNpZ25lZC1vZmYtYnk6IFN1biBNaW5nIDxzaW1vbi5zdW5AaHVhcWluLmNvbT4KClJldmll
d2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
