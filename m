Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7CF5CC4332F
	for <grub-devel@archiver.kernel.org>; Mon,  6 Nov 2023 18:17:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r04A7-0008N1-Sr; Mon, 06 Nov 2023 13:17:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r04A6-0008Mq-S6
 for grub-devel@gnu.org; Mon, 06 Nov 2023 13:17:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r04A5-0003uO-E6
 for grub-devel@gnu.org; Mon, 06 Nov 2023 13:17:22 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60664 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2204829AbjKFSRT (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 6 Nov 2023 19:17:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 6 Nov 2023 19:17:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: sebastian@breakpoint.cc
Cc: grub-devel@gnu.org, ailiop@suse.com,
 Andrey Albershteyn <aalbersh@redhat.com>, mlewando@redhat.com
Subject: Re: [PATCH] fs/xfs: add large extent counters incompat feature support
Message-ID: <20231106181717.yhkhdygwdimfr7yc@tomti.i.net-space.pl>
References: <20231026095339.31802-1-ailiop@suse.com>
 <20231026155552.3907026-1-aalbersh@redhat.com>
 <20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl>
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

T24gTW9uLCBPY3QgMzAsIDIwMjMgYXQgMDc6NDg6NDNQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IEhleSwKPgo+IEFkZGluZyBNYXJ0YSBhbmQgU2ViYXN0aWFuLi4uCj4KPiBPbiBUaHUs
IE9jdCAyNiwgMjAyMyBhdCAwNTo1NTo1NFBNICswMjAwLCBBbmRyZXkgQWxiZXJzaHRleW4gd3Jv
dGU6Cj4gPiBoYWhhIHdoYXQgYSBjaGFuY2UhCj4gPgo+ID4gSnVzdCB0b2RheSBJIHdhcyB3b3Jr
aW5nIG9uIHRoZSBzYW1lIHRoaW5nLCBhbmQgaGF2ZSBhbG1vc3QgaWRlbnRpY2FsIHBhdGNoCj4g
PiB3aGljaCBJIHdhcyBhYm91dCB0byBzZW5kIDopCj4gPgo+ID4gVGhlIHBhdGNoIGxvb2tzIGdv
b2QgdG8gbWUuCj4gPiBSZXZpZXdlZC1ieTogQW5kcmV5IEFsYmVyc2h0ZXluIDxhYWxiZXJzaEBy
ZWRoYXQuY29tPgo+Cj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Cj4KPiBNYXJ0YSwgU2ViYXN0aWFuLCBtYXkgSSBhc2sgeW91IHRvIHRlc3QgdGhp
cyBwYXRjaCBhcyB3ZWxsPwoKU2ViYXN0aWFuLCBkaWQgeW91IGhhdmUgYSBjaGFuY2UgdG8gdGVz
dCB0aGlzIHBhdGNoPwoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
