Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E44B7C7115C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 12:42:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUPRp-0004Uz-UN; Wed, 25 Jun 2025 08:41:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uUPRl-0004UT-V2
 for grub-devel@gnu.org; Wed, 25 Jun 2025 08:41:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uUPRj-0006rN-Q2
 for grub-devel@gnu.org; Wed, 25 Jun 2025 08:41:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46282 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1094194AblFYMln (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Jun 2025 14:41:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Jun 2025 14:41:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 6/6] loader/efi/linux: Correctly terminate LoadOptions
 field
Message-ID: <20250625124142.bw6yg5ciq545n6te@tomti.i.net-space.pl>
References: <20250625064229.17960-1-frediano.ziglio@cloud.com>
 <20250625064229.17960-6-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250625064229.17960-6-frediano.ziglio@cloud.com>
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

SW4gZ2VuZXJhbCBwYXRjaGVzICMxLCAjMiwgIzQgYW5kICM1IG1ha2Ugc2Vuc2UgZm9yIG1lLiBT
bywgeW91IGNhbiBhZGQKbXkgUkIgdGhlcmUuLi4KCk9uIFdlZCwgSnVuIDI1LCAyMDI1IGF0IDA3
OjQyOjI3QU0gKzAxMDAsIEZyZWRpYW5vIFppZ2xpbyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBJ
ZiBhIHNpbXBsZSBzdHJpbmcgZm9yIGFyZ3VtZW50cyBhcmUgcGFzc2VkIGl0IHNob3VsZCBiZSBO
VUwKPiB0ZXJtaW5hdGVkLiBUaGlzIGlzIHRydWUgZm9yIG90aGVyIGNvZGUgYnV0IG5vdCBmb3Ig
ImxpbnV4Igo+IGNvbW1hbmQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZy
ZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+Cj4gLS0tCj4gQ2hhbmdlcyBzaW5jZSB2MQo+IC0gcmVt
b3ZlIHVzZWxlc3MgYXNzaWdubWVudC4KPgo+IENoYW5nZXMgc2luY2UgdjIKPiAtIHNwbGl0IGNo
YW5nZXM7Cj4gLSBjb3JyZWN0IHNwYWNpbmcuCj4gLS0tCj4gIGdydWItY29yZS9sb2FkZXIvZWZp
L2xpbnV4LmMgfCAyICsrCj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKPgo+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvbGludXguYwo+IGluZGV4IDlkZjQ5MTUwZS4uZTUzNTkzNDA4IDEwMDY0NAo+IC0tLSBh
L2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2Vm
aS9saW51eC5jCj4gQEAgLTIzMSw2ICsyMzEsOCBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3Rf
aW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCj4K
PiAgICBsZW4gPSBncnViX3V0ZjhfdG9fdXRmMTYgKGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25z
LCBsZW4sCj4gIAkJCSAgICAoZ3J1Yl91aW50OF90ICopIGFyZ3MsIChncnViX3NpemVfdCkgLTEs
IE5VTEwpOwo+ICsgIC8qIE5VTCB0ZXJtaW5hdGUgKi8KPiArICAoKGdydWJfZWZpX2NoYXIxNl90
ICopIGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zKVtsZW4rK10gPSAwOwoKSXQgc2VlbXMgdG8g
bWUgdGhpcyBpcyBkdWUgdG8gbGFjayBvZiB0ZXJtaW5hdGlvbiBpbiB0aGUgZWFybGllciBHUlVC
IGFyZ3MKY29weS4gU28sIHByb2JhYmx5IHRoaXMgc2hvdWxkIGJlIGZpeGVkIHRoZXJlLiBncnVi
X3N0cm5jcHkoKSBpbnN0ZWFkIG9mCmdydWJfbWVtY3B5KCk/IElmIHlvdSBkbyB0aGF0IHRoZW4g
cHJvYmFibHkgbXkgY29tbWVudCBmb3IgIzMgZG9lcyBub3QKbWFrZSBhIGxvdCBvZiBzZW5zZS4K
CkFuZCBwYXRjaCBzZXQgbWlzc2VzIGNvdmVyIGxldHRlci4uLgoKRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
