Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 23B52C2D0CD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 17:14:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH43l-0003PH-Pb; Mon, 19 May 2025 13:13:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uH43k-0003Op-4C
 for grub-devel@gnu.org; Mon, 19 May 2025 13:13:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uH43i-0001mP-7y
 for grub-devel@gnu.org; Mon, 19 May 2025 13:13:51 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60072 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998664AblESRNq (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 19 May 2025 19:13:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 19 May 2025 19:13:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Shreenidhi Shedi <yesshedi@gmail.com>
Cc: grub-devel@gnu.org, alexey.makhalov@broadcom.com, daniel.kiper@oracle.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Subject: Re: [PATCH v1 1/2] envblk: ignore empty new lines while parsing env
 files
Message-ID: <20250519171345.jbl5r65uabinse67@tomti.i.net-space.pl>
References: <20250518075121.76584-1-yesshedi@gmail.com>
 <20250518075121.76584-2-yesshedi@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250518075121.76584-2-yesshedi@gmail.com>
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

T24gU3VuLCBNYXkgMTgsIDIwMjUgYXQgMDE6MjE6MjBQTSArMDUzMCwgU2hyZWVuaWRoaSBTaGVk
aSB3cm90ZToKPiBGcm9tOiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNoZWRpQGJyb2Fk
Y29tLmNvbT4KPgo+IEVudmlyb25tZW50IGZpbGVzIG1heSBjb250YWluIGVtcHR5IGxpbmVzLCB3
aGljaCBzaG91bGQgYmUKPiBpZ25vcmVkIGR1cmluZyBwYXJzaW5nLiBDdXJyZW50bHksIHRoZXNl
IGxpbmVzIGFyZSBub3Qgc2tpcHBlZCBhbmQKPiByZXN1bHRpbmcgaW4gaW5jb3JyZWN0IGJlaGF2
aW9yLiBUaGlzIHBhdGNoIGFkZHMgYSBjaGVjayB0byBza2lwIGVtcHR5Cj4gbGluZXMgYWxvbmcg
d2l0aCB0aG9zZSBzdGFydGluZyB3aXRoIGAjJy4KPgo+IFNpZ25lZC1vZmYtYnk6IFNocmVlbmlk
aGkgU2hlZGkgPHNocmVlbmlkaGkuc2hlZGlAYnJvYWRjb20uY29tPgo+IFJldmlld2VkLWJ5OiBB
bGV4ZXkgTWFraGFsb3YgIDxhbGV4ZXkubWFraGFsb3ZAYnJvYWRjb20uY29tPgoKUGxlYXNlIGRv
IG5vdCBhZGQgUkJzIGlmIHJldmlld3MgaGF2ZSBub3QgYmVlbiBkb25lIGluIHB1YmxpYy4KVGhv
c2UgZ2l2ZW4gb24gdGhlIGdydWItZGV2ZWwgY291bnRzIG9ubHkuCgo+IC0tLQo+ICBncnViLWNv
cmUvbGliL2VudmJsay5jIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyks
IDEgZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2VudmJsay5jIGIv
Z3J1Yi1jb3JlL2xpYi9lbnZibGsuYwo+IGluZGV4IDJlNGU3OGIxMy4uZjA4ZGFiYWFkIDEwMDY0
NAo+IC0tLSBhL2dydWItY29yZS9saWIvZW52YmxrLmMKPiArKysgYi9ncnViLWNvcmUvbGliL2Vu
dmJsay5jCj4gQEAgLTIzNSw3ICsyMzUsNyBAQCBncnViX2VudmJsa19pdGVyYXRlIChncnViX2Vu
dmJsa190IGVudmJsaywKPgo+ICAgIHdoaWxlIChwIDwgcGVuZCkKPiAgICAgIHsKPiAtICAgICAg
aWYgKCpwICE9ICcjJykKPiArICAgICAgaWYgKCpwICE9ICcjJyAmJiAqcCAhPSAnXG4nKQoKV2h5
IGRvIG5vdCBhZGQgJ1xyJyB0b28/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
