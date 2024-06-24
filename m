Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 476EEC2BD09
	for <grub-devel@archiver.kernel.org>; Mon, 24 Jun 2024 15:56:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sLm3R-0005AF-DM; Mon, 24 Jun 2024 11:56:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sLm3O-00059P-Vs
 for grub-devel@gnu.org; Mon, 24 Jun 2024 11:56:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sLm3N-0005HC-G1
 for grub-devel@gnu.org; Mon, 24 Jun 2024 11:56:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42494 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2232962AbkFXP4Y (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Jun 2024 17:56:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Jun 2024 17:56:23 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: Re: [PATCH v4 02/10] modules: strip .llvm_addrsig sections and
 similar.
Message-ID: <20240624155623.gjcpwnirns4ashyw@tomti.i.net-space.pl>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
 <20240612155713.2195958-3-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612155713.2195958-3-mate.kukri@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDQ6NTc6MDVQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBGcm9tOiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Cj4KPiBDdXJyZW50bHkg
Z3J1YiBtb2R1bGVzIGJ1aWx0IHdpdGggY2xhbmcgb3IgZ2NjIGhhdmUgc2V2ZXJhbCBzZWN0aW9u
cwo+IHdoaWNoIHdlIGRvbid0IGFjdHVhbGx5IG5lZWQgb3Igc3VwcG9ydC4KPgo+IFdlIGFscmVh
ZHkgaGF2ZSBhIGxpc3Qgb2Ygc2VjdGlvbiB0byBza2lwIGluIGdlbm1vZC5zaCwgYW5kIHRoaXMg
cGF0Y2gKPiBhZGRzIHRoZSBmb2xsb3dpbmcgc2VjdGlvbnMgdG8gdGhhdCBsaXN0IChhcyB3ZWxs
IGFzIGEgZmV3IG5ld2xpbmVzKToKPgo+IC5ub3RlLmdudS5wcm9wZXJ0eQo+IC5sbHZtKgo+Cj4g
Tm90ZSB0aGF0IHRoZSBnbG9iIHRoZXJlIHdvbid0IHdvcmsgd2l0aG91dCBhIG5ldyBlbm91Z2gg
bGlua2VyLCBidXQgdGhlCj4gZmFpbHVyZSBpcyBqdXN0IHJldmVyc2lvbiB0byB0aGUgc3RhdHVz
IHF1bywgc28gdGhhdCdzIG5vdCBhIGJpZyBwcm9ibGVtLgo+Cj4gU2lnbmVkLW9mZi1ieTogUGV0
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1F
aWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUuY29tPgo+IFNpZ25lZC1vZmYtYnk6IE1hdGUg
S3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KPiBSZXZpZXdlZC1CeTogVmxhZGltaXIg
U2VyYmluZW5rbwoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
