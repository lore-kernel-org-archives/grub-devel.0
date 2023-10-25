Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E70EC07545
	for <grub-devel@archiver.kernel.org>; Wed, 25 Oct 2023 12:15:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qvcmh-00013R-Ef; Wed, 25 Oct 2023 08:14:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qvcmd-0000zL-IO
 for grub-devel@gnu.org; Wed, 25 Oct 2023 08:14:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qvcma-00009J-8d
 for grub-devel@gnu.org; Wed, 25 Oct 2023 08:14:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50824 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195207AbjJYMOj (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Oct 2023 14:14:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Oct 2023 14:14:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Qiumiao Zhang <zhangqiumiao1@huawei.com>
Cc: grub-devel@gnu.org, fengtao40@huawei.com, yanan@huawei.com
Subject: Re: [PATCH] util/grub-mount: Check file path sanity
Message-ID: <20231025121438.rxahlnen6muxypvs@tomti.i.net-space.pl>
References: <20231025035457.1342-1-zhangqiumiao1@huawei.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231025035457.1342-1-zhangqiumiao1@huawei.com>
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

T24gV2VkLCBPY3QgMjUsIDIwMjMgYXQgMTE6NTQ6NTdBTSArMDgwMCwgUWl1bWlhbyBaaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBJbiBncnViLW1vdW50LmMsIHRoZSBmdW5jdGlvbiBhcmdw
X3BhcnNlcigpIGxhY2tzIGEgY2hlY2sgb24gdGhlIHNhbml0eSBvZiB0aGUKPiBmaWxlIHBhdGgg
d2hlbiBwYXJzaW5nIHBhcmFtZXRlcnMuIFRoaXMgcmVzdWx0cyBpbiBhIHNlZ21lbnRhdGlvbiBm
YXVsdCBpZiBhCj4gcGFydGl0aW9uIGlzIG1vdW50ZWQgdG8gYSBub24tZXhpc3RlbnQgcGF0aC4K
Pgo+IFNpZ25lZC1vZmYtYnk6IFFpdW1pYW8gWmhhbmcgPHpoYW5ncWl1bWlhbzFAaHVhd2VpLmNv
bT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
