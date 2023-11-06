Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 38591C4332F
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 17:05:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r032g-0000WR-Gi; Mon, 06 Nov 2023 12:05:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r032Z-0000TA-W4
 for grub-devel@gnu.org; Mon, 06 Nov 2023 12:05:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r032X-0005CT-OJ
 for grub-devel@gnu.org; Mon, 06 Nov 2023 12:05:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60252 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2204765AbjKFRF3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 6 Nov 2023 18:05:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 6 Nov 2023 18:05:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] lsefi: Add missing static qualifier
Message-ID: <20231106170527.lfrcwf5vpenus5do@tomti.i.net-space.pl>
References: <CAEaD8JNu51cZ-p7qvXd_neBu-CynE4R7oc5BKsbaWx+Z5YcRHg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JNu51cZ-p7qvXd_neBu-CynE4R7oc5BKsbaWx+Z5YcRHg@mail.gmail.com>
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

T24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgMDg6MjE6MDhQTSArMDEwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gRnJvbSA0MmIwMjZhNjliZGI2OTAyNTQ5OWJhNzYxZjQw
ZDdjYjdlMGExNmQxIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+IEZyb206IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IERhdGU6IFN1biwgMTMgQXVnIDIwMjMgMDk6
MTU6NTQgKzAyMDAKPiBTdWJqZWN0OiBbUEFUQ0hdIGxzZWZpOiBBZGQgbWlzc2luZyBzdGF0aWMg
cXVhbGlmaWVyCj4KPiBrbm93bl9wcm90b2NvbHMgaXNuJ3QgdXNlZCBhbnl3aGVyZSBlbHNlIGFu
ZCBldmVuIG1pc3NlcyBncnViXyBwcmVmaXgsIHNvCj4gbGV0J3MgbWFrZSBpdCBsb2NhbCAoc3Rh
dGljKS4KPgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21h
aWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5j
b20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
