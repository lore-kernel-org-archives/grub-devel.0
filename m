Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99F80CE8E97
	for <grub-devel@archiver.kernel.org>; Thu, 24 Oct 2024 17:16:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t41Rr-0005Q5-8y; Thu, 24 Oct 2024 13:16:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t41Rl-0005Pe-8C
 for grub-devel@gnu.org; Thu, 24 Oct 2024 13:16:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t41Ri-0005OO-RF
 for grub-devel@gnu.org; Thu, 24 Oct 2024 13:16:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39026 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2248057AbkJXRQ0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Oct 2024 19:16:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Oct 2024 19:16:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leo Sandoval <lsandova@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] legacycfg.c: avoid closing file twice
Message-ID: <20241024171625.oejcr5dubrpopyqt@tomti.i.net-space.pl>
References: <20241016175438.615704-1-lsandova@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241016175438.615704-1-lsandova@redhat.com>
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

T24gV2VkLCBPY3QgMTYsIDIwMjQgYXQgMTE6NTQ6MzhBTSAtMDYwMCwgTGVvIFNhbmRvdmFsIHdy
b3RlOgo+IEFuIEludGVybmFsIChhdCBSZWQgSGF0KSBzdGF0aWMgc291cmUgY29kZSBzY2FuIGRl
dGVjdGVkIHRoZSBpc3N1ZSBiZWxvdywKPiBwb2ludGluZyB0byBhbiB1c2UtYWZ0ZXItZnJlZSBz
Y2VuYXJpbyBzbyByZW1vdmUgdGhlIGV4dHJhIGZpbGUgY2xvc2UKPiBjYWxsLgo+Cj4gICAgIEVy
cm9yOiBVU0VfQUZURVJfRlJFRSAoQ1dFLTQxNik6Cj4gICAgIGdydWItMi4wNi9ncnViLWNvcmUv
Y29tbWFuZHMvbGVnYWN5Y2ZnLmM6MTk0OiBmcmVlZF9hcmc6ICJncnViX2ZpbGVfY2xvc2UiIGZy
ZWVzICJmaWxlIi4KPiAgICAgZ3J1Yi0yLjA2L2dydWItY29yZS9jb21tYW5kcy9sZWdhY3ljZmcu
YzoyMDE6IGRlcmVmX2FyZzogQ2FsbGluZyAiZ3J1Yl9maWxlX2Nsb3NlIiBkZXJlZmVyZW5jZXMg
ZnJlZWQgcG9pbnRlciAiZmlsZSIuCj4gICAgICMgIDE5OXwgICAgICAgICBpZiAoIWFyZ3MpCj4g
ICAgICMgIDIwMHwgICAJewo+ICAgICAjICAyMDF8LT4gCSAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxl
KTsKPiAgICAgIyAgMjAyfCAgIAkgIGdydWJfZnJlZSAoc3VmZml4KTsKPiAgICAgIyAgMjAzfCAg
IAkgIGdydWJfZnJlZSAoZW50cnlzcmMpOwo+Cj4gU2lnbmVkLW9mZi1ieTogTGVvIFNhbmRvdmFs
IDxsc2FuZG92YUByZWRoYXQuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
