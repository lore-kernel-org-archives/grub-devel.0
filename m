Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2506AC5478C
	for <grub-devel@archiver.kernel.org>; Fri,  1 Mar 2024 14:40:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rg42g-0007r1-SN; Fri, 01 Mar 2024 09:39:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rg42e-0007qR-DK
 for grub-devel@gnu.org; Fri, 01 Mar 2024 09:39:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rg42c-0000iY-Ti
 for grub-devel@gnu.org; Fri, 01 Mar 2024 09:39:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50896 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1804853AbkCAOjM (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 1 Mar 2024 15:39:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 1 Mar 2024 15:39:10 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] More ls improvements
Message-ID: <20240301143910.juuqzbjadmturgpo@tomti.i.net-space.pl>
References: <cover.1692039025.git.development@efficientek.com>
 <20230914144446.zjmblloaxb6qpedo@tomti.i.net-space.pl>
 <20240229145734.1dbe5cb9@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240229145734.1dbe5cb9@crass-HP-ZBook-15-G2>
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

T24gVGh1LCBGZWIgMjksIDIwMjQgYXQgMDI6NTc6MzRQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gSGkgRGFuaWVsLAo+Cj4gT24gVGh1LCAxNCBTZXAgMjAyMyAxNjo0NDo0NiArMDIw
MAo+IERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiA+IE9uIE1v
biwgQXVnIDE0LCAyMDIzIGF0IDAxOjU3OjA2UE0gLTA1MDAsIEdsZW5uIFdhc2hidXJuIHdyb3Rl
Ogo+ID4gPiBDdXJyZW50bHkgd2hlbiBnaXZlbiBhIHBhdGggdG8gYSBmaWxlLCBscyB3aWxsIG9w
ZW4gdGhlIGZpbGUgdG8gZGV0ZXJtaW5lCj4gPiA+IGlmIGl0cyBpcyB2YWxpZCBhbmQgdGhlbiBy
dW4gdGhlIGFwcHJvcHJpYXRlIHByaW50IGZ1bmN0aW9uLCBpbiBjb250cmFzdCB0bwo+ID4gPiBk
aXJlY3RvcnkgYXJndW1lbnRzIHRoYXQgdXNlIHRoZSBkaXJlY3RvcnkgaXRlcmF0b3IgYW5kIGNh
bGxiYWNrIG9uIGVhY2gKPiA+ID4gZmlsZS4gT25lIGlzc3VlIHdpdGggdGhpcyBpcyB0aGF0IG9w
ZW5pbmcgYSBmaWxlIGRvZXMgbm90IGFsbG93IGFjY2VzcyB0bwo+ID4gPiBpdHMgbW9kaWZpY2F0
aW9uIHRpbWUgaW5mb3JtYXRpb24sIHdoZXJlYXMgdGhlIGluZm8gb2JqZWN0IGZyb20gdGhlIGNh
bGxiYWNrCj4gPiA+IGNhbGxlZCBieSB0aGUgZGlyZWN0b3J5IGl0ZXJhdG9yIGRvZXMgYW5kIHRo
ZSBsb25nbGlzdCBwcmludCBmdW5jdGlvbiB3aWxsCj4gPiA+IHByaW50IHRoZSBtb2RpZmljYXRp
b24gdGltZSBpZiBwcmVzZW50LiBUaGUgcmVzdWx0IGlzIHRoYXQgd2hlbiBsb25nbGlzdGluZwo+
ID4gPiBscyBhcmd1bWVudHMsIGRpcmVjdG9yeSBhcmd1bWVudHMgc2hvdyBtb2RpdGljYXRpb24g
dGltZXMgYnV0IGZpbGUgYXJndW1lbnRzCj4gPiA+IGRvIG5vdC4gUGF0Y2ggMiByZWN0aWZpZXMg
dGhpcyBhbiBpbiB0aGUgcHJvY2VzcyBzaW1wbGlmaWVzIHRoZSBjb2RlIHBhdGgKPiA+ID4gYnkg
dXNpbmcgdGhlIGRpcmVjdG9yeSBpdGVyYXRvciBmb3IgZmlsZSBhcmd1bWVudHMgYXMgd2VsbC4K
PiA+ID4KPiA+ID4gVGhlIGltcGxlbWVudGF0aW9uIG9mIHBhdGNoIDIgZXhwb3NlZCBhIGJ1ZyBp
biBncnViX2Rpc2tfcmVhZCgpIHdoaWNoIGlzCj4gPiA+IGZpeGVkIGluIHBhdGNoIDEuCj4gPiA+
Cj4gPiA+IFBhdGNoZXMgMyBhbmQgNCBhaW0gdG8gbWFrZSB0aGUgb3V0cHV0IG9mIEdSVUIncyBs
cyBsb29rIG1vcmUgbGlrZSBHTlUncwo+ID4gPiBscyBvdXRwdXQuIEFuZCBwYXRjaCA0IGFsc28g
Zml4ZXMgYW4gaXNzdWUgd2hlcmUgdGhlcmUgYXJlIGJsYW5rIGxpbmVzCj4gPiA+IGJldHdlZW4g
Y29uc2VjdXRpdmUgZmlsZSBhcmd1bWVudHMuCj4gPgo+ID4gVGhpcyBzZXJpZXMgaXMgbmljZSBp
bXByb3ZlbWVudCBhbmQgZG9lcyBub3QgcG9zZSBzaWduaWZpY2FudCByZWdyZXNzaW9uCj4gPiBy
aXNrIGZvciB0aGUgcmVsZWFzZS4gQXQgbGVhc3QgSSBjYW5ub3Qgc2VlIGl0Li4uIDotKQo+ID4K
PiA+IFNvLCBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4uLi4KPgo+IE5vdyB0aGF0IHRoZSByZWxlYXNlIGlzIG91dCwgd2hlcmUgYXJlIHdlIHdpdGgg
dGhpcz8KCkkgaGF2ZSB0byBjaGVjayB3aXRoIFZsYWRpbWlyIGhlIGlzIE9LIHdpdGggeW91ciBj
b21tZW50cy4gU29ycnkgZm9yIGRlbGF5cy4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
