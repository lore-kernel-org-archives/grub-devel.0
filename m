Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A44DC021B8
	for <grub-devel@archiver.kernel.org>; Wed, 26 Feb 2025 13:39:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tnHd3-0001oh-W9; Wed, 26 Feb 2025 08:39:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tnHd1-0001o8-Ak
 for grub-devel@gnu.org; Wed, 26 Feb 2025 08:39:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tnHd0-0002eH-07
 for grub-devel@gnu.org; Wed, 26 Feb 2025 08:39:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34382 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2258237AblBZNjH (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 26 Feb 2025 14:39:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 26 Feb 2025 14:39:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?utf-8?B?5q615Lqa5YuH?= <duanyayong@bytedance.com>
Cc: grub-devel@gnu.org, shekairui@bytedance.com,
 jinke.fan@bytedance.com, huchunhua.435@bytedance.com,
 likunkun.123@bytedance.com, Li Yongqiang <liyongqiang@huaqin.com>,
 Sun Ming <simon.sun@huaqin.com>
Subject: Re: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
 unserialized rdtsc
Message-ID: <20250226133906.y2akicmvuovpkwdk@tomti.i.net-space.pl>
References: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
 <20241209064832.87166-1-duanyayong@bytedance.com>
 <20241219194736.pi42bgabi5bracrq@tomti.i.net-space.pl>
 <CAOfAXCEXCQq5r7wfvyxoyZNfDtgmG-oYxiZESBY+rAaGgbLFhQ@mail.gmail.com>
 <CAOfAXCEEH1gC+NbG+9_w3fYgg3pCUs+Wf4HHQCCdMcxqZesOUQ@mail.gmail.com>
 <20250225153458.j6yfl6jpxzew4dsh@tomti.i.net-space.pl>
 <CAOfAXCGRmF-0pV2qbRR7m4G+pifHe4UywACyU_=C6xmOc3g_SA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOfAXCGRmF-0pV2qbRR7m4G+pifHe4UywACyU_=C6xmOc3g_SA@mail.gmail.com>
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

T24gVHVlLCBGZWIgMjUsIDIwMjUgYXQgMDc6MTk6NThQTSAtMDgwMCwg5q615Lqa5YuHIHZpYSBH
cnViLWRldmVsIHdyb3RlOgo+IEhpLMKgCj4KPiBUaGF0J3MgYWxyaWdodCEKPiBNYXkgSSBrbm93
IGlmIHRoZSBmaXJzdCBwYXRjaCBpcyBhbGxvd2VkIHRvIGJlIG1lcmdlZD8gQW5kIGhvdyBsb25n
IHdpbGwgaXQgYmUKPiBtZXJnZWQgYXBwcm94aW1hdGVsee+8nwo+IFNvIHRoYXQgSSBjYW4gdHJh
Y2sgaXQgYWZ0ZXIgdGhhdCB0aW1lISBUaGFua3MhCgpTb3JyeSwgSSB0aG91Z2h0IHRoZSBmaXJz
dCBwYXRjaCBpcyBlYXJsaWVyIHZlcnNpb24gb2YgdGhlIHNlY29uZC4KQm90aCB3aWxsIGJlIG1l
cmdlZCBieSB0aGUgZW5kIG9mIHRoaXMgd2Vlay4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
