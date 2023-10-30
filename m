Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1771EC4332F
	for <grub-devel@archiver.kernel.org>; Mon, 30 Oct 2023 18:49:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxXJq-0000yd-Tq; Mon, 30 Oct 2023 14:48:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxXJo-0000yV-DE
 for grub-devel@gnu.org; Mon, 30 Oct 2023 14:48:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxXJm-0004k6-Tp
 for grub-devel@gnu.org; Mon, 30 Oct 2023 14:48:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44836 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188884AbjJ3Sss (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 30 Oct 2023 19:48:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 30 Oct 2023 19:48:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: ailiop@suse.com, Andrey Albershteyn <aalbersh@redhat.com>
Cc: grub-devel@gnu.org, mlewando@redhat.com, sebastian@breakpoint.cc
Subject: Re: [PATCH] fs/xfs: add large extent counters incompat feature support
Message-ID: <20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl>
References: <20231026095339.31802-1-ailiop@suse.com>
 <20231026155552.3907026-1-aalbersh@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231026155552.3907026-1-aalbersh@redhat.com>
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

SGV5LAoKQWRkaW5nIE1hcnRhIGFuZCBTZWJhc3RpYW4uLi4KCk9uIFRodSwgT2N0IDI2LCAyMDIz
IGF0IDA1OjU1OjU0UE0gKzAyMDAsIEFuZHJleSBBbGJlcnNodGV5biB3cm90ZToKPiBoYWhhIHdo
YXQgYSBjaGFuY2UhCj4KPiBKdXN0IHRvZGF5IEkgd2FzIHdvcmtpbmcgb24gdGhlIHNhbWUgdGhp
bmcsIGFuZCBoYXZlIGFsbW9zdCBpZGVudGljYWwgcGF0Y2gKPiB3aGljaCBJIHdhcyBhYm91dCB0
byBzZW5kIDopCj4KPiBUaGUgcGF0Y2ggbG9va3MgZ29vZCB0byBtZS4KPiBSZXZpZXdlZC1ieTog
QW5kcmV5IEFsYmVyc2h0ZXluIDxhYWxiZXJzaEByZWRoYXQuY29tPgoKUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpNYXJ0YSwgU2ViYXN0aWFuLCBt
YXkgSSBhc2sgeW91IHRvIHRlc3QgdGhpcyBwYXRjaCBhcyB3ZWxsPwoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
