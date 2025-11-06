Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03219CCFA05
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 13:06:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGzgv-0008Tr-Gu; Thu, 06 Nov 2025 08:06:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGzgt-0008Tj-DE
 for grub-devel@gnu.org; Thu, 06 Nov 2025 08:06:15 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGzgo-0006Mz-Je
 for grub-devel@gnu.org; Thu, 06 Nov 2025 08:06:15 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40884 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S175888AblKFNGG (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Nov 2025 14:06:06 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Nov 2025 14:06:03 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org
Subject: Re: [PATCH 1/3] util/grub.d/00_header.in: Disable loading all_video
 for EFI
Message-ID: <20251106130603.azs4lhi7azpiaqwe@tomti.i.net-space.pl>
References: <20251106024756.7050-1-adhamilt@gmail.com>
 <20251106024756.7050-2-adhamilt@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251106024756.7050-2-adhamilt@gmail.com>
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

T24gV2VkLCBOb3YgMDUsIDIwMjUgYXQgMDg6NDc6NTRQTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IExvYWRpbmcgYWxsX3ZpZGVvIGZvciBFRkkgY2FuIGNhdXNlIHZpZGVvIGlzc3Vl
cyBpbiBzb21lIGNhc2VzCj4gc2luY2UgYm9jaHMgLyBjaXJydXMgbWF5IGNvbmZsaWN0IHdpdGgg
dGhlbS4gQ2hhbmdlIGRlZmF1bHQKCnMjYm9jaHMgLyBjaXJydXMgbWF5IGNvbmZsaWN0IHdpdGgg
dGhlbSNHUlVCIEJvY2hzL0NpcnJ1cyBkcml2ZXJzIG1heSBjb25mbGljdCB3aXRoIG5hdGl2ZSBF
RkkgZHJpdmVycyMKCj4gYmVoYXZpb3IgZm9yIEVGSSB0byBvbmx5IGxvYWQgRUZJIHNwZWNpZmlj
IHZpZGVvIG1vZHVsZXMuCj4gQWxzbyBpbmNsdWRlIGEgbmV3IGVudmlyb25tZW50IHZhcmlhYmxl
IHRvIHJlc3RvcmUgdGhlIG9sZAo+IGJlaGF2aW9yIGlmIG5lZWRlZC4KPgo+IEZpeGVzOiBodHRw
czovL3NhdmFubmFoLmdudS5vcmcvYnVncy9pbmRleC5waHA/NjYyMDAKPgo+IFNpZ25lZC1vZmYt
Ynk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+IC0tLQo+ICB1dGlsL2dy
dWIuZC8wMF9oZWFkZXIuaW4gfCAxNiArKysrKysrKysrKysrKystCj4gIDEgZmlsZSBjaGFuZ2Vk
LCAxNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvdXRpbC9n
cnViLmQvMDBfaGVhZGVyLmluIGIvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCj4gaW5kZXggOWQz
NmZlZGEzLi5hNGE1MTZhZWMgMTAwNjQ0Cj4gLS0tIGEvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmlu
Cj4gKysrIGIvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCj4gQEAgLTEyNCwxMCArMTI0LDI0IEBA
IGlmIFsgLW4gIiR7R1JVQl9WSURFT19CQUNLRU5EfSIgXTsgdGhlbgo+ICAgIGluc21vZCAke0dS
VUJfVklERU9fQkFDS0VORH0KPiAgRU9GCj4gIGVsc2UKPiArIyBGb3IgRUZJLCB1c2UgRUZJIHZp
ZGVvIGJ5IGRlZmF1bHQgdG8gYXZvaWQgY29uZmxpY3QgYmV0d2VlbgoKcy9FRkkgdmlkZW8vRUZJ
IHZpZGVvIGRyaXZlcnMgb25seS8KCj4gKyMgYm9jaHMgLyBjaXJydXMgYW5kIEVGSSB2aWRlby4g
SWYgR1JVQl9GT1JDRV9FRklfQUxMVklERU8gaXMKCnMjYm9jaHMgLyBjaXJydXMgYW5kIEVGSSB2
aWRlbyNHUlVCIEJvY2hzL0NpcnJ1cyBhbmQgbmF0aXZlIEVGSSBkcml2ZXJzIwoKLi4uIG9yIHNv
bWV0aGluZyBsaWtlIHRoYXQuLi4KCj4gKyMgc2V0L3RydWUgdGhlbiBkZWZlciBiYWNrIHRvIGFs
bF92aWRlbyBldmVuIGZvciBFRkkuCj4gK2lmIFsgIiR7R1JVQl9GT1JDRV9FRklfQUxMVklERU99
IiA9ICIxIiBdOyB0aGVuCgpzL0dSVUJfRk9SQ0VfRUZJX0FMTFZJREVPL0dSVUJfRk9SQ0VfRUZJ
X0FMTF9WSURFTy8KCi4uLiB0byBtYWtlIG5hbWluZyBjb25zaXN0ZW50IHdpdGggY3VycmVudGx5
IGV4aXN0aW5nIG5hbWVzLi4uCgpBbmQgSSB3b3VsZCBtZXJnZSBhbGwgdGhyZWUgcGF0Y2hlcyBp
bnRvIG9uZS4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
