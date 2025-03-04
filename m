Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9659FC021B8
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 14:22:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpT94-0007vM-QS; Tue, 04 Mar 2025 09:21:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tpT8o-0007kk-7v
 for grub-devel@gnu.org; Tue, 04 Mar 2025 09:21:02 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tpT8k-0003s7-K3
 for grub-devel@gnu.org; Tue, 04 Mar 2025 09:21:00 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40312 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198127AblCDOUz (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 4 Mar 2025 15:20:55 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 4 Mar 2025 15:20:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] bsd: Fix type passed for the kernel
Message-ID: <20250304142053.6i27ka4etyfwkkt6@tomti.i.net-space.pl>
References: <20250302210440.8442-1-phcoder@gmail.com>
 <20250304132516.7sgex3lma2tauvlw@tomti.i.net-space.pl>
 <CAEaD8JPBfzTwX0QqT6MURsHi9_jgq4UyoLPmRcD3D2J0x-w4Tg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JPBfzTwX0QqT6MURsHi9_jgq4UyoLPmRcD3D2J0x-w4Tg@mail.gmail.com>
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

T24gVHVlLCBNYXIgMDQsIDIwMjUgYXQgMDQ6NDU6MzlQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gTGUgbWFyLiA0IG1hcnMgMjAyNSwgMTY6MjUsIERhbmll
bCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gYSDDqWNyaXTCoDoKPiAgICAgIE9uIE1vbiwg
TWFyIDAzLCAyMDI1IGF0IDEyOjA0OjMxQU0gKzAzMDAsIFZsYWRpbWlyIFNlcmJpbmVua28gd3Jv
dGU6Cj4gICAgICA+IEZyZWVCU0QgbG9hZGVyIGFsd2F5cyBwYXNzZXMgImVsZiBrZXJuZWwiLiAt
Q1VSUkVOVCBrZXJuZWwgYWNjZXB0cwo+ICAgICAgb25seQo+Cj4gICAgICBXaGF0IGlzICItQ1VS
UkVOVCI/Cj4gQmFzaWNhbGx5IEhFQUQvbWFzdGVyIGluIEZyZWVCU0Qgd29ybGQuCgpDb3VsZCB5
b3UgdXNlIEhFQUQvbWFzdGVyIHRoZW4/IEZvciB0aG9zZSBsZXNzIGZhbWlsaWFyIHdpdGggRnJl
ZUJTRCB3b3JsZC4uLgoKPiAgICAgID4gImVsZiBrZXJuZWwiLCBvbGRlciBrZXJuZWwgYWNjZXB0
cyBlaXRoZXIuCj4KPiAgICAgIFlvdSByZXBlYXQgImVsZiBrZXJuZWwiIHR3aWNlLiBJIHRoaW5r
IHNvbWV0aGluZyBpcyBvZmYgaGVyZS4uLgo+IE5vLCBpdCdzIGNvcnJlY3QuIFdlIHBhc3MgZWxm
NjQga2VybmVsIGJ1dCBGcmVlQlNEIHBhc3NlcyBhbmQgYWNyb3NzIG9ubHkgZWxmCj4ga2VybmVs
CgpJdCB3b3VsZCBiZSBuaWNlIGlmIHlvdSBwdXQgdGhhdCBpbiB0aGUgY29tbWl0IG1lc3NhZ2Ug
dG9vLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
