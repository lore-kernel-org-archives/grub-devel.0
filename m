Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3BA01C3DA4A
	for <grub-devel@archiver.kernel.org>; Fri, 16 Aug 2024 11:26:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sev6L-0003et-Mm; Fri, 16 Aug 2024 07:26:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sev6K-0003ee-0M
 for grub-devel@gnu.org; Fri, 16 Aug 2024 07:26:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sev6I-00055a-J3
 for grub-devel@gnu.org; Fri, 16 Aug 2024 07:26:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42254 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2239935AbkHPL0d (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 16 Aug 2024 13:26:33 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 16 Aug 2024 13:26:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin via Grub-devel <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 11/25] libtasn1: Add the documentation
Message-ID: <20240816112632.o5773znpol6gebix@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-12-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-12-glin@suse.com>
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTg6NTRQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gRG9jdW1lbnQgbGlidGFzbjEgaW4gZG9jcy9ncnViLWRldi50ZXhp
IGFuZCBhZGQgdGhlIHVwZ3JhZGUgc3RlcHMuCj4gQWxzbyBhZGQgdGhlIHBhdGNoZXMgdG8gbWFr
ZSBsaWJ0YXNuMSBjb21wYXRpYmxlIHdpdGggZ3J1YiBjb2RlLgo+Cj4gU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVu
a28gPHBoY29kZXJAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
