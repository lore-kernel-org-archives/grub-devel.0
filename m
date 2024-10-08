Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7282CEFC21
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 15:38:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syCIJ-0005b3-Qc; Tue, 08 Oct 2024 11:38:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1syCIH-0005ag-8c
 for grub-devel@gnu.org; Tue, 08 Oct 2024 11:38:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1syCIG-0002a8-0H
 for grub-devel@gnu.org; Tue, 08 Oct 2024 11:38:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33814 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2172773AbkJHPid (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Oct 2024 17:38:33 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Oct 2024 17:38:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
Cc: grub-devel@gnu.org, Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 trenchboot-devel@googlegroups.com
Subject: Re: [PATCH v4 0/6] i386: memory/MSR/CR code updates
Message-ID: <20241008153832.mgsxxga2j2qbnrfo@tomti.i.net-space.pl>
References: <cover.1728219382.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1728219382.git.sergii.dmytruk@3mdeb.com>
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

SGV5LAoKT24gU3VuLCBPY3QgMDYsIDIwMjQgYXQgMDU6MTQ6NDFQTSArMDMwMCwgU2VyZ2lpIERt
eXRydWsgd3JvdGU6Cj4gSGksCj4KPiBUaGVzZSBhcmUgZ2VuZXJhbGx5IHVzZWZ1bCB4ODYtcmVs
YXRlZCBjaGFuZ2VzIHdoaWNoIHdlcmUgb3JpZ2luYWxseSBwb3N0ZWQgYXMKPiBwYXJ0IG9mIERS
VE0gcGF0Y2hzZXQgWzBdLiAgVGhlIGNoYW5nZXMgY2FuIGFsc28gYmUgdmlld2VkIG9uIEdpdEh1
YiBbMV0uCgpJIHdpbGwgdGFrZSBldmVyeXRoaW5nIHVwIHRvIHBhdGNoICM1LiBJIGFtIG5vdCBz
dXJlIHdoeSBwYXRjaCAjNiBpcwpwYXJ0IG9mIHRoaXMgc2VyaWVzLi4uIPCfpJQKClRoYW5rIHlv
dSBmb3IgcG9zdGluZyB0aGVzZSBwYXRjaGVzIQoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
