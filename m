Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E6B0AC25B75
	for <grub-devel@archiver.kernel.org>; Thu,  6 Jun 2024 15:23:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFEwm-00040p-RC; Thu, 06 Jun 2024 11:22:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sFEwl-00040Y-Ik
 for grub-devel@gnu.org; Thu, 06 Jun 2024 11:22:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sFEwj-0002X4-OH
 for grub-devel@gnu.org; Thu, 06 Jun 2024 11:22:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45876 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78670AbkFFPW2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Jun 2024 17:22:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Jun 2024 17:22:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Add Fedora-specific font paths
Message-ID: <20240606152226.4su76ewfvxxclu2i@tomti.i.net-space.pl>
References: <20240516190329.3479-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240516190329.3479-1-phcoder@gmail.com>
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

T24gVGh1LCBNYXkgMTYsIDIwMjQgYXQgMTA6MDM6MjlQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KPiAtLS0KPiAgY29uZmlndXJlLmFjIHwgNCArKy0tCj4gIDEgZmlsZSBjaGFu
Z2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvY29u
ZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCj4gaW5kZXggODRhMjAyYzZlLi5jNzZhMjlhZjQgMTAw
NjQ0Cj4gLS0tIGEvY29uZmlndXJlLmFjCj4gKysrIGIvY29uZmlndXJlLmFjCj4gQEAgLTE4NDcs
NyArMTg0Nyw3IEBAIGlmIHRlc3QgIngkd2l0aF9kZWphdnVmb250IiA9IHg7IHRoZW4KPiAgICAj
IHNlYXJjaCBpbiB3ZWxsLWtub3duIGRpcmVjdG9yaWVzCj4gICAgaWYgdGVzdCB4IiRzdGFyZmll
bGRfZXhjdXNlIiA9IHg7IHRoZW4KPiAgICAgICBmb3IgZXh0IGluIHBjZiBwY2YuZ3ogYmRmIGJk
Zi5neiB0dGYgdHRmLmd6OyBkbwo+IC0gICAgICAgZm9yIGRpciBpbiAuIC91c3Ivc3JjIC91c3Iv
c2hhcmUvZm9udHMvWDExL21pc2MgL3Vzci9zaGFyZS9mb250cy90cnVldHlwZS90dGYtZGVqYXZ1
IC91c3Ivc2hhcmUvZm9udHMvZGVqYXZ1IC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5cGUgL3Vzci9w
a2cvc2hhcmUvZm9udHMvWDExL1RURiAvdXNyL2xvY2FsL3NoYXJlL2ZvbnRzL2RlamF2dSAvdXNy
L1gxMVI2L2xpYi9YMTEvZm9udHMvVFRGOyBkbwo+ICsgICAgICAgZm9yIGRpciBpbiAuIC91c3Iv
c3JjIC91c3Ivc2hhcmUvZm9udHMvWDExL21pc2MgL3Vzci9zaGFyZS9mb250cy90cnVldHlwZS90
dGYtZGVqYXZ1IC91c3Ivc2hhcmUvZm9udHMvZGVqYXZ1IC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5
cGUgL3Vzci9wa2cvc2hhcmUvZm9udHMvWDExL1RURiAvdXNyL2xvY2FsL3NoYXJlL2ZvbnRzL2Rl
amF2dSAvdXNyL1gxMVI2L2xpYi9YMTEvZm9udHMvVFRGIC91c3Ivc2hhcmUvZm9udHMvZGVqYXZ1
LXNhbnMtZm9udHM7IGRvCj4gICAgICAgICAgICBpZiB0ZXN0IC1mICIkZGlyL0RlamFWdVNhbnMu
JGV4dCI7IHRoZW4KPiAgICAgICAgICAgICAgREpWVV9GT05UX1NPVVJDRT0iJGRpci9EZWphVnVT
YW5zLiRleHQiCj4gICAgICAgICAgICAgIGJyZWFrIDIKPiBAQCAtMTg3NSw3ICsxODc1LDcgQEAg
QUNfQVJHX1dJVEgoW3VuaWZvbnRdLAo+Cj4gIGlmIHRlc3QgIngkd2l0aF91bmlmb250IiA9IHg7
IHRoZW4KPiAgICAjIHNlYXJjaCBpbiB3ZWxsLWtub3duIGRpcmVjdG9yaWVzCj4gLSAgZm9yIGV4
dCBpbiBwY2YgcGNmLmd6IGJkZiBiZGYuZ3ogdHRmIHR0Zi5nejsgZG8KPiArICBmb3IgZXh0IGlu
IHBjZiBwY2YuZ3ogYmRmIGJkZi5neiB0dGYgdHRmLmd6IG90ZiBvdGYuZ3o7IGRvCgpJIGhhdmUg
anVzdCByZWFsaXplZCB0aGF0IHRoaXMgY2hhbmdlIHNob3VsZCBiZSBpbiBzZXBhcmF0ZSBwYXRj
aC4gQW5kCmV2ZW4gSSB0aGluayB0aGUgb3RmIGZvbnRzIHNob3VsZCBiZSBhZGRlZCBmb3IgRGVq
YVZ1IGZvbnRzIGFzIHdlbGwuClNvLCBJIGhhdmUgZHJvcHBlZCB0aGlzIGh1bmsuIFBsZWFzZSBy
ZXBvc3QgdGhpcyBwYXJ0IG9mIHRoZSBwYXRjaCB3aXRoCnByb3BlciBjb21taXQgbWVzc2FnZS4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
