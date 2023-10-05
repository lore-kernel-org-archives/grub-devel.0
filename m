Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A7516E7AD44
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 16:20:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoR5C-0001QN-2O; Thu, 05 Oct 2023 12:20:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoR4x-00019C-To
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:20:00 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoR4w-0005CR-8Q
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:19:59 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33974 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2204348AbjJEQTy (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Oct 2023 18:19:54 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Oct 2023 18:19:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] term/serial: Ensure proper NULL termination after
 grub_strncpy
Message-ID: <20231005161953.gjmo34pka364izsv@tomti.i.net-space.pl>
References: <20230714203319.1778630-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230714203319.1778630-1-development@efficientek.com>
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

T24gRnJpLCBKdWwgMTQsIDIwMjMgYXQgMDM6MzM6MTlQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gQSBsYXJnZSBlbm91Z2ggYXJndW1lbnQgdG8gdGhlIC0tcG9ydCBvcHRpb24gY291
bGQgY2F1c2UgYSBzdHJpbmcgYnVmZmVyCj4gdG8gYmUgbm90IE5VTEwgdGVybWluYXRlZCBiZWNh
dXNlIGdydWJfc3RybmNweSgpIGRvZXMgbm90IGd1YXJhbnRlZSBOVUxMCj4gdGVybWluYXRpb24g
aWYgY29waWVkIHN0cmluZyBpcyBsb25nZXIgdGhhbiBtYXggY2hhcmFjdGVycyB0byBjb3B5Lgo+
Cj4gRml4ZXM6IDcxMjMwOWVhYWUwNCAodGVybS9zZXJpYWw6IFVzZSBncnViX3N0cm5jcHkoKSBp
bnN0ZWFkIG9mIGdydWJfc25wcmludGYoKSB3aGVuIG9ubHkgY29weWluZyBzdHJpbmcpCj4gU2ln
bmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4K
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFu
aWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
