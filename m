Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 62DF4C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 18:20:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxtKk-0007L5-Rh; Tue, 31 Oct 2023 14:19:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxtKj-0007Kx-PV
 for grub-devel@gnu.org; Tue, 31 Oct 2023 14:19:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxtKi-00076y-83
 for grub-devel@gnu.org; Tue, 31 Oct 2023 14:19:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51486 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2192923AbjJaSTR (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 31 Oct 2023 19:19:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 31 Oct 2023 19:19:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efi: Set shim_lock_enabled even if validation is disabled
Message-ID: <20231031181913.6czdnntn3cehth4m@tomti.i.net-space.pl>
References: <20230719131600.95029-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230719131600.95029-1-julian.klode@canonical.com>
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

T24gV2VkLCBKdWwgMTksIDIwMjMgYXQgMDM6MTY6MDBQTSArMDIwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBJZiB2YWxpZGF0aW9uIGhhcyBiZWVuIGRpc2FibGVkIHZpYSBNb2tTYlN0
YXRlLCBzZWN1cmUgYm9vdCBvbiB0aGUKPiBmaXJtd2FyZSBpcyBzdGlsbCBlbmFibGVkLCBhbmQg
dGhlIGtlcm5lbCBmYWlscyB0byBib290Lgo+Cj4gVGhpcyBpcyBhIGJpdCBoYWNreSwgYmVjYXVz
ZSBzaGltX2xvY2sgaXMgbm90ICpmdWxseSogZW5hYmxlZCwgYnV0Cj4gaXQgdHJpZ2dlcnMgdGhl
IHJpZ2h0IGNvZGUgcGF0aHMuCj4KPiBVbHRpbWF0ZWx5LCBhbGwgdGhpcyB3aWxsIGJlIHJlc29s
dmVkIGJ5IHNoaW0gZ2FpbmluZyBpdCdzIG93biBpbWFnZQo+IGxvYWRpbmcgYW5kIHN0YXJ0aW5n
IHByb3RvY29sLCBzbyB0aGlzIGlzIG1vcmUgYSB0ZW1wb3Jhcnkgd29ya2Fyb3VuZC4KPgo+IEZp
eGVzOiA2NDI1YzEyY2QgKGVmaTogRmFsbGJhY2sgdG8gbGVnYWN5IG1vZGUgaWYgc2hpbSBpcyBs
b2FkZWQgb24geDg2IGFyY2hzKQo+Cj4gU2lnbmVkLW9mZi1ieTogSnVsaWFuIEFuZHJlcyBLbG9k
ZSA8anVsaWFuLmtsb2RlQGNhbm9uaWNhbC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9rZXJuL2Vm
aS9zYi5jIHwgMSArCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQo+Cj4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9zYi5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMK
PiBpbmRleCA2MDU1MGE2ZGEuLmVhMTVkNDUxNCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vy
bi9lZmkvc2IuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCj4gQEAgLTk1LDYgKzk1
LDcgQEAgZ3J1Yl9lZmlfZ2V0X3NlY3VyZWJvb3QgKHZvaWQpCj4gICAgaWYgKCEoYXR0ciAmIEdS
VUJfRUZJX1ZBUklBQkxFX1JVTlRJTUVfQUNDRVNTKSAmJiAqbW9rc2JzdGF0ZSA9PSAxKQo+ICAg
ICAgewo+ICAgICAgICBzZWN1cmVib290ID0gR1JVQl9FRklfU0VDVVJFQk9PVF9NT0RFX0RJU0FC
TEVEOwo+ICsgICAgICBzaGltX2xvY2tfZW5hYmxlZCA9IHRydWU7CgpJIGFtIG5vdCBoYXBweSB3
aXRoIHRoaXMgY2hhbmdlIGJ1dCBJIHVuZGVyc3RhbmQgd2UgbmVlZCBpdC4gU28sIEkgd2lsbAph
Y2NlcHQgdGhlIGNoYW5nZSBidXQgaXQgaGFzIHRvIGJlIG1hcmtlZCBhcyAiVE9ETyIgdGhpbmcg
aW4gdGhlIGNvbW1lbnQuCkFkZGl0aW9uYWxseSwgdGhlIGNvbW1lbnQgaGFzIHRvIGV4cGxhaW4g
d2h5IHdlIG5lZWQgaXQuIFBsZWFzZSBkbyBub3QKZm9yZ2V0IENDIGRpc3RybyBtYWludGFpbmVy
cyBhbmQgb3RoZXIgZm9sa3Mgd2hvIG1heSBiZSBpbnRlcmVzdGVkIGluCnRoaXMgY2hhbmdlLiBJ
ZiB5b3UgZG8gdGhhdCB5b3UgY2FuIGFkZCBteSBSQi4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
