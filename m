Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 053D9C47258
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 14:49:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSI4b-0006LP-NE; Tue, 23 Jan 2024 09:48:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSI4Y-0006LB-J7; Tue, 23 Jan 2024 09:48:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rSI4X-0005iJ-3l; Tue, 23 Jan 2024 09:48:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53646 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2217079AbkAWOsO (ORCPT <rfc822;bug-hurd@gnu.org> + 1 other);
 Tue, 23 Jan 2024 15:48:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Jan 2024 15:48:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
Subject: Re: [PATCH] hurd: Find proper ld.so on 64bit systems
Message-ID: <20240123144813.dohnzaehcbprglff@tomti.i.net-space.pl>
References: <20240120201014.3ycze57us6zzsjgp@begin>
 <20240120201150.t4td3br6c6uho257@begin>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240120201150.t4td3br6c6uho257@begin>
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

T24gU2F0LCBKYW4gMjAsIDIwMjQgYXQgMDk6MTE6NTBQTSArMDEwMCwgU2FtdWVsIFRoaWJhdWx0
IHdyb3RlOgo+IFNpZ25lZC1vZmYtYnk6IFNhbXVlbCBUaGliYXVsdCA8c2FtdWVsLnRoaWJhdWx0
QGVucy1seW9uLm9yZz4KCk1heSBJIGFzayB5b3UgdG8gcmVwb3N0IHRoaXMgcGF0Y2ggd2l0aCBw
cm9wZXIgY29tbWl0IG1lc3NhZ2UgYW5kIGFkZGVkIFNpZ25lZC1vZmYtYnk/CgpEYW5pZWwKCj4g
U2FtdWVsIFRoaWJhdWx0LCBsZSBzYW0uIDIwIGphbnYuIDIwMjQgMjE6MTA6MTQgKzAxMDAsIGEg
ZWNyaXQ6Cj4gPiAtLS0KPiA+ICB1dGlsL2dydWIuZC8xMF9odXJkLmluIHwgMTEgKysrKysrKysr
LS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+
ID4KPiA+IGRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8xMF9odXJkLmluIGIvdXRpbC9ncnViLmQv
MTBfaHVyZC5pbgo+ID4gaW5kZXggN2QxZTQ2MzkxLi5mOWMzOTRlY2IgMTAwNjQ0Cj4gPiAtLS0g
YS91dGlsL2dydWIuZC8xMF9odXJkLmluCj4gPiArKysgYi91dGlsL2dydWIuZC8xMF9odXJkLmlu
Cj4gPiBAQCAtOTEsNyArOTEsMTQgQEAgaWYgJHthdF9sZWFzdF9vbmV9IDsgdGhlbiA6IDsgZWxz
ZQo+ID4gICAgZXhpdCAwCj4gPiAgZmkKPiA+Cj4gPiAtaWYgJHthbGxfb2ZfdGhlbX0gJiYgdGVz
dCAtZSAvbGliL2xkLnNvLjEgOyB0aGVuIDogOyBlbHNlCj4gPiAraWYgdGVzdCAtZSAnL2xpYi9s
ZC5zby4xJyA7IHRoZW4KPiA+ICsgIExEX1NPPS9saWIvbGQuc28uMQo+ID4gK2ZpCj4gPiAraWYg
dGVzdCAtZSAnL2xpYi9sZC14ODYtNjQuc28uMScgOyB0aGVuCj4gPiArICBMRF9TTz0vbGliL2xk
LXg4Ni02NC5zby4xCj4gPiArZmkKPiA+ICsKPiA+ICtpZiAke2FsbF9vZl90aGVtfSAmJiB0ZXN0
IC1uICIkTERfU08iIDsgdGhlbiA6IDsgZWxzZQo+ID4gICAgZ2V0dGV4dCAiU29tZSBIdXJkIHN0
dWZmIGZvdW5kLCBidXQgbm90IGVub3VnaCB0byBib290LiIgPiYyCj4gPiAgICBlY2hvID4mMgo+
ID4gICAgZXhpdCAxCj4gPiBAQCAtMjEwLDcgKzIxNyw3IEBAIEVPRgo+ID4gIAkJCSRob3N0X3Bv
cnRzIFxcCj4gPiAgCQkJLS1leGVjLXNlcnZlci10YXNrPSdcJHtleGVjLXRhc2t9JyAtVCB0eXBl
ZCAnXCR7cm9vdH0nIFxcCj4gPiAgCQkJJ1wkKGZzLXRhc2s9dGFzay1jcmVhdGUpJyAkcmVzdW1l
X3Rhc2sKPiA+IC0JbW9kdWxlCQkvbGliL2xkLnNvLjEgZXhlYyAvaHVyZC9leGVjICdcJChleGVj
LXRhc2s9dGFzay1jcmVhdGUpJwo+ID4gKwltb2R1bGUJCSRMRF9TTyBleGVjIC9odXJkL2V4ZWMg
J1wkKGV4ZWMtdGFzaz10YXNrLWNyZWF0ZSknCj4gPiAgfQo+ID4gIEVPRgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
