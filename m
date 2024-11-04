Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92786D1BDC0
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 18:32:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t81rf-0002k6-6E; Mon, 04 Nov 2024 13:31:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t81rc-0002eU-5O
 for grub-devel@gnu.org; Mon, 04 Nov 2024 13:31:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t81rZ-0006hp-Jz
 for grub-devel@gnu.org; Mon, 04 Nov 2024 13:31:43 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33558 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2249673AbkKDSbg (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 4 Nov 2024 19:31:36 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 4 Nov 2024 19:31:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Scottie Shore <scottie.shore@gmail.com>
Subject: Re: [PATCH 0/3 v8] LVM Cachevol and Integrity volumes break entire
 LVM VG
Message-ID: <20241104183135.prw7b2sfyccukwy4@tomti.i.net-space.pl>
References: <CAOCpoWeDv7_H5WEsqNf5x4gqGUXuLuApmbOigHGC0S56RRLH4A@mail.gmail.com>
 <CAOCpoWcyLiPUkPwZkTVCOQyrO3_VVQjq1X3VEK7mtfbjZR5qDg@mail.gmail.com>
 <CAOCpoWcktBQDLK1CVvXL27av1MgZeCTFcyWhOCOx0256r8Ps2Q@mail.gmail.com>
 <CAOCpoWeubEf+nJDzbXmnRPvSz4tSiu==93BCu4G488j760oGuw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWeubEf+nJDzbXmnRPvSz4tSiu==93BCu4G488j760oGuw@mail.gmail.com>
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

QWRkaW5nIFNjb3R0aWUuLi4KClNvcnJ5IGZvciBkZWxheS4uLgoKT24gU2F0LCBOb3YgMDIsIDIw
MjQgYXQgMTI6MTA6MDJBTSAtMDQwMCwgUGF0cmljayBQbGVuZWZpc2NoIHdyb3RlOgo+IEhlbGxv
LCB5ZXQgYW5vdGhlciBmcmllbmRseSBwb2tlIHRoYXQgdGhpcyBoYXMgYmVlbiB3YWl0aW5nIGFy
b3VuZCBmb3Igc2V2ZXJhbAo+IG1vbnRocyBmb3IgYSByZXZpZXcsIGFuZCBJJ2QgbG92ZSB0byBn
ZXQgdGhpcyBidWcgZml4ZWQgc29vbmVyIHJhdGhlciB0aGFuIGxhdGVyCj4gUGF0cmljawoKQXQg
bGVhc3QgU2NvdHRpZSdzIHBhdGNoIHN1Z2dlc3RzIHlvdXIgbGFzdCBwYXRjaCBzaG91bGQgYmUg
c3BsaXQgaW50byB0d28uClBsZWFzZSBkbyB0aGF0LCByZWJhc2UgYW5kIHJlc2VuZCBDQy1pbmcg
U2NvdHRpZS4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
