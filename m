Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45CD2C4332F
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 17:05:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r031c-0007vr-6P; Mon, 06 Nov 2023 12:04:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r031Q-0007uW-Vz
 for grub-devel@gnu.org; Mon, 06 Nov 2023 12:04:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r031O-0005CT-SZ
 for grub-devel@gnu.org; Mon, 06 Nov 2023 12:04:19 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60244 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203138AbjKFREN (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 6 Nov 2023 18:04:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 6 Nov 2023 18:04:10 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] acpi: Mark MADT entries as packed.
Message-ID: <20231106170410.bnm6lb6qz763brzk@tomti.i.net-space.pl>
References: <CAEaD8JMLsYauLmh46t8vcVTf8cdMV0LVbfOLD3+GVuAyi4-KrQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMLsYauLmh46t8vcVTf8cdMV0LVbfOLD3+GVuAyi4-KrQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgMDg6MjA6MTRQTSArMDEwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gRnJvbSA5ZDAzYWIwNGRmM2I3MjMwNThmYjBiN2MzMDU3
NmUxMzMwY2JhZDVkIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+IEZyb206IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IERhdGU6IFR1ZSwgMzEgT2N0IDIwMjMgMTg6
Mjc6MTkgKzAxMDAKPiBTdWJqZWN0OiBbUEFUQ0hdIGFjcGk6IE1hcmsgTUFEVCBlbnRyaWVzIGFz
IHBhY2tlZC4KPgo+IE5vIGFsaWdubWVudCBpcyBndWFyYW50ZWVkIGFuZCBpbiBmYWN0IG9uIG15
IGlhNjQgc2FwaWMgaXMgYWxpZ25lZAo+IHRvIDQgYnl0ZXMgaW5zdGVhZCBvZiA4IGFuZCBjYXVz
ZXMgYSB0cmFwLiBJdCBhZmZlY3RzIG9ubHkgcmFyZWx5IHVzZWQKPiBsc2FjcGkgY29tbWFuZCBh
bmQgc28gd2VudCB1bm5vdGljZWQuCgpBdCBsZWFzdCB5b3UgbWlzc2VkIGdydWJfYWNwaV9tYWR0
X2VudHJ5X2hlYWRlciBzdHJ1Y3QuIEl0IHNob3VsZCBoYXZlCnBhY2tlZCBhdHRyaWJ1dGUgdG9v
LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
