Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 48E18CDB483
	for <grub-devel@archiver.kernel.org>; Tue, 17 Oct 2023 14:42:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qslGf-0003E9-Kd; Tue, 17 Oct 2023 10:41:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qslGa-0003Dk-UD
 for grub-devel@gnu.org; Tue, 17 Oct 2023 10:41:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qslGZ-0005MX-9m
 for grub-devel@gnu.org; Tue, 17 Oct 2023 10:41:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38846 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200727AbjJQOls (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 17 Oct 2023 16:41:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 17 Oct 2023 16:41:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH 2/4] lsefi: Add missing static qualifier
Message-ID: <20231017144147.pvbbcqszxpecm4jf@tomti.i.net-space.pl>
References: <CAEaD8JMfBD3W_HRC49P2VmU74Fcc7WaPP+A00Aw3ZocR3hfxjA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMfBD3W_HRC49P2VmU74Fcc7WaPP+A00Aw3ZocR3hfxjA@mail.gmail.com>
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

T24gU2F0LCBPY3QgMDcsIDIwMjMgYXQgMDU6MDU6MTdQTSArMDIwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gRnJvbSAyMTRkZmEwNzM0MzkwZWFhZDI1N2IxMDg5MjEz
ODBlNjgyOTQ0MTVhIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+IEZyb206IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IERhdGU6IFN1biwgMTMgQXVnIDIwMjMgMDk6
MTU6NTQgKzAyMDAKPiBTdWJqZWN0OiBbUEFUQ0ggMi80XSBsc2VmaTogQWRkIG1pc3Npbmcgc3Rh
dGljIHF1YWxpZmllcgo+CgpUaGlzIGlzIHJhcmUgZXhhbXBsZSBvZiBhIHBhdGNoIHdoaWNoIGRv
ZXMgbm90IHJlcXVpcmUgY29tbWl0IG1lc3NhZ2UKZXhjZXB0IGEgc3ViamVjdC4KCj4gU2lnbmVk
LW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+CgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
