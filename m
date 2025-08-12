Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9FEFECA0EC4
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 12:25:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulo3y-0007BX-NJ; Tue, 12 Aug 2025 08:25:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulo3q-00078j-8W
 for grub-devel@gnu.org; Tue, 12 Aug 2025 08:25:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ulo3j-0005xv-TF
 for grub-devel@gnu.org; Tue, 12 Aug 2025 08:25:01 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37012 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2271679AblHLMYu (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 12 Aug 2025 14:24:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 12 Aug 2025 14:24:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] relocator: Switch to own page table while moving chunks
Message-ID: <20250812122449.3qh2z4lk3ut35bn2@tomti.i.net-space.pl>
References: <20250811180337.207297-1-phcoder@gmail.com>
 <20250811180337.207297-2-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250811180337.207297-2-phcoder@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gTW9uLCBBdWcgMTEsIDIwMjUgYXQgMDY6MDI6NTRQTSArMDAwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBXZSBuZWVkIHRvIGF2b2lkIGNsb2JlcmluZyBleGlzdGluZyB0YWJsZSBi
ZXR3ZWVuIHN0YXJ0aW5nIG9mIGNodW5rIG1vdmVycwo+IGFuZCB0aGUgbW9tZW50IHdlIGluc3Rh
bGwgdGFyZ2V0IHBhZ2UgdGFibGUuIEdlbmVyYXRlIHRlbXBvcmFyeSB0YWJsZSBmb3IKPiB0aGlz
IHJhdGhlciB0aGFuIGhvcGluZyB0aGF0IHdlIGRvbid0IGNsb2JlciBleGlzdGluZyBvbmUuCj4K
PiBGaXhlcyA2NC1iaXQgR2hvc3RCU0Qgb24gNjQtYml0IEVGSQo+Cj4gU2lnbmVkLW9mZi1ieTog
VmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
