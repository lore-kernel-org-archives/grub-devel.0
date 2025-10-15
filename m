Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F683CCD194
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 15:11:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v939a-0003cS-GB; Wed, 15 Oct 2025 11:11:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v939V-0003br-RN
 for grub-devel@gnu.org; Wed, 15 Oct 2025 11:10:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v939O-0002xy-Nc
 for grub-devel@gnu.org; Wed, 15 Oct 2025 11:10:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46110 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1042154AblJOPKq (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 15 Oct 2025 17:10:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 15 Oct 2025 17:10:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrea Postiglione <andrea.postiglione@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: grub argon2 gpl rewrite
Message-ID: <20251015151045.j5hr75naqw4ox6xl@tomti.i.net-space.pl>
References: <CAC276c=G6TS7kOB=3O4Pz8q8M4rFHaw21YKQ+o3_PWsLzzoGWQ@mail.gmail.com>
 <20251014141931.67vjwyxcrtqryz2u@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251014141931.67vjwyxcrtqryz2u@tomti.i.net-space.pl>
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

T24gVHVlLCBPY3QgMTQsIDIwMjUgYXQgMDQ6MTk6MzFQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IEhpIEFuZHJlYSwKPgo+IE9uIE1vbiwgT2N0IDEzLCAyMDI1IGF0IDA2OjE4OjM4UE0g
KzAyMDAsIEFuZHJlYSBQb3N0aWdsaW9uZSB3cm90ZToKPiA+IEhpLAo+ID4gcGxlYXNlIGNhbiB5
b3UgdHJ5IHRoZXNlIHBhdGNoIGlmIGl0IGNhbiBoZWxwIHlvdQo+Cj4gRllJLCBJIGFtIGxvb2tp
bmcgYXQgdGhpcyBwYXRjaCBzZXQ6Cj4gICBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRl
dmVsLzIwMjUwOTAyMDcxODA1LjI1ODQtMS1nbGluQHN1c2UuY29tLwo+Cj4gUGxlYXNlIHRlc3Qg
aXQgaWYgeW91IGNhbi4KCkxhdGVzdCB2ZXJzaW9uIGlzIGF2YWlsYWJsZSBoZXJlOgogIGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvMjAyNTEwMTUwMzAwMjguMjI0NTEtMS1nbGlu
QHN1c2UuY29tLwoKSSBhbSBnb2luZyB0byBtZXJnZSBpdCBuZXh0IHdlZWsuLi4KCkRhbmllbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
