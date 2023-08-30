Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51EE8C6FA8F
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 14:32:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbMEe-0001MI-TT; Wed, 30 Aug 2023 10:31:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbMEX-0001I3-LK
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:31:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbMEV-0004BS-Kz
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:31:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45184 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188645AbjH3Obn (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Aug 2023 16:31:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Aug 2023 16:31:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org,
 Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Subject: Re: [PATCH v2 0/2] Fix documentation issues reported by Olaf
Message-ID: <20230830143141.rgwbxsd3p2nyhihp@tomti.i.net-space.pl>
References: <cover.1692728553.git.development@efficientek.com>
 <20230824110249.3b19f52c.olaf@aepfle.de>
 <20230829144339.6l6hdls32qve4h4b@tomti.i.net-space.pl>
 <20230829214159.4af0c537.olaf@aepfle.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230829214159.4af0c537.olaf@aepfle.de>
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

T24gVHVlLCBBdWcgMjksIDIwMjMgYXQgMDk6NDE6NTlQTSArMDIwMCwgT2xhZiBIZXJpbmcgd3Jv
dGU6Cj4gVHVlLCAyOSBBdWcgMjAyMyAxNjo0MzozOSArMDIwMCBEYW5pZWwgS2lwZXIgPGRraXBl
ckBuZXQtc3BhY2UucGw+Ogo+Cj4gPiBPbGFmLCBtYXkgSSBhZGQgIlRlc3RlZC1ieSIgb24geW91
ciBiZWhhbGY/Cj4KPiBZZXMsIHBsZWFzZS4gVGhhbmtzLgoKQ29vbCEgVGhhbmtzIQoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
