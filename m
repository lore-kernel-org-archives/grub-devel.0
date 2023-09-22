Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 64799E6FE22
	for <grub-devel@archiver.kernel.org>; Fri, 22 Sep 2023 12:58:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qjfjX-0002Nw-Ik; Fri, 22 Sep 2023 08:58:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qjfjU-0002Lp-HR
 for grub-devel@gnu.org; Fri, 22 Sep 2023 08:58:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qjfjR-00009V-0f
 for grub-devel@gnu.org; Fri, 22 Sep 2023 08:58:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56092 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2201578AbjIVM56 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 22 Sep 2023 14:57:58 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 22 Sep 2023 14:57:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] LoongArch: Eliminate cmodel compilation warnings
Message-ID: <20230922125749.kxl4fv2gq3ndhekq@tomti.i.net-space.pl>
References: <20230824130400.5851-1-wuxiaotian@loongson.cn>
 <20230829143909.6jafq6czvy572ajc@tomti.i.net-space.pl>
 <20230914142636.wt3efxoco2i43mxv@tomti.i.net-space.pl>
 <7876f4f311725791b1f9b0d163440dba52097f98.camel@loongson.cn>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7876f4f311725791b1f9b0d163440dba52097f98.camel@loongson.cn>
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

T24gTW9uLCBTZXAgMTgsIDIwMjMgYXQgMDI6NDI6NDJQTSArMDgwMCwgWGlhb3RpYW4gV3Ugd3Jv
dGU6Cj4g5ZyoIDIwMjMtMDktMTTmmJ/mnJ/lm5vnmoQgMTY6MjYgKzAyMDDvvIxEYW5pZWwgS2lw
ZXLlhpnpgZPvvJoKPiA+IE9uIFR1ZSwgQXVnIDI5LCAyMDIzIGF0IDA0OjM5OjA5UE0gKzAyMDAs
IERhbmllbCBLaXBlciB3cm90ZToKPiA+ID4gT24gVGh1LCBBdWcgMjQsIDIwMjMgYXQgMDk6MDQ6
MDFQTSArMDgwMCwgWGlhb3RpYW4gV3Ugd3JvdGU6Cj4gPiA+ID4gSW4gdGhlIGNvbmZpZ3VyZSBw
aGFzZSwgdGhlICItbWNtb2RlbD1sYXJnZSIgQ0ZMQUdTIHBhc3NlZCB0aGUKPiA+ID4gPiB0ZXN0
LCBidXQKPiA+ID4gPiBiZWNhdXNlIGl0IGhhcyBub3QgYmVlbiBpbXBsZW1lbnRlZCBpbiBnY2Ms
IHRoZSBmb2xsb3dpbmcgd2FybmluZwo+ID4gPiA+IHdpbGwgYXBwZWFyCj4gPiA+ID4gd2hlbiBj
b21waWxpbmc6Cj4gPiA+ID4KPiA+ID4gPiDCoMKgwqAgZ2NjOiB3YXJuaW5nOiAnbGFyZ2UnIGlz
IG5vdCBzdXBwb3J0ZWQsIG5vdyBjbW9kZWwgaXMgc2V0IHRvCj4gPiA+ID4gJ25vcm1hbCcKPiA+
ID4KPiA+ID4gTWlzc2luZyBTaWduZWQtb2ZmLWJ5LiBJIGNhbiBhZGQgaXQgb24geW91ciBiZWhh
bGYgaWYgeW91IGFyZSBPSwo+ID4gPiB3aXRoIGl0Lgo+ID4KPiA+IFBpbmc/Cj4KPiBQbGVhc2Ug
aGVscCBtZSB0byBhZGQgdGhlIFNpZ25lZC1vZmYtYnkgaW5mb3JtYXRpb24sIHRoYW5rIHlvdS4K
Pgo+IFNpZ25lZC1vZmYtYnk6IFhpYW90aWFuIFd1IDx3dXhpYW90aWFuQGxvb25nc29uLmNuPgoK
SSB3aWxsIGRvIGl0IGZvciB5b3UuCgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KClRoYW5rcywKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
