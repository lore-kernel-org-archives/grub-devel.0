Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E162DCFC51D
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 08:56:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMct8-0007hz-IY; Fri, 21 Nov 2025 20:58:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vMbmL-000170-0r
 for grub-devel@gnu.org; Fri, 21 Nov 2025 19:47:05 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vMbm9-00082a-Gv
 for grub-devel@gnu.org; Fri, 21 Nov 2025 19:47:01 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43326 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279869AblKUS3q (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 21 Nov 2025 19:29:46 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 21 Nov 2025 19:29:44 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests: Fix nonnative tests labeled as native
Message-ID: <20251121182944.zelsom4xgah5aqd6@tomti.i.net-space.pl>
References: <20251121052941.1276855-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251121052941.1276855-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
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

T24gVGh1LCBOb3YgMjAsIDIwMjUgYXQgMTE6Mjk6NDFQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIHRlc3RzIGFzbjFfdGVzdCBhbmQgdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3Qg
c2hvdWxkIGJlIGxhYmVsbGVkIGFzCj4gbm9ubmF0aXZlIHRlc3RzIGJlY2F1c2UgdGhleSBydW4g
dGVzdHMgb24gdGhlIHRhcmdldC4gQSBjbHVlIHRoYXQKPiBpbmRpY2F0ZXMgYSBub25uYXRpdmUg
dGVzdCBpcyB0aGUgdXNhZ2Ugb2YgdGhlIGdydWItc2hlbGwgc2NyaXB0Lgo+Cj4gU2lnbmVkLW9m
Zi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KClJldmll
d2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
