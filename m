Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD1A7C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 11:12:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7vVg-0007YK-33; Fri, 17 May 2024 07:12:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s7vVd-0007Un-EH
 for grub-devel@gnu.org; Fri, 17 May 2024 07:12:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s7vVb-0006nm-Od
 for grub-devel@gnu.org; Fri, 17 May 2024 07:12:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47388 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S79126AbkEQLMR (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 17 May 2024 13:12:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 17 May 2024 13:12:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org, Glenn Washburn <development@efficientek.com>,
 Nikolaos Chatzikonstantinou <nchatz314@gmail.com>,
 Oskari Pirhonen <xxc3ncoredxx@gmail.com>, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH 2/3] Adjust import script, definitions and API users for
 libgcrypt 1.10
Message-ID: <20240517111215.qqa6lgojij3n2qtz@tomti.i.net-space.pl>
References: <20240516182743.2350-1-phcoder@gmail.com>
 <20240516182743.2350-2-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240516182743.2350-2-phcoder@gmail.com>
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

UGxlYXNlIGFkZCBhIGNvbW1pdCBtZXNzYWdlIGFuZCBTT0IuLi4KCkFkZGl0aW9uYWxseSwgcGxl
YXNlIGV4cGFuZCAiVXBkYXRpbmcgZXh0ZXJuYWwgY29kZSIgaW4gR1JVQiBkZXYKZG9jdW1lbnRh
dGlvbiB3aXRoIGEgZGVzY3JpcHRpb24gaG93IHRvIHVwZGF0ZSBsaWJnY3J5cHQuCgpPbiBUaHUs
IE1heSAxNiwgMjAyNCBhdCAwOToyNzo0MlBNICswMzAwLCBWbGFkaW1pciBTZXJiaW5lbmtvIHdy
b3RlOgo+IC0tLQo+ICBhdXRvZ2VuLnNoICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
fCAgIDEgKwoKU2hvdWxkIG5vdCBhdXRvZ2VuLnNoIHJlbW92ZSBsaWJnY3J5cHQtZ3J1YiB3aGVu
IGl0IGV4aXN0cz8KSWYgeWVzIHRoZW4gaXQgc2hvdWxkIGJlIHNlcGFyYXRlIHBhdGNoLgoKPiAg
Y29uZi9NYWtlZmlsZS5jb21tb24gICAgICAgICAgICAgICAgICAgICAgIHwgICA0ICstCj4gIGdy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgICAgICAgICB8ICAzNiArLQo+ICBncnVi
LWNvcmUvY29tbWFuZHMvaGFzaHN1bS5jICAgICAgICAgICAgICAgfCAgIDIgKy0KPiAgZ3J1Yi1j
b3JlL2NvbW1hbmRzL2xlZ2FjeWNmZy5jICAgICAgICAgICAgIHwgICA2ICstCj4gIGdydWItY29y
ZS9jb21tYW5kcy9wZ3AuYyAgICAgICAgICAgICAgICAgICB8IDExNCArLS0tCj4gIGdydWItY29y
ZS9jb21tYW5kcy94bnVfdXVpZC5jICAgICAgICAgICAgICB8ICAgMiArLQo+ICBncnViLWNvcmUv
ZGlzay9jcnlwdG9kaXNrLmMgICAgICAgICAgICAgICAgfCAgIDIgKy0KPiAgZ3J1Yi1jb3JlL2lv
L2d6aW8uYyAgICAgICAgICAgICAgICAgICAgICAgIHwgICAyICstCj4gIGdydWItY29yZS9pby9s
em9waW8uYyAgICAgICAgICAgICAgICAgICAgICB8ICAgMiArLQo+ICBncnViLWNvcmUvbGliL2Fk
bGVyMzIuYyAgICAgICAgICAgICAgICAgICAgfCAgMjEgKy0KPiAgZ3J1Yi1jb3JlL2xpYi9iNjRk
ZWMuYyAgICAgICAgICAgICAgICAgICAgIHwgMjkzICsrKysrKysrKwo+ICBncnViLWNvcmUvbGli
L2NyYzY0LmMgICAgICAgICAgICAgICAgICAgICAgfCAgMjQgKy0KPiAgZ3J1Yi1jb3JlL2xpYi9j
cnlwdG8uYyAgICAgICAgICAgICAgICAgICAgIHwgMjQ1ICsrKysrKystCj4gIGdydWItY29yZS9s
aWIvbGliZ2NyeXB0L3NyYy9nY3J5cHQtaW50LmggICB8ICA1MSAtLQo+ICBncnViLWNvcmUvbGli
L2xpYmdjcnlwdF93cmFwL2NpcGhlcl93cmFwLmggfCAgMTIgKy0KPiAgZ3J1Yi1jb3JlL2xpYi9s
aWJnY3J5cHRfd3JhcC9tZC5jICAgICAgICAgIHwgNjg3ICsrKysrKysrKysrKysrKysrKysrKwo+
ICBncnViLWNvcmUvbGliL2xpYmdjcnlwdF93cmFwL21lbS5jICAgICAgICAgfCAgODMgKystCj4g
IGdydWItY29yZS9saWIveHplbWJlZC94el9kZWNfc3RyZWFtLmMgICAgICB8ICAxOCArLQo+ICBn
cnViLWNvcmUvdGVzdHMvZHNhX3NleHBfdGVzdC5jICAgICAgICAgICAgfCAxMDcgKysrKwo+ICBn
cnViLWNvcmUvdGVzdHMvcnNhX3NleHBfdGVzdC5jICAgICAgICAgICAgfCAgODEgKysrCgpJIHdv
dWxkIGFkZCB0aGVzZSB0ZXN0cyBpbiBzZXBhcmF0ZSBwYXRjaGVzLgoKPiAgaW5jbHVkZS9ncnVi
L2NyeXB0by5oICAgICAgICAgICAgICAgICAgICAgIHwgMjYxICsrKysrKy0tCj4gIGluY2x1ZGUv
Z3J1Yi9nY3J5cHQvZ3BnLWVycm9yLmggICAgICAgICAgICB8ICAgOSArCj4gIHV0aWwvZ3J1Yi1m
c3Rlc3QuYyAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgMiArLQo+ICB1dGlsL2ltcG9ydF9n
Y3J5LnB5ICAgICAgICAgICAgICAgICAgICAgICAgfCAxMjIgKystLQo+ICB1dGlsL2ltcG9ydF9n
Y3J5cHRfaW50aC5zZWQgICAgICAgICAgICAgICAgfCAgMTcgKwo+ICB1dGlsL2ltcG9ydF9nY3J5
cHRoLnNlZCAgICAgICAgICAgICAgICAgICAgfCAgIDIgLQo+ICAyNyBmaWxlcyBjaGFuZ2VkLCAx
OTQyIGluc2VydGlvbnMoKyksIDI2NCBkZWxldGlvbnMoLSkKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0
IGdydWItY29yZS9saWIvYjY0ZGVjLmMKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9s
aWIvbGliZ2NyeXB0X3dyYXAvbWQuYwo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL3Rl
c3RzL2RzYV9zZXhwX3Rlc3QuYwo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL3Rlc3Rz
L3JzYV9zZXhwX3Rlc3QuYwo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgdXRpbC9pbXBvcnRfZ2NyeXB0
X2ludGguc2VkCgpIbW1tLi4uIENvdWxkIG5vdCB3ZSBzcGxpdCBmdXJ0aGVyIHRoaXMgcGF0Y2gg
c2V0PwoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
