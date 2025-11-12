Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1FFACD484C
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 21:50:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJIid-0008R6-57; Wed, 12 Nov 2025 16:49:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJI3g-0000jT-AB
 for grub-devel@gnu.org; Wed, 12 Nov 2025 16:07:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJI3e-0001qB-TL
 for grub-devel@gnu.org; Wed, 12 Nov 2025 16:07:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51736 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2275061AblKLVHL (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Nov 2025 22:07:11 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Nov 2025 22:07:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 1/4] tests/erofs_test: Fix mkfs.erofs version test to
 not use process substitution bashism
Message-ID: <20251112210709.oizcvcn3uv3yuf7w@tomti.i.net-space.pl>
References: <cover.1762746714.git.development@efficientek.com>
 <803ca170fdee889b0a1127e25a4aa99455575cec.1762746714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <803ca170fdee889b0a1127e25a4aa99455575cec.1762746714.git.development@efficientek.com>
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

T24gU3VuLCBOb3YgMDksIDIwMjUgYXQgMDk6NTY6MjlQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIHNoZWxsIHVzZWQgdG8gcnVuIHRoZSB0ZXN0cyBpcyBnZW5lcmFsbHkgL2Jp
bi9zaCwgd2hpY2ggZG9lcyBub3QKPiBzdXBwb3J0IHByb2Nlc3Mgc3Vic3RpdHV0aW9uLgo+Cj4g
Rml4ZXM6IGI5OTBkZjBiZWY5ZSAodGVzdHMvdXRpbC9ncnViLWZzLXRlc3RlcjogRml4IEVST0ZT
IGxhYmVsIHRlc3RzIGluIGdydWItZnMtdGVzdGVyKQo+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gLS0tCj4gIHRlc3RzL3V0aWwv
Z3J1Yi1mcy10ZXN0ZXIuaW4gfCA4ICsrKystLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2Vy
dGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnVi
LWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KPiBpbmRleCBjYWM1
OGRhZmE4YWQuLjEwNmVkZmE4YTBmNCAxMDA2NDQKPiAtLS0gYS90ZXN0cy91dGlsL2dydWItZnMt
dGVzdGVyLmluCj4gKysrIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgo+IEBAIC01OTYs
MTEgKzU5NiwxMSBAQCBmb3IgTE9HU0VDU0laRSBpbiAkKHJhbmdlICIkTUlOTE9HU0VDU0laRSIg
IiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KPiAgCQkgICAgfCB4Im1pbml4MyIgfCB4cmVpc2VyZnNf
b2xkKQo+ICAJCSAgICBOT0ZTTEFCRUw9eTs7Cj4gIAkJeCJlcm9mc18iKikKPiAtCQkgICAgTUtG
U19FUk9GU19WRVJTSU9OPSQobWtmcy5lcm9mcyAtViAyPi9kZXYvbnVsbCB8IHRyICcgJyAnXG4n
IHwgZ3JlcCAnXlswLTldJykKPiAtCQkgICAgIyBjaGVjayBpZiB0aGUgdmVyc2lvbiBpcyBhdCBs
ZWFzdCAxLjYKCldoeSBkbyB5b3UgZHJvcCB0aGlzIGNvbW1lbnQ/Cgo+IC0JCSAgICBpZiBbICQo
c29ydCAtViA8KGVjaG8gIiRNS0ZTX0VST0ZTX1ZFUlNJT04iKSA8KGVjaG8gIjEuNiIpIHwgaGVh
ZCAtbiAxKSAhPSAiMS42IiBdOyB0aGVuCj4gKwkJICAgIFZFUj0kKG1rZnMuZXJvZnMgMj4vZGV2
L251bGwgfCBoZWFkIC1uMSB8IChyZWFkIF8gVjsgZWNobyAkVikpCgpJIHdvdWxkIGF2b2lkIGhl
cmUgc28gZ2VuZXJpYyBuYW1lIGFzIFZFUi4gU28sIHMvVkVSL01LRlNfRVJPRlNfVkVSU0lPTi8u
Li4KCnMvaGVhZCAtbjEvaGVhZCAtbiAxLwoKPiArCQkgICAgaWYgWyAiJChlY2hvIC1lICIke1ZF
Un1cbjEuNiIgfCBzb3J0IC1WIHwgaGVhZCAtbjEpIiAhPSAiMS42IiBdOyB0aGVuCgpzL2hlYWQg
LW4xL2hlYWQgLW4gMS8KCj4gIAkJCU5PRlNMQUJFTD15Cj4gLQkJICAgIGZpCj4gKwkJCXVuc2V0
IEZTTEFCRUwKPiArCQkgICAgZmk7Owo+ICAJICAgIGVzYWMKCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
