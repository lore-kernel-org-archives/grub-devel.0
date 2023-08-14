Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3835FC04A94
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 14:07:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVYEL-0008BZ-Gd; Mon, 14 Aug 2023 10:07:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qVYEI-0008A3-Aq
 for grub-devel@gnu.org; Mon, 14 Aug 2023 10:07:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qVYEG-0000ts-Om
 for grub-devel@gnu.org; Mon, 14 Aug 2023 10:07:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50042 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198091AbjHNOH3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 14 Aug 2023 16:07:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 14 Aug 2023 16:07:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org,
	Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] archelp: If path given to grub_archelp_dir is not a
 directory return error
Message-ID: <20230814140728.bwv7lus456s4ctnn@tomti.i.net-space.pl>
References: <20230814060341.1858840-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230814060341.1858840-1-development@efficientek.com>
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

T24gTW9uLCBBdWcgMTQsIDIwMjMgYXQgMDE6MDM6NDFBTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gU3BlY2lmaWNhbGx5LCByZXR1cm4gR1JVQl9FUlJfQkFEX0ZJTEVfVFlQRSBiZWNh
dXNlIHRoaXMgaXMgd2hhdCBpcwo+IGV4cGVjdGVkIGJ5IHRoZSBscyBjb21tYW5kIHdoZW4gaXQg
aXMgZ2l2ZW4gYSBwYXRoIHRvIGEgbm9uLWRpcmVjdG9yeS4KPiBUaGlzIGZpeGVzIGEgYnVnIHdo
ZXJlIGNhbGxpbmcgbHMgd2l0aCBhIGxpc3Qgb2Ygbm9uLWRpcmVjdG9yeSBwYXRocwo+IG91dHB1
dHMgYSBibGFuayBsaW5lIGZvciBlYWNoIHN1Y2ggYXJndW1lbnQuCj4KPiBTaWduZWQtb2ZmLWJ5
OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgoKUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
