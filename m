Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09CA3CDB47E
	for <grub-devel@archiver.kernel.org>; Wed, 18 Oct 2023 16:14:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qt90B-0003Jb-N2; Wed, 18 Oct 2023 12:02:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qt903-00035i-8P
 for grub-devel@gnu.org; Wed, 18 Oct 2023 12:02:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qt901-0000AN-7l
 for grub-devel@gnu.org; Wed, 18 Oct 2023 12:02:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48656 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198920AbjJRQCM (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 18 Oct 2023 18:02:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 18 Oct 2023 18:02:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Lidong Chen <lidong.chen@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH 1/1] fs/xfs: Incorrect short form directory data boundary
 check
Message-ID: <20231018160211.3tcv4oank64mco6e@tomti.i.net-space.pl>
References: <20230928223344.4027957-1-lidong.chen@oracle.com>
 <20231016175415.o7o6k3qx2ehkpn5a@tomti.i.net-space.pl>
 <ZS9H5exHL1g3aK37@feynman.vault24.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZS9H5exHL1g3aK37@feynman.vault24.org>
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

T24gVHVlLCBPY3QgMTcsIDIwMjMgYXQgMTA6NTA6MTNQTSAtMDQwMCwgSm9uIERlVnJlZSB3cm90
ZToKPiBPbiBNb24sIE9jdCAxNiwgMjAyMyBhdCAxOTo1NDoxNSArMDIwMCwgRGFuaWVsIEtpcGVy
IHdyb3RlOgo+ID4gSm9uLCBtYXkgSSBhc2sgeW91IHRvIHRha2UgYSBsb29rIGF0IHRoaXMgcGF0
Y2g/IERvZXMgbm90IGl0IGNvbmZsaWN0Cj4gPiB3aXRoIHlvdXIgWEZTIHBhdGNoIFsxXS4KPgo+
IFRoZXkgYXJlIHNpbWlsYXIgYnV0IGRpc3RpbmN0IGNvZGUgcGF0aHMuIFRoaXMgcGF0Y2ggaXMg
Zm9yIHRoZQo+IFhGU19JTk9ERV9GT1JNQVRfSU5PIGNhc2UsIG15IHBhdGNoIGlzIGZvciB0aGUg
WEZTX0lOT0RFX0ZPUk1BVF9FWFQgYW5kCj4gWEZTX0lOT0RFX0ZPUk1BVF9CVFJFRSBjYXNlcy4K
ClRoYW5rcyBmb3IgY2xhcmlmaWNhdGlvbi4gVGhpcyBpcyBtb3JlIG9yIGxlc3Mgd2hhdCBJIGV4
cGVjdGVkLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
