Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2397AC47258
	for <grub-devel@archiver.kernel.org>; Thu, 25 Jan 2024 18:15:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rT4Fp-0006nL-RQ; Thu, 25 Jan 2024 13:15:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rT4Fo-0006n3-3m
 for grub-devel@gnu.org; Thu, 25 Jan 2024 13:15:08 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rT4Fm-0006f7-EN
 for grub-devel@gnu.org; Thu, 25 Jan 2024 13:15:07 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45074 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2217188AbkAYSPD (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Jan 2024 19:15:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Jan 2024 19:15:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>,
	phcoder@gmail.com
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org
Subject: Re: State of Argon2 support
Message-ID: <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
 <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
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

QWRkaW5nIFZsYWRpbWlyIHdobyBrbm93cyBHUlVCIGhpc3RvcnkgYmV0dGVyIHRoYW4gSS4uLgoK
T24gV2VkLCBKYW4gMjQsIDIwMjQgYXQgMDE6MjM6NTVBTSAtMDUwMCwgTmlrb2xhb3MgQ2hhdHpp
a29uc3RhbnRpbm91IHdyb3RlOgoKWy4uLl0KCj4gTXkgYXBvbG9naWVzIGZvciB0aGUgcmVwZWF0
ZWQgbWVzc2FnZXMsIGJ1dCBJIGNhbWUgdXAgd2l0aCBqdXN0IG9uZQo+IG1vcmUgcXVlc3Rpb24g
dGhhdCBJJ20gY3VyaW91cyBhYm91dC4gVG8gc3VtbWFyaXplIG15IHF1ZXN0aW9uczoKPgo+IDEu
IFdoZXJlIGlzIHRoZSBsaWJnY3J5cHQgYnVuZGxlIGZyb20gZ3J1YiBmcm9tPyBJIHRoaW5rIG15
Cj4gaW52ZXN0aWdhdGlvbiBoYXMgbGVkIG1lIGFyb3VuZCB2ZXJzaW9uIDEuNy4wIG9mIGxpYmdj
cnlwdCwgYnV0IGlmIEkKPiBjYW4gZ2V0IGEgcHJlY2lzZSBjb21taXQgb3IgdmVyc2lvbiwgdGhh
dCB3b3VsZCBiZSB1c2VmdWwuCj4KPiAuLi4gYW5kIG5vdyB0byBteSBuZXcgcXVlc3Rpb246CgpW
bGFkaW1pciwgY291bGQgeW91IGhlbHAgd2l0aCB0aGF0PwoKPiAyLiBXaGF0IGlzIHRoZSByZWFz
b24gbGliZ2NyeXB0IGlzIGJ1bmRsZWQgYXMgb3Bwb3NlZCB0byBhIHJlZ3VsYXIgZGVwZW5kZW5j
eT8KCkkgYW0gbm90IGVudGlyZWx5IHN1cmUgSSB1bmRlcnN0YW5kIHRoZSBxdWVzdGlvbi4gQ291
bGQgeW91IGVsYWJvcmF0ZT8KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
