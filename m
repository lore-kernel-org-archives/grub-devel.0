Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21A7DCA100A
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 16:24:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk4PY-00078T-Qx; Fri, 30 Aug 2024 12:23:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk4PW-00078K-OP
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:23:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk4PU-0004gA-UV
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:23:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42026 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2237607AbkH3QXh (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 30 Aug 2024 18:23:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 30 Aug 2024 18:23:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Subject: Re: [PATCH v18 22/25] cryptodisk: wipe out the cached keys from
 protectors
Message-ID: <20240830162335.zmvdo5f5k3tztwfv@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-23-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-23-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTk6MDVQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gQW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNr
IHdpdGggdGhlIHNhbWUgY3J5cHRvIFVVSUQgYW5kCj4gdHJpY2sgZ3J1YjIgdG8gbW91bnQgdGhl
IGZha2Ugcm9vdC4gRXZlbiB0aG91Z2ggdGhlIGtleSBmcm9tIHRoZSBrZXkKPiBwcm90ZWN0b3Ig
ZmFpbHMgdG8gdW5sb2NrIHRoZSBmYWtlIHJvb3QsIGl0J3Mgbm90IHdpcGVkIG91dCBjbGVhbmx5
IHNvCj4gdGhlIGF0dGFja2VyIGNvdWxkIGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUg
c2VjcmV0IGtleS4gVG8gZGVmZW5kCj4gc3VjaCBhdHRhY2ssIHdpcGUgb3V0IHRoZSBjYWNoZWQg
a2V5IHdoZW4gd2UgZG9uJ3QgbmVlZCBpdC4KPgo+IENjOiBGYWJpYW4gVm9ndCA8ZnZvZ3RAc3Vz
ZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gUmV2aWV3
ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
