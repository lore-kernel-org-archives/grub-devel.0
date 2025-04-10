Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D71C5C369A5
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 15:33:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2tti-0007pt-SZ; Thu, 10 Apr 2025 11:32:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u2ttW-0007pW-TD
 for grub-devel@gnu.org; Thu, 10 Apr 2025 11:32:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u2ttU-00075n-MP
 for grub-devel@gnu.org; Thu, 10 Apr 2025 11:32:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45058 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1590922AblDJPck (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 10 Apr 2025 17:32:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 10 Apr 2025 17:32:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] ia64: Disable optimizations using floating-point
 arithmetics
Message-ID: <20250410153239.nvdjv2dmz6yjh2zf@tomti.i.net-space.pl>
References: <20250410104545.3758686-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250410104545.3758686-1-phcoder@gmail.com>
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

T24gVGh1LCBBcHIgMTAsIDIwMjUgYXQgMDE6NDU6MzdQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBUaGV5IGRvbid0IHdvcmsgaW4gc2tpIGVtdWxhdG9yIGFuZCB3ZSBkb24n
dCByZWFsbHkgbmVlZCB0aGVtCj4KPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtv
IDxwaGNvZGVyQGdtYWlsLmNvbT4KPiAtLS0KPiAgY29uZmlndXJlLmFjICAgICAgICAgICAgICAg
IHwgNCArKy0tCj4gIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiB8IDIgKy0KPiAgMiBmaWxl
cyBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0
IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCj4gaW5kZXggMjVmM2ZmOTMyLi5lY2I4YmM2
NjYgMTAwNjQ0Cj4gLS0tIGEvY29uZmlndXJlLmFjCj4gKysrIGIvY29uZmlndXJlLmFjCj4gQEAg
LTkzMyw5ICs5MzMsOSBAQCBpZiB0ZXN0IHgiJHBsYXRmb3JtIiAhPSB4ZW11IDsgdGhlbgo+ICAJ
CSAgICAgICAgIFtncnViX2N2X3RhcmdldF9jY19zb2Z0X2Zsb2F0PSItbWFyY2g9cnY2NGltYWNf
emljc3JfemlmZW5jZWkgLW1hYmk9bHA2NCJdLCBbXSkKPiAgICAgIGZpCj4gICAgICBpZiB0ZXN0
ICJ4JHRhcmdldF9jcHUiID0geGlhNjQ7IHRoZW4KPiAtICAgICAgIENGTEFHUz0iJFRBUkdFVF9D
RkxBR1MgLW1uby1pbmxpbmUtZmxvYXQtZGl2aWRlIC1tbm8taW5saW5lLXNxcnQgLVdlcnJvciIK
PiArICAgICAgIENGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW1uby1pbmxpbmUtaW50LWRpdmlkZSAt
bW5vLWlubGluZS1mbG9hdC1kaXZpZGUgLW1uby1pbmxpbmUtc3FydCAtV2Vycm9yIgo+ICAgICAg
ICAgQUNfQ09NUElMRV9JRkVMU0UoW0FDX0xBTkdfUFJPR1JBTShbW11dLCBbW11dKV0sCj4gLQkJ
ICAgICAgICAgW2dydWJfY3ZfdGFyZ2V0X2NjX3NvZnRfZmxvYXQ9Ii1tbm8taW5saW5lLWZsb2F0
LWRpdmlkZSAtbW5vLWlubGluZS1zcXJ0Il0sIFtdKQo+ICsJCSAgICAgICAgIFtncnViX2N2X3Rh
cmdldF9jY19zb2Z0X2Zsb2F0PSItbW5vLWlubGluZS1pbnQtZGl2aWRlIC1tbm8taW5saW5lLWZs
b2F0LWRpdmlkZSAtbW5vLWlubGluZS1zcXJ0Il0sIFtdKQoKSSB0aGluayB5b3UgYXJlIGRlYWxp
bmcgd2l0aCBpbnQgaW5zdGVhZCBvZiBmbG9hdC4gSSBzdXBwb3NlIHRoZSBzdWJqZWN0CmhhcyB0
byBiZSBmaXhlZC4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
