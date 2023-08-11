Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75895EB64DD
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 15:37:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUUCZ-0006mv-UZ; Fri, 11 Aug 2023 11:37:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUCX-0006me-84
 for grub-devel@gnu.org; Fri, 11 Aug 2023 11:37:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUCV-0003Ma-QM
 for grub-devel@gnu.org; Fri, 11 Aug 2023 11:37:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44298 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2194331AbjHKPhP (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Aug 2023 17:37:15 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Aug 2023 17:37:14 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Shyam Kumar <skachukattu@contractor.linuxfoundation.org>
Cc: Glenn Washburn <development@efficientek.com>, helpdesk@kernel.org,
 grub-devel@gnu.org
Subject: Re: Adding grub-devel@gnu.org to lore.kernel.org
Message-ID: <20230811153714.n3oatyvy5sn4owhe@tomti.i.net-space.pl>
References: <20230802215929.5d911c10@crass-HP-ZBook-15-G2>
 <ZMxwz5EbwMtWnRXa@dj3ntoo>
 <CAH=dH991R6JEJ8ZWtiNAObdXAsyuUVP63Onn-twJqHcN5V+EGg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAH=dH991R6JEJ8ZWtiNAObdXAsyuUVP63Onn-twJqHcN5V+EGg@mail.gmail.com>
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

T24gVHVlLCBBdWcgMDgsIDIwMjMgYXQgMTA6MTA6MDJQTSArMDUzMCwgU2h5YW0gS3VtYXIgd3Jv
dGU6Cj4gSGVsbG8KPgo+IFRoZSBhcmNoaXZlIGhhcyBiZWVuIGNyZWF0ZWQgb24gbG9yZS5rZXJu
ZWwub3JnL2dydWItZGV2ZWwuCgpTaHlhbSwgdGhhbmsgeW91IGZvciBjcmVhdGluZyB0aGUgYXJj
aGl2ZS4KCkdsZW5uLCB0aGFuayB5b3UgZm9yIGFza2luZyBmb3IgdGhpcy4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
