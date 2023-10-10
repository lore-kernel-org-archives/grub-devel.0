Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29DC8CD80AD
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 11:35:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqB0K-0003nC-Ld; Tue, 10 Oct 2023 07:34:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qqB0I-0003mo-1e
 for grub-devel@gnu.org; Tue, 10 Oct 2023 07:34:22 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qqB0G-0002Ax-0u
 for grub-devel@gnu.org; Tue, 10 Oct 2023 07:34:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42236 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205113AbjJJLeO (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 10 Oct 2023 13:34:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 10 Oct 2023 13:34:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: development@efficientek.com, iam@valdikss.org.ru, phcoder@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/2] disk: use maximum number of sectors for LBA
Message-ID: <20231010113411.jefk2c2wvrlbz52o@tomti.i.net-space.pl>
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231009150821.y2zubyp6w3nr5wzr@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231009150821.y2zubyp6w3nr5wzr@tomti.i.net-space.pl>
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

T24gTW9uLCBPY3QgMDksIDIwMjMgYXQgMDU6MDg6MjFQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgT2N0IDA2LCAyMDIzIGF0IDA4OjEwOjExUE0gKzAzMDAsIFZhbGRpa1NT
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gR1JVQjIgbGltaXRzIG51bWJlciBvZiBzZWN0b3Jz
IHJlYWQgYXQgb25jZSBpbiBMQkEgbW9kZSB0byB0aGUKPiA+IG51bWJlciByZXBvcnRlZCBpbiBD
SFMgZGlzayBnZW9tZXRyeSBieSBCSU9TLgo+ID4gVGhpcyBpcyB1bm5lY2Vzc2FyeSwgYXMgSUJN
L01TIElOVDEzIEV4dGVuc2lvbnMgZG9lcyBub3QgaGF2ZQo+ID4gc3VjaCBsaW1pdCBhbmQgaXQg
aXMgc2FmZSB0byByZWFkIHVwIHRvIDEyNyBzZWN0b3JzIGluIGEgc2luZ2xlIGNhbGwuCj4gPgo+
ID4gVGhpcyBmaXhlcyBncmVhdGx5IGluY3JlYXNlZCBib290IHRpbWVzIG9uIFdZU0UgQzEwTEUg
eDg2IHRoaW4KPiA+IGNsaWVudCB3aXRoIFBob2VuaXggYmlvcy4KPiA+Cj4gPiBTZWU6IGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvZDQyYTExZmEtMmE1OS1iNWU3LTA4YjEtZDJj
NjA0NDRiYjk5QHZhbGRpa3NzLm9yZy5ydS8KPiA+Cj4gPiBWYWxkaWtTUyAoMik6Cj4gPiAgIGRp
c2s6IHJlYWQgdXAgdG8gNjMgc2VjdG9ycyBpbiBMQkEgbW9kZQo+ID4gICBkaXNrOiBpbmNyZWFz
ZSBzZWN0b3Igc2l6ZSB1cCB0byAxMjcgZm9yIExCQSByZWFkcwo+Cj4gQWZ0ZXIgcmVhZGluZyB3
aG9sZSBkaXNjdXNzaW9uIGFib3V0IHRoaXMgcGF0Y2ggc2V0IEkgdGhpbmsgaXQgaXMgcXVpdGUK
PiBzYWZlIHRvIHRha2UgYm90aCBwYXRjaGVzIGludG8gdGhlIHJlbGVhc2UuIElmIHdlIHJlYWx5
IHdhbnQgdG8gYmUgb24gdGhlCj4gc2FmZSBzaWRlIHdlIGNhbiBkcm9wIHRoZSBzZWNvbmQgb25l
IGFuZCBtZXJnZSBpdCBhZnRlciB0aGUgcmVsZWFzZS4KClZhbGRpa1NTLCBWbGFkaW1pciBhbmQg
SSBhZ3JlZWQgd2Ugd2lsbCB0YWtlIHBhdGNoICMxIGludG8gdGhlIHJlbGVhc2UuClRoZSBwYXRj
aCAjMiB3aWxsIGJlIG1lcmdlZCBhZnRlciB0aGUgcmVsZWFzZS4gVGhvdWdoIHBsZWFzZSB1cGRh
dGUgYm90aApwYXRjaGVzIGFuZCBwb3N0IHYzIG5vdy4KClRoYW5rIHlvdSBmb3IgZGVidWdnaW5n
IGFuZCBmaXhpbmcgdGhpcyBpc3N1ZSEKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
