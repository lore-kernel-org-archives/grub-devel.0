Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 186ACCCFA0D
	for <grub-devel@archiver.kernel.org>; Wed,  5 Nov 2025 19:01:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGil6-0000pj-5v; Wed, 05 Nov 2025 14:01:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGiky-0000jo-5h
 for grub-devel@gnu.org; Wed, 05 Nov 2025 14:01:23 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGikv-00089q-Ng
 for grub-devel@gnu.org; Wed, 05 Nov 2025 14:01:19 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39626 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2280186AblKETBM (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Nov 2025 20:01:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Nov 2025 20:01:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Lars Wendler <polynomial-c@gmx.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] configure.ac: avoid bashisms
Message-ID: <20251105190111.tdygro2re5omyllr@tomti.i.net-space.pl>
References: <yvcber47feftacagpslbbfrs3wf53wvalwlyynpjsqjolbajg7@qkqzxkqxz4gt>
 <20251030063159.11177-1-polynomial-c@gmx.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251030063159.11177-1-polynomial-c@gmx.de>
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

T24gVGh1LCBPY3QgMzAsIDIwMjUgYXQgMDc6MzE6NTlBTSArMDEwMCwgTGFycyBXZW5kbGVyIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IG9yIGVsc2UgY29uZmlndXJlIGNoZWNrIGRvZXNuJ3Qgc3Vj
Y2VlZCB3aXRoIG5vbi1iYXNoIHNoZWxsIChlLmcuIGRhc2gpOgo+Cj4gICBjaGVja2luZyB3aGV0
aGVyIHRvIGVuYWJsZSBBTUQ2NCBhcygxKSBmZWF0dXJlIGRldGVjdGlvbi4uLiAvdmFyL3RtcC9w
b3J0YWdlL3N5cy1ib290L2dydWItMi4xNF9yYzEvd29yay9ncnViLTIuMTR+cmMxL2NvbmZpZ3Vy
ZTogMzkxNzY6IHRlc3Q6IHh4ODZfNjQ6IHVuZXhwZWN0ZWQgb3BlcmF0b3IKPiAgIG5vCj4KPiBh
bmQgbGF0ZXIgYnVpbGQgZmFpbHMgd2l0aAo+Cj4gICAvdmFyL3RtcC9wb3J0YWdlL3N5cy1ib290
L2dydWItMi4xNF9yYzEvd29yay9ncnViLTIuMTR+cmMxL2dydWItY29yZS9saWIvbGliZ2NyeXB0
LWdydWIvc3JjL2h3Zi14ODYuYzogSW4gZnVuY3Rpb24g4oCYZGV0ZWN0X3g4Nl9nbnVj4oCZOgo+
ICAgL3Zhci90bXAvcG9ydGFnZS9zeXMtYm9vdC9ncnViLTIuMTRfcmMxL3dvcmsvZ3J1Yi0yLjE0
fnJjMS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYy9od2YteDg2LmM6MjUyOjE3OiBl
cnJvcjog4oCYSFdGX0lOVEVMX0NQVeKAmSB1bmRlY2xhcmVkIChmaXJzdCB1c2UgaW4gdGhpcyBm
dW5jdGlvbikKPiAgICAgMjUyIHwgICAgICAgcmVzdWx0IHw9IEhXRl9JTlRFTF9DUFU7Cj4gICAg
ICAgICB8ICAgICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+Cj4KPiBhbmQgb3RoZXIgY29ycmVz
cG9uZGluZyBIV0ZfSU5URUxfKiBkZWZpbml0aW9ucyBiZWNhdXNlIEhBVkVfQ1BVX0FSQ0hfWDg2
IHdhcwo+IGVycm9uZW91c2x5IG5vdCBkZWZpbmVkIGJ5IGNvbmZpZ3VyZSBzY3JpcHQuCj4KPiBT
aWduZWQtb2ZmLWJ5OiBMYXJzIFdlbmRsZXIgPHBvbHlub21pYWwtY0BnbXguZGU+CgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
