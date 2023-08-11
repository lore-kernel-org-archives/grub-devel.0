Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0AC6EEB64DD
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 16:27:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUUyq-0005Xf-9D; Fri, 11 Aug 2023 12:27:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUyn-0005XJ-G7
 for grub-devel@gnu.org; Fri, 11 Aug 2023 12:27:13 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUyi-00057B-AM
 for grub-devel@gnu.org; Fri, 11 Aug 2023 12:27:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44368 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183245AbjHKQ1D (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Aug 2023 18:27:03 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Aug 2023 18:26:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: =?utf-8?Q?Micha=C5=82?= Grzelak <mchl.grzlk@gmail.com>, grub-devel@gnu.org
Subject: Re: [PATCH 1/1] configure.ac: Fix SDL2 typo by referencing value
Message-ID: <20230811162658.o4ocls5jirxzqccn@tomti.i.net-space.pl>
References: <20230718224821.9928-1-mchl.grzlk@gmail.com>
 <20230718224821.9928-2-mchl.grzlk@gmail.com>
 <20230719175339.aq4mfvmp7nhc5eht@jak-t14-g3>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230719175339.aq4mfvmp7nhc5eht@jak-t14-g3>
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

T24gV2VkLCBKdWwgMTksIDIwMjMgYXQgMDc6NTM6MzlQTSArMDIwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBPbiBXZWQsIEp1bCAxOSwgMjAyMyBhdCAxMjo0ODoyMUFNICswMjAwLCBN
aWNoYcWCIEdyemVsYWsgd3JvdGU6Cj4gPiBEdXJpbmcgY29uZmlndXJhdGlvbiBvZiBTREwyLCB2
YXJpYWJsZSBlbmFibGVfZ3J1Yl9lbXVfc2RsMiBpcyBjaGVja2VkCj4gPiB3aGV0aGVyIHRvIHRo
cm93IGFuIGVycm9yIG1lc3NhZ2UuIEhvd2VyZXZlciwgZXJyb3IgY291bGQgbm90IGhhcHBlbgo+
ID4gYmVjYXVzZSB0d28gdW5lcXVhbCBzdHJpbmdzIHdlcmUgY29tcGFyZWQuIEZpeCB0aGlzIGJ5
IHJlZmVyZW5jaW5nCj4gPiB2YWx1ZSBvZiBlbmFibGVfZ3J1Yl9lbXVfc2RsMiwgbm90IG5hbWUu
Cj4gPgo+ID4gRml4ZXM6IDE3ZDZhYzFhNyAoZW11OiBBZGQgU0RMMiBzdXBwb3J0KQo+ID4KPiA+
IFNpZ25lZC1vZmYtYnk6IE1pY2hhxYIgR3J6ZWxhayA8bWNobC5ncnpsa0BnbWFpbC5jb20+Cj4g
PiAtLS0KPiA+ICBjb25maWd1cmUuYWMgfCAyICstCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5h
YyBiL2NvbmZpZ3VyZS5hYwo+ID4gaW5kZXggMDE1MDBmZmRmLi4yN2M1OTE4ZmEgMTAwNjQ0Cj4g
PiAtLS0gYS9jb25maWd1cmUuYWMKPiA+ICsrKyBiL2NvbmZpZ3VyZS5hYwo+ID4gQEAgLTE2MDks
NyArMTYwOSw3IEBAIGlmIHRlc3QgIiRwbGF0Zm9ybSIgPSBlbXU7IHRoZW4KPiA+ICAgICAgICAg
ICAgICBBQ19TVUJTVChIQVZFX1NETDIpXSwKPiA+ICAgICAgICAgICAgICBbZ3J1Yl9lbXVfc2Rs
Ml9leGN1c2U9ImxpYlNETDIgbGlicmFyaWVzIGFyZSByZXF1aXJlZCB0byBidWlsZCBcYGdydWIt
ZW11JyB3aXRoIFNETDIgc3VwcG9ydCJdKQo+ID4gICAgW2ZpXQo+ID4gLSAgaWYgdGVzdCB4ImVu
YWJsZV9ncnViX2VtdV9zZGwyIiA9IHh5ZXMgJiYgdGVzdCB4IiRncnViX2VtdV9zZGwyX2V4Y3Vz
ZSIgIT0geCA7IHRoZW4KPiA+ICsgIGlmIHRlc3QgeCIkZW5hYmxlX2dydWJfZW11X3NkbDIiID0g
eHllcyAmJiB0ZXN0IHgiJGdydWJfZW11X3NkbDJfZXhjdXNlIiAhPSB4IDsgdGhlbgo+ID4gICAg
ICBBQ19NU0dfRVJST1IoW1NETDIgc3VwcG9ydCBmb3IgZ3J1Yi1lbXUgd2FzIGV4cGxpY2l0bHkg
cmVxdWVzdGVkIGJ1dCBjYW4ndCBiZSBjb21waWxlZCAoJGdydWJfZW11X3NkbDJfZXhjdXNlKV0p
Cj4gPiAgICBmaQo+ID4gICAgaWYgdGVzdCB4IiRncnViX2VtdV9zZGwyX2V4Y3VzZSIgPSB4IDsg
dGhlbgo+ID4gLS0KPiA+IDIuMzcuMwo+ID4KPgo+IFJldmlld2VkLWJ5OiBKdWxpYW4gQW5kcmVz
IEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fub25pY2FsLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
