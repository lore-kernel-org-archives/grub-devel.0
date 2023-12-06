Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 062AFC4167B
	for <grub-devel@archiver.kernel.org>; Wed,  6 Dec 2023 15:25:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rAtlq-0002ce-JQ; Wed, 06 Dec 2023 10:25:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rAtlp-0002cP-5N
 for grub-devel@gnu.org; Wed, 06 Dec 2023 10:25:05 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rAtlm-0007Io-Vp
 for grub-devel@gnu.org; Wed, 06 Dec 2023 10:25:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47602 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2209489AbjLFPYy (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Dec 2023 16:24:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Dec 2023 16:24:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: Oliver Steffen <osteffen@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Axtens <dja@axtens.net>, Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v3 1/3] Allow explicit module dependencies
Message-ID: <20231206152453.ybgu63aituntxmyb@tomti.i.net-space.pl>
References: <20231116153740.23512-1-osteffen@redhat.com>
 <20231116153740.23512-2-osteffen@redhat.com>
 <20231206091906.3da4f6b5.olaf@aepfle.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231206091906.3da4f6b5.olaf@aepfle.de>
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

SGkgT2xhZiwKCk9uIFdlZCwgRGVjIDA2LCAyMDIzIGF0IDA5OjE5OjA2QU0gKzAxMDAsIE9sYWYg
SGVyaW5nIHdyb3RlOgo+IFRodSwgMTYgTm92IDIwMjMgMTY6Mzc6MzggKzAxMDAgT2xpdmVyIFN0
ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+Ogo+Cj4gPiArc3ltaW5mby5sc3Q6IGdlbnN5bWlu
Zm8uc2gga2VybmVsX3N5bXMubHN0IGV4dHJhX2RlcHMubHN0ICQoTU9EVUxFX0ZJTEVTKQo+ID4g
KwljYXQga2VybmVsX3N5bXMubHN0IGV4dHJhX2RlcHMubHN0ID4gJEAubmV3Cj4KPiBUaGVyZSBh
cmUgcnVsZXMgdG8gY3JlYXRlIGdlbnN5bWluZm8uc2ggYW5kIGtlcm5lbF9zeW1zLmxzdCwgYnV0
IHRoZXJlIGlzIG5vIHJ1bGUgdG8gY3JlYXRlIGV4dHJhX2RlcHMubHN0Lgo+IEFzIGEgcmVzdWx0
IG91dCBvZiB0cmVlIGJ1aWxkcyBmYWlsIHdpdGggMTU0ZGNiMWFlYTlmOGZjNDJiMmJjZTk4YmVi
ZWQwMDRkNzc4M2E3ZC4KCkkgcnVuIGJ1aWxkIHRlc3RzIGJlZm9yZSBwdXNoIGFuZCBkaWQgbm90
IHNwb3QgYW55IGlzc3Vlcy4gQ291bGQgeW91CnByb3ZpZGUgdXMgZXhhY3Qgc3RlcHMgdG8gcmVw
cm9kdWNlIHRoZSBwcm9ibGVtPwoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
