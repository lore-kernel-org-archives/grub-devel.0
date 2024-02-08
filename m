Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 903FCC4828F
	for <grub-devel@archiver.kernel.org>; Thu,  8 Feb 2024 16:29:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rY7Go-0000UR-VP; Thu, 08 Feb 2024 11:29:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY7Gh-0000RZ-77
 for grub-devel@gnu.org; Thu, 08 Feb 2024 11:28:55 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY7Gf-0004uk-Od
 for grub-devel@gnu.org; Thu, 08 Feb 2024 11:28:54 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47314 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1817660AbkBHQ2v (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Feb 2024 17:28:51 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Feb 2024 17:28:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: Re: [PATCH] Revert "templates: Reinstate unused version comparison
 functions with warning"
Message-ID: <20240208162850.hcsf4lkqubzttbr2@tomti.i.net-space.pl>
References: <20240130125943.3138106-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240130125943.3138106-1-julian.klode@canonical.com>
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

T24gVHVlLCBKYW4gMzAsIDIwMjQgYXQgMDE6NTk6NDNQTSArMDEwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBXZSByZWluc3RhdGVkIHRoZXNlIGZ1bmN0aW9ucyBiZWZvcmUgdGhlIDIu
MTIgcmVsZWFzZSB3aXRoIGEgd2FybmluZwo+IHN1Y2ggdGhhdCB1c2VycyB1cGdyYWRpbmcgdG8g
Mi4xMiB3aG8gaGFkIGN1c3RvbSBzY3JpcHRzIHVzaW5nIHRoZW0KPiB3b3VsZCBub3QgZ2V0IGJy
b2tlbiBpbiB0aGUgdXBncmFkZSwgYW5kIGFncmVlZCB0byByZW1vdmUgdGhlbSBhZnRlcgo+IHRo
ZSAyLjEyIHJlbGVhc2UuIFRoaXMgcmVtb3ZlcyB0aGVtIGFjY29yZGluZ2x5Lgo+Cj4gVGhpcyBy
ZXZlcnRzIGNvbW1pdCBlN2E4MzE5NjNlMzBjNmQ5YzYxMDI3YTk3ZTUwMzg4ODU2YzY4ZDAzLgo+
Cj4gQ2M6IE1hdGhpZXUgRGVzbm95ZXJzIDxtYXRoaWV1LmRlc25veWVyc0BlZmZpY2lvcy5jb20+
Cj4gQ2M6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gU2lnbmVkLW9m
Zi1ieTogSnVsaWFuIEFuZHJlcyBLbG9kZSA8anVsaWFuLmtsb2RlQGNhbm9uaWNhbC5jb20+CgpS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
