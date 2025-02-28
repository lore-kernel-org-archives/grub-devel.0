Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CAD9EC19776
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 14:06:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to0zz-0008QY-00; Fri, 28 Feb 2025 09:05:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to0zx-0008Pt-IE
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:05:53 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1to0zv-0007R0-Nz
 for grub-devel@gnu.org; Fri, 28 Feb 2025 09:05:53 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42718 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2262196AblB1OFs (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Feb 2025 15:05:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Feb 2025 15:05:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/6 v13] LVM Cachevol and Integrity volumes break entire
 LVM VG
Message-ID: <20250228140547.plxmkmcue3jinnru@tomti.i.net-space.pl>
References: <CAOCpoWdfUe8XKdDTS6Eg6tSWH06yh32Y6ObDybfYxd0J=wmp5g@mail.gmail.com>
 <20250220160854.zouljznjqoshhfqz@tomti.i.net-space.pl>
 <CAOCpoWcdaFnTCi8qML2=Xh8=RopDYf=7YOU3T+Ca2CzegnZ5sw@mail.gmail.com>
 <20250226200929.pgighmhcz2kp3rvo@tomti.i.net-space.pl>
 <CAOCpoWd2b-Ki7VVYdhYwj7A2pf4dYS6bpzWW5yQ5xKuUt4FCcw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWd2b-Ki7VVYdhYwj7A2pf4dYS6bpzWW5yQ5xKuUt4FCcw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gVGh1LCBGZWIgMjcsIDIwMjUgYXQgMDM6MjA6MjhQTSAtMDUwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IEkganVzdCByZWJhc2VkIHRoZW0gd2l0aCBubyBjaGFuZ2VzIGV4Y2VwdCBm
b3IgbGluZSBudW1iZXJzIHNoaWZ0aW5nLAo+IGFuZCBwdXNoZWQgdG8gaHR0cHM6Ly9naXRodWIu
Y29tL2J5dGVpdDEwMS9ncnViMi9jb21taXRzL2dydWItbHZtaW50ZWdyaXR5Lwo+IGFuZCBhdHRh
Y2hlZCB0aGVtIGFzIHBhdGNoZXMgd2l0aCAtLXRocmVhZC4gSSB1bmZvcnR1bmF0ZWx5IGRvbid0
IGhhdmUKPiB0aW1lIHRvIGZpZ3VyZSBvdXQgaG93IHRvIGdldCBzZW5kLWVtYWlsIHRvIHdvcmsg
Zm9yIHRoZSBuZXh0IGZldwo+IHdlZWtzIGFzIEknbSB0cmF2ZWxsaW5nIHVudGlsIGxhdGUgTWFy
Y2guCgpPSywgSSB3aWxsIHRha2UgaXQgZnJvbSB0aGUgbGluayBhYm92ZS4KClRoYW5rIHlvdSBm
b3IgcmVhYmFzZSEKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
