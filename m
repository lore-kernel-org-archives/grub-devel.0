Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92BAFC369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 12:22:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4fIF-0004zN-LM; Tue, 15 Apr 2025 08:21:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u4fHr-0004xs-T1
 for grub-devel@gnu.org; Tue, 15 Apr 2025 08:21:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u4fHq-0006QM-5A
 for grub-devel@gnu.org; Tue, 15 Apr 2025 08:21:11 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53098 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2216756AblDOMVE (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Apr 2025 14:21:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Apr 2025 14:21:03 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Subject: Re: [PATCH v1] grub-probe: detect DDF container similar to IMSM
Message-ID: <20250415122103.vrwppdkcnqh2gnuk@tomti.i.net-space.pl>
References: <20240621081919.212329-1-rmetrich@redhat.com>
 <CAEaD8JNcna3PHAyX1BBZGPf8VzB3TjJ+CD+D2_dg3EP-8jwBsQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JNcna3PHAyX1BBZGPf8VzB3TjJ+CD+D2_dg3EP-8jwBsQ@mail.gmail.com>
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

T24gTW9uLCBBcHIgMTQsIDIwMjUgYXQgMTI6NDc6MDVQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gTGUgdmVuLiAyMSBqdWluIDIwMjQsIDExOjIxLCBSZW5h
dWQgTcOpdHJpY2ggPHJtZXRyaWNoQHJlZGhhdC5jb20+IGEgw6ljcml0wqA6Cj4gICAgICBEREYg
YW5kIElNU00gYXJlIHZlcnkgc2ltaWxhciBpbiBoYW5kbGluZywgZXNwZWNpYWxseSB0aGVzZSBz
aG91bGQKPiAgICAgIG5vdAo+ICAgICAgYmUgY29uc2lkZXJlZCBhcyBSQUlEIGFic3RyYWN0aW9u
Lgo+ICAgICAgVGhpcyBmaXhlcyB0aGUgcmVxdWlyZW1lbnQgb2YgaGF2aW5nIGEgZGV2aWNlIG1h
cCB3aGVuIHByb2JpbmcgRERGCj4gICAgICBjb250YWluZXJzLgo+IERvIHlvdSBtZWFuIHRoYXQg
RERGIGlzIGhhbmRsZWQgYnkgQklPUy9VRUZJPyBJZiBzbywgbG9va3MgZ29vZC4gQ2FuIHlvdSBh
ZGQKPiB0aGlzIHRvIGNvbW1pdCBtZXNzYWdlPwoKSSBjb25jdXIuIElmIHlvdSBkbyB0aGF0IHlv
dSBjYW4gYWRkIG15IFJCIHRvIHRoZSBwYXRjaC4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
