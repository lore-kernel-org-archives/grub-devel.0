Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5EED1D5CCB3
	for <grub-devel@archiver.kernel.org>; Wed, 30 Oct 2024 15:16:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6AQG-0002Fc-W5; Wed, 30 Oct 2024 11:15:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6AQ6-0002FE-Pj
 for grub-devel@gnu.org; Wed, 30 Oct 2024 11:15:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6AQ3-0000mx-CV
 for grub-devel@gnu.org; Wed, 30 Oct 2024 11:15:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53350 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2241538AbkJ3PP2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Oct 2024 16:15:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Oct 2024 16:15:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Valentin Gehrke <valentin.gehrke@kernkonzept.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] loader/multiboot: do not add modules before successful
 download
Message-ID: <20241030151525.kdrjsvphwlayolr3@tomti.i.net-space.pl>
References: <20240823202024.6be556fb@Devinator>
 <20240910130551.jq6rgoq3jjh3ovit@tomti.i.net-space.pl>
 <20240910160915.51e02469@Devinator>
 <20241025135800.6f9c3c17@Devinator>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241025135800.6f9c3c17@Devinator>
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

SGV5LAoKT24gRnJpLCBPY3QgMjUsIDIwMjQgYXQgMDE6NTk6MjVQTSArMDIwMCwgVmFsZW50aW4g
R2VocmtlIHdyb3RlOgo+IEhleSBEYW5pZWwsCj4KPiBkaWQgeW91IGhhdmUgdGltZSB5ZXQgdG8g
Z2l2ZSB0aGUgcGF0Y2ggaW4gbXkgbGFzdCBlbWFpbAo+IGEgdHJ5PyBJIGp1c3Qgd2FudCB0byBt
YWtlIHN1cmUgdGhlIGVtYWlsIGRpZG4ndCBnZXQKPiBvdmVybG9va2VkLgoKU29ycnksIGl0IGxv
b2tzIGl0IGZlbGwgdGhyb3VnaCB0aGUgY3JhY2tzLgoKQW55d2F5LCBJIHRoaW5rIEkgd2FzIGdv
aW5nIHRvIGFzayB5b3UgdG8gdXNlICJnaXQgc2VuZC1lbWFpbCIgdG8gc2VuZAp0aGUgcGF0Y2gu
IFNvLCBwbGVhc2UgZG8uIFlvdSBjYW4gYWRkIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRh
bmllbC5raXBlckBvcmFjbGUuY29tPgp0byB0aGUgcGF0Y2guLi4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
