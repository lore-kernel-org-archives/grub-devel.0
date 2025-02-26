Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73A45C19F2E
	for <grub-devel@archiver.kernel.org>; Wed, 26 Feb 2025 20:10:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tnNiu-0000o7-Q4; Wed, 26 Feb 2025 15:09:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tnNis-0000n3-Ko
 for grub-devel@gnu.org; Wed, 26 Feb 2025 15:09:38 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tnNiq-0003xw-HJ
 for grub-devel@gnu.org; Wed, 26 Feb 2025 15:09:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35026 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2262133AblBZUJb (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 26 Feb 2025 21:09:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 26 Feb 2025 21:09:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/6 v13] LVM Cachevol and Integrity volumes break entire
 LVM VG
Message-ID: <20250226200929.pgighmhcz2kp3rvo@tomti.i.net-space.pl>
References: <CAOCpoWdfUe8XKdDTS6Eg6tSWH06yh32Y6ObDybfYxd0J=wmp5g@mail.gmail.com>
 <20250220160854.zouljznjqoshhfqz@tomti.i.net-space.pl>
 <CAOCpoWcdaFnTCi8qML2=Xh8=RopDYf=7YOU3T+Ca2CzegnZ5sw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWcdaFnTCi8qML2=Xh8=RopDYf=7YOU3T+Ca2CzegnZ5sw@mail.gmail.com>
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

T24gVGh1LCBGZWIgMjAsIDIwMjUgYXQgMDY6NTI6MzZQTSAtMDUwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IEF3ZXNvbWUhIFdoYXQgZG8gSSBkbyBub3c/CgpTYWRseSB5b3VyIHBhdGNo
ZXMgY29uZmxpY3Qgd2l0aCBjdXJyZW50IG1hc3Rlci4uLiA6LSggQ291bGQgeW91IHJlYmFzZQp0
aGVtPyBBbmQgaWYgeW91IGNvdWxkIHVzZSAiZ2l0IHNlbmQtZW1haWwiIHRvIHNlbmQgcGF0Y2hl
cyB0aGF0IHdvdWxkCmJlIHBlcmZlY3QuLi4KClNvcnJ5IGZvciBpbmNvbnZlbmllbmNlLi4uCgpE
YW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
