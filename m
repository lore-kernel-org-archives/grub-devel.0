Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DAE69E81A3C
	for <grub-devel@archiver.kernel.org>; Mon, 16 Feb 2026 15:43:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vs0kW-0004Gl-Lo; Mon, 16 Feb 2026 10:43:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vs0kS-0004GJ-AD
 for grub-devel@gnu.org; Mon, 16 Feb 2026 10:42:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vs0kQ-0000Oy-PH
 for grub-devel@gnu.org; Mon, 16 Feb 2026 10:42:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35474 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2287418AbmBPPmw (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Feb 2026 16:42:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Feb 2026 16:42:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org, floppym@gentoo.org
Subject: Re: [PATCH v3 0/9] Improve ld.lld-21+ compatibility when building
 i386-pc target
Message-ID: <20260216154251.vo6bfme75tia5y7y@tomti.i.net-space.pl>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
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

T24gRnJpLCBGZWIgMTMsIDIwMjYgYXQgMDg6MDU6MDBQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IFN0YXJ0aW5nIHdpdGggbGQubGx2bS0yMSwgYW55IGF0dGVtcHQgY3JlYXRlIGEg
bm9uLXJlbG9jYXRhYmxlIGJpbmFyeSBhbmQgc2V0Cj4gb25lIG1vcmUgc2VjdG9uIGFkZHJlc3Nl
cyBiZWxvdyAweDQwMDAwMCByZXN1bHRzIGluIGEgbGlua2VyIGVycm9yLiBGdXJ0aGVybW9yZSwK
PiB0aGUgZGlmZmVyZW5jZXMgYmV0d2VlbiBsZC5iZmQgYW5kIGxkLmxsZCBtYWRlIGZpbmRpbmcg
YSBwcm9wZXIgc2V0IG9mCj4gY29tbWFuZC1saW5lIGZsYWdzIHRodCB3b3JrZWQgd2l0aCBib3Ro
IGxpbmtlcnMgYW5kIGJ5cGFzcyB0aGUgaW1hZ2UgYmFzZQo+IGFkZHJlc3MgcmVzdHJpY3Rpb24g
ZGlmZmljdWx0LiBUaGVyZWZvcmUsIHRoZSBhcHByb2FjaCBvZiB1c2luZyBhIGN1c3RvbSBsaW5r
ZXIKPiBzY3JpcHQgd2FzIGFkb3B0ZWQgdG8gc29sdmUgdGhlIGlzc3VlLgo+Cj4gVGhpcyBhcHBy
b2FjaCB3YXMgdGVzdGVkIHVzaW5nOgo+Cj4gLi4vY29uZmlndXJlIENDPWNsYW5nIENYWD1jbGFu
ZysrIExERkxBR1M9Ii1mdXNlLWxkPWxsZCIgVEFSR0VUX0xERkxBR1M9Ii1mdXNlLWxkPWxsZCIg
LS13aXRoLXBsYXRmb3JtPXBjCj4gLi4vY29uZmlndXJlIENDPWNsYW5nIENYWD1jbGFuZysrIC0t
d2l0aC1wbGF0Zm9ybT1wYyAoYm90aCB3aXRoIGxkLmxsZCBhcyB0aGUgZGVmYXVsdCBhbmQgbGQu
YmZkIGFzIHRoZSBkZWZhdWx0KQo+IC4uL2NvbmZpZ3VyZSBDQz1nY2MgQ1hYPWcrKyAtLXdpdGgt
cGxhdGZvcm09cGMKPgo+IGFuZCBhIFZNIHdhcyB1c2VkIGZvciB0ZXN0aW5nLiBUbyBidWlsZCB0
aGUgZGlzayBpbWFnZXMgdGhlIFZNIHdhcyBib290ZWQgd2l0aCwKPiB0aGUgZm9sbG93aW5nIHNj
cmlwdHMgd2VyZSB1c2VkOgoKWy4uLl0KCj4gSW4gYWxsIGNhc2VzLCB0aGUgVk0gc3VjY2Vzc2Z1
bGx5IGJvb3RlZCB0byB0aGUgc3RhbmRhcmQgR1JVQiBwcm9tcHQuCj4KPiBOaWNob2xhcyBWaW5z
b24gKDkpOgo+ICAgaTM4Ni9wYy9pbnQuaDogY29uZGl0aW9uYWxseSBhcHBseSByZWdwYXJtIGF0
dHIuCj4gICBncnViLWNvcmU6IFVwZGF0ZSBrZXJuZWwgaW1hZ2UgZ2VuZXJhdGlvbgo+ICAgaTM4
Ni1jeWd3aW4taW1nLWxkLnNjIC0+IGkzODYtY3lnd2luLWltZy5sZHMKPiAgIFJldmVydCAiY29u
ZmlndXJlOiBQcmludCBhIG1vcmUgaGVscGZ1bCBlcnJvciBpZiBhdXRvY29uZi1hcmNoaXZlIGlz
Cj4gICAgIG5vdCBpbnN0YWxsZWQiCj4gICBSZXZlcnQgImNvbmZpZ3VyZTogQ2hlY2sgbGlua2Vy
IGZvciAtLWltYWdlLWJhc2Ugc3VwcG9ydCIKPiAgIFJldmVydCAiSU5TVEFMTDogQWRkIG5vdGUg
dGhhdCB0aGUgR05VIEF1dG9jb25mIEFyY2hpdmUgbWF5IGJlIG5lZWRlZCIKPiAgIGNvbmZpZ3Vy
ZTogZHJvcCAtVHRleHQgY2hlY2tzIGZvciBpMzg2LXBjCj4gICBjb25maWd1cmUuYWM6IEFkZCAt
LWltYWdlLWJhc2UgY2hlY2sgZm9yIG5vbi1pMzg2Cj4gICBjb25mL2kzODYtY3lnd2luLWltZy5s
ZHM6IFVwZGF0ZSB0byB1c2UgX2dydWJfdGV4dF9iYXNlIHN5bWJvbAoKU3RpbGwgV2luZG93cyBi
dWlsZHMgYXJlIGJyb2tlbi4uLiA6LSgKCiAgLi9jb25maWd1cmUgLS1idWlsZD14ODZfNjQtbGlu
dXgtZ251IC0taG9zdD14ODZfNjQtdzY0LW1pbmd3MzIgLS10YXJnZXQ9eDg2XzY0LXc2NC1taW5n
dzMyIC0td2l0aC1wbGF0Zm9ybT1lZmkgLS1lbmFibGUtc3RhY2stcHJvdGVjdG9yCiAgWy4uLl0K
ICBjaGVja2luZyB3aGV0aGVyIHg4Nl82NC13NjQtbWluZ3czMi1vYmpjb3B5IHdvcmtzIGZvciBh
YnNvbHV0ZSBhZGRyZXNzZXMuLi4gY29uZmlndXJlOiBlcnJvcjogeDg2XzY0LXc2NC1taW5ndzMy
LWdjYyBjYW5ub3QgbGluayBhdCBhZGRyZXNzIDB4MjAwMAoKVGhlIElOU1RBTEwgZmlsZSBsaXN0
cyBjb21waWxlcnMgcGFja2FnZXMgd2hpY2ggYXJlIG5lZWRlZCB0byBidWlsZCBHUlVCCmZvciBh
bGwgYXJjaGl0ZWN0dXJlcyBhbmQgcGxhdGZvcm1zLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
