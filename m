Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A6FEC001E0
	for <grub-devel@archiver.kernel.org>; Sat, 12 Aug 2023 16:53:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUrrN-0003hQ-V0; Sat, 12 Aug 2023 12:53:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qUrrL-0003fR-Cl
 for grub-devel@gnu.org; Sat, 12 Aug 2023 12:53:03 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qUrrJ-0000Je-CC
 for grub-devel@gnu.org; Sat, 12 Aug 2023 12:53:03 -0400
Received: from [10.0.122.34] (unknown [62.214.191.67])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 4FB6A61E5FE03;
 Sat, 12 Aug 2023 18:52:43 +0200 (CEST)
Message-ID: <6a62698a-411f-4b75-b7bd-ed57b7da07a4@molgen.mpg.de>
Date: Sat, 12 Aug 2023 18:52:41 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] configure.ac: Fix SDL2 typo by referencing value
To: =?UTF-8?Q?Micha=C5=82_Grzelak?= <mchl.grzlk@gmail.com>
Cc: dkiper@net-space.pl, grub-devel@gnu.org
References: <20230718224821.9928-1-mchl.grzlk@gmail.com>
 <20230718224821.9928-2-mchl.grzlk@gmail.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20230718224821.9928-2-mchl.grzlk@gmail.com>
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx3.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RGVhciBNaWNoYcWCLAoKClRoYW5rIHlvdSBmb3IgeW91ciBwYXRjaC4KCkFtIDE5LjA3LjIzIHVt
IDAwOjQ4IHNjaHJpZWIgTWljaGHFgiBHcnplbGFrOgo+IER1cmluZyBjb25maWd1cmF0aW9uIG9m
IFNETDIsIHZhcmlhYmxlIGVuYWJsZV9ncnViX2VtdV9zZGwyIGlzIGNoZWNrZWQKPiB3aGV0aGVy
IHRvIHRocm93IGFuIGVycm9yIG1lc3NhZ2UuIEhvd2VyZXZlciwgZXJyb3IgY291bGQgbm90IGhh
cHBlbgoKSG93ZXZlcgoKPiBiZWNhdXNlIHR3byB1bmVxdWFsIHN0cmluZ3Mgd2VyZSBjb21wYXJl
ZC4gRml4IHRoaXMgYnkgcmVmZXJlbmNpbmcKPiB2YWx1ZSBvZiBlbmFibGVfZ3J1Yl9lbXVfc2Rs
Miwgbm90IG5hbWUuCj4gCj4gRml4ZXM6IDE3ZDZhYzFhNyAoZW11OiBBZGQgU0RMMiBzdXBwb3J0
KQo+IAo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhxYIgR3J6ZWxhayA8bWNobC5ncnpsa0BnbWFpbC5j
b20+Cj4gLS0tCj4gICBjb25maWd1cmUuYWMgfCAyICstCj4gICAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFj
IGIvY29uZmlndXJlLmFjCj4gaW5kZXggMDE1MDBmZmRmLi4yN2M1OTE4ZmEgMTAwNjQ0Cj4gLS0t
IGEvY29uZmlndXJlLmFjCj4gKysrIGIvY29uZmlndXJlLmFjCj4gQEAgLTE2MDksNyArMTYwOSw3
IEBAIGlmIHRlc3QgIiRwbGF0Zm9ybSIgPSBlbXU7IHRoZW4KPiAgICAgICAgICAgICAgIEFDX1NV
QlNUKEhBVkVfU0RMMildLAo+ICAgICAgICAgICAgICAgW2dydWJfZW11X3NkbDJfZXhjdXNlPSJs
aWJTREwyIGxpYnJhcmllcyBhcmUgcmVxdWlyZWQgdG8gYnVpbGQgXGBncnViLWVtdScgd2l0aCBT
REwyIHN1cHBvcnQiXSkKPiAgICAgW2ZpXQo+IC0gIGlmIHRlc3QgeCJlbmFibGVfZ3J1Yl9lbXVf
c2RsMiIgPSB4eWVzICYmIHRlc3QgeCIkZ3J1Yl9lbXVfc2RsMl9leGN1c2UiICE9IHggOyB0aGVu
Cj4gKyAgaWYgdGVzdCB4IiRlbmFibGVfZ3J1Yl9lbXVfc2RsMiIgPSB4eWVzICYmIHRlc3QgeCIk
Z3J1Yl9lbXVfc2RsMl9leGN1c2UiICE9IHggOyB0aGVuCj4gICAgICAgQUNfTVNHX0VSUk9SKFtT
REwyIHN1cHBvcnQgZm9yIGdydWItZW11IHdhcyBleHBsaWNpdGx5IHJlcXVlc3RlZCBidXQgY2Fu
J3QgYmUgY29tcGlsZWQgKCRncnViX2VtdV9zZGwyX2V4Y3VzZSldKQo+ICAgICBmaQo+ICAgICBp
ZiB0ZXN0IHgiJGdydWJfZW11X3NkbDJfZXhjdXNlIiA9IHggOyB0aGVuCgpSZXZpZXdlZC1ieTog
UGF1bCBNZW56ZWwgPHBtZW56ZWxAbW9sZ2VuLm1wZy5kZT4KCgpLaW5kIHJlZ2FyZHMsCgpQYXVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
