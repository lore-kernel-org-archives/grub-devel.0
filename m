Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4ADECC27C53
	for <grub-devel@archiver.kernel.org>; Wed, 19 Jun 2024 16:46:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJyS0-0003bv-Dh; Wed, 19 Jun 2024 12:46:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sJyRq-0003aO-R8
 for grub-devel@gnu.org; Wed, 19 Jun 2024 12:46:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sJyRl-0004CT-Td
 for grub-devel@gnu.org; Wed, 19 Jun 2024 12:46:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33908 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2228590AbkFSQqF (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Jun 2024 18:46:05 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Jun 2024 18:46:04 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] util/grub-mkrescue: Check existence of option
 arguments
Message-ID: <20240619164604.wxi7i4z5m5orp6px@tomti.i.net-space.pl>
References: <20240617190300.1782-1-scdbackup@gmx.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240617190300.1782-1-scdbackup@gmx.net>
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

T24gTW9uLCBKdW4gMTcsIDIwMjQgYXQgMDk6MDM6MDBQTSArMDIwMCwgVGhvbWFzIFNjaG1pdHQg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gQXMgcmVwb3J0ZWQgYnkgVmljdG9yaWlhIEVnb3JvdmEg
aW4gYnVnIDY1ODgwLCBncnViLW1rcmVzY3VlIGRvZXMgbm90Cj4gdmVyaWZ5IHRoYXQgdGhlIGV4
cGVjdGVkIGFyZ3VtZW50IG9mIGFuIG9wdGlvbiBsaWtlIC1kIG9yIC1rIGRvZXMgcmVhbGx5Cj4g
ZXhpc3QgaW4gYXJndi4KPiBTbyBjaGVjayB0aGUgbG9vcCBjb3VudGVyIGJlZm9yZSBpbmNyZW1l
bnRpbmcgaXQgaW5zaWRlIHRoZSBsb29wIHdoaWNoCj4gY29waWVzIGFyZ3YgdG8gYXJncF9hcmd2
LiBJc3N1ZSBhbiBlcnJvciBtZXNzYWdlIHNpbWlsYXIgdG8gd2hhdCBvbGRlcgo+IHZlcnNpb25z
IG9mIGdydWItbWtyZXNjdWUgZGlkIHdpdGggYSBtaXNzaW5nIGFyZ3VtZW50IChlLmcgMi4wMiku
Cj4KPiBGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvaW5kZXgucGhwPzY1ODgw
Cj4gU2lnbmVkLW9mZi1ieTogVGhvbWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PgoKUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
