Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5599C30633
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 15:07:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWeaS-0002dy-G3; Thu, 17 Aug 2023 11:07:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qWeaQ-0002di-S4
 for grub-devel@gnu.org; Thu, 17 Aug 2023 11:06:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qWeaO-0005lz-BQ
 for grub-devel@gnu.org; Thu, 17 Aug 2023 11:06:58 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34808 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188867AbjHQPGt (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Aug 2023 17:06:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Aug 2023 17:06:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com
Subject: Re: [PATCH v5 00/20] Automatic Disk Unlock with TPM2
Message-ID: <20230817150647.ivzdmkog3g576c4s@tomti.i.net-space.pl>
References: <20230817031010.5299-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230817031010.5299-1-glin@suse.com>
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

SGV5LAoKT24gVGh1LCBBdWcgMTcsIDIwMjMgYXQgMTE6MDk6NTBBTSArMDgwMCwgR2FyeSBMaW4g
d3JvdGU6Cj4gR0lUIHJlcG8gZm9yIHY1OiBodHRwczovL2dpdGh1Yi5jb20vbGNwL2dydWIyL3Ry
ZWUvdHBtMi11bmxvY2stdjUKPgo+IFRoaXMgcGF0Y2ggc2VyaWVzIGlzIGJhc2VkIG9uICJBdXRv
bWF0aWMgVFBNIERpc2sgVW5sb2NrIigqMSkgcG9zdGVkIGJ5Cj4gSGVybmFuIEdhdHRhIHRvIGlu
dHJvZHVjZSB0aGUga2V5IHByb3RlY3RvciBmcmFtZXdvcmsgYW5kIFRQTTIgc3RhY2sKPiB0byBH
UlVCMiwgYW5kIHRoaXMgY291bGQgYmUgYSB1c2VmdWwgZmVhdHVyZSBmb3IgdGhlIHN5c3RlbXMg
dG8KPiBpbXBsZW1lbnQgZnVsbCBkaXNrIGVuY3J5cHRpb24uCgpUaGFua3MgZm9yIHRoZSBwYXRj
aGVzLiBUaG91Z2ggSSBkbyBub3QgY29uc2lkZXIgdGhlbSBhcyByZWxlYXNlIG1hdGVyaWFsLgpJ
IHdpbGwgcmV2aWV3IHRoZSBwYXRjaCBzZXQgYWZ0ZXIgdGhlIEdSVUIgMi4xMiByZWxlYXNlLgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
