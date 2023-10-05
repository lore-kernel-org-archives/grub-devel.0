Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CEC3E7B614
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 17:06:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoRnT-0008Ey-AB; Thu, 05 Oct 2023 13:05:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoRnQ-0008C7-SK
 for grub-devel@gnu.org; Thu, 05 Oct 2023 13:05:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoRnP-0002g3-DV
 for grub-devel@gnu.org; Thu, 05 Oct 2023 13:05:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34148 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2204559AbjJERFw (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Oct 2023 19:05:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Oct 2023 19:05:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: ValdikSS <iam@valdikss.org.ru>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Message-ID: <20231005170551.zc5ad63t6wxvff4d@tomti.i.net-space.pl>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230706214750.74065-1-iam@valdikss.org.ru>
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

T24gRnJpLCBKdWwgMDcsIDIwMjMgYXQgMTI6Mzk6NDZBTSArMDMwMCwgVmFsZGlrU1MgdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gR1JVQjIgbGltaXRzIG51bWJlciBvZiBzZWN0b3JzIHJlYWQgYXQg
b25jZSBpbiBMQkEgbW9kZSB0byB0aGUKPiBudW1iZXIgcmVwb3J0ZWQgaW4gQ0hTIGRpc2sgZ2Vv
bWV0cnkgYnkgQklPUy4KPiBUaGlzIGlzIHVubmVjZXNzYXJ5LCBhcyBJQk0vTVMgSU5UMTMgRXh0
ZW5zaW9ucyBhbGxvd3MgcmVhZGluZwo+IHVwIHRvIDEyNyBzZWN0b3JzIGluIGEgc2luZ2xlIGNh
bGwuCj4KPiBUaGlzIGZpeGVzIGdyZWF0bHkgaW5jcmVhc2VkIGJvb3QgdGltZXMgb24gV1lTRSBD
MTBMRSB4ODYgdGhpbgoKcy9pbmNyZWFzZWQvZGVjcmVzZWQvPwoKPiBjbGllbnQgd2l0aCBQaG9l
bml4IGJpb3MuCgpCb3RoIHBhdGNoZXMgbWlzcyBTaWduZWQtb2ZmLWJ5IGxpbmUuIEFkZGl0aW9u
YWxseSwgcGxlYXNlIGFkZCBsaW5rcyB0bwpwYWdlcyB0byB0aGUgcGF0Y2ggIzIgd2hpY2ggc2F5
IHRoYXQgIklCTS9NUyBJTlQxMyBFeHRlbnNpb25zIGFsbG93cwpyZWFkaW5nIHVwIHRvIDEyNyBz
ZWN0b3JzIGluIGEgc2luZ2xlIGNhbGwiLgoKT3RoZXJ3aXNlIHBhdGNoZXMgTEdUTS4uLgoKRGFu
aWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
