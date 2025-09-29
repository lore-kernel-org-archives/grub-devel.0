Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84486CAC5B0
	for <grub-devel@archiver.kernel.org>; Mon, 29 Sep 2025 11:08:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3BjL-0001Gi-IJ; Mon, 29 Sep 2025 07:07:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3BjF-0001GB-7y
 for grub-devel@gnu.org; Mon, 29 Sep 2025 07:07:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3Bj6-0004tP-1b
 for grub-devel@gnu.org; Mon, 29 Sep 2025 07:07:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34370 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1845762AblI2LHL (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 29 Sep 2025 13:07:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 29 Sep 2025 13:07:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Leo Sandoval <lsandova@redhat.com>
Subject: Re: [PATCH v2 1/2] Make grub_error() more verbose
Message-ID: <20250929110710.xkjyxbj7qupje7gv@tomti.i.net-space.pl>
References: <20250923233332.2748851-1-lsandova@redhat.com>
 <CAEaD8JPUwQq_Cs9R0AmBe2Y-BUdx9wuWRHC87CqJv728HmLQ6Q@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JPUwQq_Cs9R0AmBe2Y-BUdx9wuWRHC87CqJv728HmLQ6Q@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCBTZXAgMjQsIDIwMjUgYXQgMTA6NTU6MTFQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gV2hhdCBpcyB0aGUgaW5mbHVlbmNlIG9uIGNvcmUuaW1n
IHNpemUgb24gaTM4Ni1wYz8gQXJlIHdlIHN0aWxsIHdpdGhpbiBvdXIKPiBwcm9taXNlcyBmb3Ig
c3VwcG9ydGluZyAzMUsgZ2FwcyB3aXRoIHNpbXBsZSBjb25maWc/CgpWbGFkaW1pciwgbG9uZyB0
aW1lIGFnbyB3ZSBzdGF0ZWQgdGhhdCB0aGlzIHNldHVwIGlzIG5vdCByZWNvbW1lbmRlZCBbMV0K
YW5kIEkgdGhpbmsgd2Ugc2hvdWxkIG5vdCBjYXJlIGFib3V0IGl0IGJlY2F1c2Ugc2ltcGx5IGl0
IG1ha2VzIEdSVUIKbWFpbnRhaW5lcnMgYW5kIGRldmVsb3BlcnMgbGl2ZSBtb3JlIGRpZmZpY3Vs
dC4gQWRkaXRpb25hbGx5LCBJSVJDIHdlIGF0CmxlYXN0IG9uY2UgdGFsa2VkIGFib3V0IHRoYXQg
YXQgRk9TREVNIGR1cmluZyBHUlVCIFByb2plY3QgU3RhdHVzIFVwZGF0ZQpwcmVzZW50YXRpb24u
IFNvLCBJIGFtIGFnYWluc3QgbWFraW5nIGNvbmRpdGlvbmFsIGJ1aWxkcyBvciBvdGhlciB0cmlj
a3MKdG8gc3VwcG9ydCBvdXRkYXRlZCBjb25maWdzLiBJIHRoaW5rIHdlIHNob3VsZCB0YWtlIExl
bydzIHBhdGNoIGFzIGlzLgoKRGFuaWVsCgpbMV0gaHR0cHM6Ly93d3cuZ251Lm9yZy9zb2Z0d2Fy
ZS9ncnViL21hbnVhbC9ncnViL2dydWIuaHRtbCNCSU9TLWluc3RhbGxhdGlvbgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
