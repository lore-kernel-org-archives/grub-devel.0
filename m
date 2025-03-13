Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7EC33C282DE
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 13:49:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsiwI-0007Wu-P0; Thu, 13 Mar 2025 09:49:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsiwH-0007Wi-Is
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:49:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsiwG-0002LZ-5D
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:49:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57504 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198127AblCMNtb (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 14:49:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 14:49:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Subject: Re: [PATCH v3 02/10] tpm2_key_protector: Add 'tpm2_dump_pcr' command
Message-ID: <20250313134929.bm6evnl23gavthzd@tomti.i.net-space.pl>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-3-glin@suse.com>
 <20250313134525.zlmwojkrpvmtw3t7@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250313134525.zlmwojkrpvmtw3t7@tomti.i.net-space.pl>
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

T24gVGh1LCBNYXIgMTMsIDIwMjUgYXQgMDI6NDU6MjVQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgSmFuIDEzLCAyMDI1IGF0IDExOjA3OjA1QU0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gVGhlIHVzZXIgbWF5IG5lZWQgdG8gaW5zcGVjdCB0
aGUgVFBNIDIuMCBQQ1IgdmFsdWVzIHdpdGggdGhlIEdSVUIgc2hlbGwsCj4gPiBzbyB0aGUgbmV3
ICd0cG0yX2R1bXBfcGNyJyBjb21tYW5kIGlzIGFkZGVkIHRvIHByaW50IGFsbCBQQ1JzIG9mIHRo
ZQo+ID4gc3BlY2lmaWVkIGJhbmsuCj4KPiBQbGVhc2UgdXBkYXRlIGEgZG9jdW1lbnRhdGlvbiBh
cyB3ZWxsLgoKVWdoLi4uIFNvcnJ5LCBub3cgSSBjYW4gc2VlIHRoZSBkb2NzIHVwZGF0ZSBpbiBu
ZXh0IHBhdGNoLiBQbGVhc2UgbWVyZ2UKaXQgd2l0aCB0aGlzIG9uZS4gRmVlbCBmcmVlIHRvIGFk
ZCBteSBSQiB0byB0aGlzIHBhdGNoIGlmIHlvdSBkbyB0aGF0LgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
