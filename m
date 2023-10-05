Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 414F5E7AD45
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 16:58:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoRfc-00038v-Nd; Thu, 05 Oct 2023 12:57:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoRfb-00038b-86
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:57:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoRfY-0008GO-HR
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:57:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34104 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203640AbjJEQ5p (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Oct 2023 18:57:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Oct 2023 18:57:44 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: ValdikSS <iam@valdikss.org.ru>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] i386: flush cache only on VIA C3 and earlier
Message-ID: <20231005165744.vbhbvqfyu274hywz@tomti.i.net-space.pl>
References: <20230706213340.73858-1-iam@valdikss.org.ru>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230706213340.73858-1-iam@valdikss.org.ru>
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

T24gRnJpLCBKdWwgMDcsIDIwMjMgYXQgMTI6MzM6MzJBTSArMDMwMCwgVmFsZGlrU1MgdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gVGhlIGNvZGUgdXNlZCB0byBmbHVzaCB0aGUgY2FjaGUgb24gVklB
IHByb2Nlc3NvcnMgdW5jb25kaXRpb25hbGx5LAo+IHdoaWNoIGlzIGV4Y2Vzc2l2ZS4KPiBDaGVj
ayBmb3IgY3B1aWQgZmFtaWx5IGFuZCBleGVjdXRlIHdiaW52ZCBvbmx5IG9uIEMzIGFuZCBlYXJs
aWVyLgo+Cj4gU2VlOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NDUxNDkKPiBTZWU6
IGNvbW1pdCAyNTQ5MmEwZjA0N2NiN2E2NTgzYWUxOTU1Njg1OTljMjk2YTYwNGQ2CgpzL1NlZS9G
aXhlcy8KClRoZSBwYXRjaCBtaXNzZXMgU2lnbmVkLW9mZi1ieSBsaW5lIHRvby4gSSBjYW4gYWRk
IGl0IG9uIHlvdXIgYmVoYWxmIGlmCnlvdSBhcmUgT0sgd2l0aCBpdC4KCk90aGVyd2lzZSBSZXZp
ZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
