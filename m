Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6759C4332F
	for <grub-devel@archiver.kernel.org>; Mon, 13 Nov 2023 16:19:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2ZeQ-0006Pu-Gd; Mon, 13 Nov 2023 11:19:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r2ZeP-0006Pl-Lr
 for grub-devel@gnu.org; Mon, 13 Nov 2023 11:19:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r2ZeO-0004ii-5j
 for grub-devel@gnu.org; Mon, 13 Nov 2023 11:19:01 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37972 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206776AbjKMQSw (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Nov 2023 17:18:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Nov 2023 17:18:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Glenn Washburn <development@efficientek.com>,
 Chris Coulson <chris.coulson@canonical.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efi: Initialize canary to non-zero value
Message-ID: <20231113161850.ua3m7friwwujv2kl@tomti.i.net-space.pl>
References: <20231112032342.2889770-1-development@efficientek.com>
 <cd0c4bfb-314d-4d6c-a342-1eed700a15a1@gmx.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cd0c4bfb-314d-4d6c-a342-1eed700a15a1@gmx.de>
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

T24gU3VuLCBOb3YgMTIsIDIwMjMgYXQgMDg6MjI6NDJBTSArMDEwMCwgSGVpbnJpY2ggU2NodWNo
YXJkdCB3cm90ZToKPiBPbiAxMS8xMi8yMyAwNDoyMywgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4g
PiBUaGUgY2FuYXJ5LCBfX3N0YWNrX2Noa19ndWFyZCwgaXMgaW4gdGhlIEJTUyBhbmQgc28gd2ls
bCBnZXQgaW5pdGlhbGl6ZWQgdG8KPiA+IHplcm8gaWYgaXQgaXMgbm90IGV4cGxpY2l0bHkgaW5p
dGlhbGl6ZWQuIElmIHRoZSBVRUZJIGZpcm13YXJlIGRvZXMgbm90Cj4gPiBzdXBwb3J0IHRoZSBS
TkcgcHJvdG9jb2wsIHRoZW4gdGhlIGNhbmFyeSB3aWxsIG5vdCBiZSByYW5kb21pemVkIGFuZCB3
aWxsCj4gPiBiZSB1c2VkIGFzIHplcm8uIFRoaXMgc2VlbXMgbGlrZSBhIHBvc3NpYmx5IGVhc2ll
ciB2YWx1ZSB0byB3cml0ZSBieSBhbgo+ID4gYXR0YWNrZXIuIEluaXRpYWxpemUgY2FuYXJ5IHRv
IHN0YXRpYyByYW5kb20gYnl0ZXMsIHNvIHRoYXQgaXQgaXMgc3RpbGwKPiA+IHJhbmRvbSB3aGVu
IHRoZXJlIGlzIG5vdCBSTkcgcHJvdG9jb2wuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogR2xlbm4g
V2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KPgo+IFJldmlld2VkLWJ5OiBI
ZWlucmljaCBTY2h1Y2hhcmR0IDx4eXByb24uZ2xwa0BnbXguZGU+CgpSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCj4gPiAtLS0KPiA+ICAgZ3J1Yi1j
b3JlL2tlcm4vZWZpL2luaXQuYyB8IDIgKy0KPiA+ICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0
aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJu
L2VmaS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9lZmkvaW5pdC5jCj4gPiBpbmRleCAwZTI4YmVh
MTdhNzYuLmI4NWQ5OGNhNDdmZCAxMDA2NDQKPiA+IC0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9p
bml0LmMKPiA+ICsrKyBiL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKPiA+IEBAIC00MSw3ICs0
MSw3IEBAIHN0YXRpYyBncnViX2d1aWRfdCBybmdfcHJvdG9jb2xfZ3VpZCA9IEdSVUJfRUZJX1JO
R19QUk9UT0NPTF9HVUlEOwo+ID4KPiA+ICAgc3RhdGljIGdydWJfZWZpX3VpbnQ4X3Qgc3RhY2tf
Y2hrX2d1YXJkX2J1ZlszMl07Cj4gPgo+ID4gLWdydWJfYWRkcl90IF9fc3RhY2tfY2hrX2d1YXJk
Owo+ID4gK2dydWJfYWRkcl90IF9fc3RhY2tfY2hrX2d1YXJkID0gKGdydWJfYWRkcl90KSAweDky
ZjJiN2UyZjE5M2IyNWM7CgpJIHdvdWxkIGFkZCBsYXN0IHNlbnRlbmNlIGZyb20gdGhlIGNvbW1p
dCBtZXNzYWdlIGJlZm9yZSB0aGlzIGxpbmUuCkkgY2FuIGRvIGl0IGZvciB5b3UgYmVmb3JlIHB1
c2guLi4KCj4gPgo+ID4gICB2b2lkIF9fYXR0cmlidXRlX18gKChub3JldHVybikpCj4gPiAgIF9f
c3RhY2tfY2hrX2ZhaWwgKHZvaWQpCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
