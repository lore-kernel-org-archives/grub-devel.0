Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51E52D1D47A
	for <grub-devel@archiver.kernel.org>; Thu,  8 Jan 2026 15:24:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vdrrb-0004Oz-E9; Thu, 08 Jan 2026 10:23:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vdrrX-00048N-O6
 for grub-devel@gnu.org; Thu, 08 Jan 2026 10:23:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vdrrV-0005WL-PH
 for grub-devel@gnu.org; Thu, 08 Jan 2026 10:23:47 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43358 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2284677AbmAHPXk (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Jan 2026 16:23:40 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Jan 2026 16:23:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Yao Zi <me@ziyao.cc>
Cc: grub-devel@gnu.org, Han Gao <gaohan@iscas.ac.cn>
Subject: Re: [PATCH] configure: Defer check for -mcmodel=large until PIC/PIE
 checks are done
Message-ID: <20260108152335.x33zg5ugldhguazx@tomti.i.net-space.pl>
References: <20251231090553.64239-1-me@ziyao.cc>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251231090553.64239-1-me@ziyao.cc>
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

T24gV2VkLCBEZWMgMzEsIDIwMjUgYXQgMDk6MDU6NTNBTSArMDAwMCwgWWFvIFppIHZpYSBHcnVi
LWRldmVsIHdyb3RlOgo+IE9uIFJJU0MtViwgbGFyZ2UgY29kZSBtb2RlbCBpcyBvbmx5IGNvbXBh
dGlibGUgd2l0aCBwb3NpdGlvbi1kZXBlZGVudAo+IGNvZGUuIEhvd2V2ZXIsIHRoZSBjb25maWd1
cmUgc2NyaXB0IGNoZWNrcyBhdmFpbGFiaWxpdHkgb2YKPiAtbWNtb2RlbD1sYXJnZSBiZWZvcmUg
ZGV0ZXJtaW5pbmcgd2hldGhlciBQSUMvUElFIGlzIGVuYWJsZWQsIGFuZAo+IGRpc2FibGUgdGhl
bS4KPgo+IFRoaXMgaXMgcHJvYmxlbWF0aWMgd2l0aCB0b29sY2hhaW5zIHRoYXQgZW5hYmxlIFBJ
RSBieSBkZWZhdWx0LCB3aGVyZQo+IGNoZWNrIGZvciAtbWNtb2RlbD1sYXJnZSB3aWxsIGFsd2F5
cyBmYWlsIHdpdGgsCj4KPiAJY2MxOiBzb3JyeSwgdW5pbXBsZW1lbnRlZDogY29kZSBtb2RlbCAn
bGFyZ2UnIHdpdGggJy1mUElDJwo+Cj4gYW5kIC1tY21vZGVsPW1lZGFueSB3aWxsIGJlIHNpbGVu
dGx5IHVzZWQgaW5zdGVhZCwgY2F1c2luZyByZWxvY2F0aW9uCj4gZmFpbHVyZXMgYXQgcnVudGlt
ZSB3aXRoIHNvbWUgbWVtb3J5IGxheW91dHMgc2luY2UgLW1jbW9kZWw9bWVkYW55Cj4gcmVxdWly
ZXMgYWxsIGRhdGEgYW5kIGNvZGUgdG8gc3RheSB3aXRoaW4gYSBjb250aWd1b3VzIDRHaUIgcmFu
Z2UuCj4KPiBMZXQncyBkZWZlciB0aGUgY2hlY2sgZm9yIC1tY21vZGVsPWxhcmdlIHVudGlsIFBJ
Qy9QSUUgaXMgZW5zdXJlZAo+IGRpc2FibGVkLgo+Cj4gRml4ZXM6IGYxOTU3ZGM4YTMzNCAoIlJJ
U0MtVjogQWRkIHRvIGJ1aWxkIHN5c3RlbSIpCj4gUmVwb3J0ZWQtYnk6IEhhbiBHYW8gPGdhb2hh
bkBpc2Nhcy5hYy5jbj4KPiBTaWduZWQtb2ZmLWJ5OiBZYW8gWmkgPG1lQHppeWFvLmNjPgoKUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
