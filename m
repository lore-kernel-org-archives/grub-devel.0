Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5BB35C4167B
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 13:58:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxpG1-00059U-R3; Tue, 31 Oct 2023 09:58:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxpFv-0004vO-7u
 for grub-devel@gnu.org; Tue, 31 Oct 2023 09:58:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxpFs-0001Bv-Mr
 for grub-devel@gnu.org; Tue, 31 Oct 2023 09:58:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50248 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195207AbjJaN6A (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 31 Oct 2023 14:58:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 31 Oct 2023 14:57:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leah Rowe <leah@libreboot.org>
Cc: grub-devel@gnu.org, Glenn Washburn <development@efficientek.com>,
 main@axelen.xyz, Nicholas Johnson <nick@nicholasjohnson.ch>,
 phcoder@gmail.com, Patrick Steinhardt <ps@pks.im>
Subject: Re: PATCHES: argon2 key derivation for luks2
Message-ID: <20231031135758.3grgqch3cspv26nf@tomti.i.net-space.pl>
References: <20231031113936.02da6802663e1bffa0c76888@libreboot.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231031113936.02da6802663e1bffa0c76888@libreboot.org>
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

QWRkaW5nIGEgZmV3IGZvbGtzIHdobyB3ZXJlIHdvcmtpbmcgb24gdGhpcy4uLgoKT24gVHVlLCBP
Y3QgMzEsIDIwMjMgYXQgMTE6Mzk6MzZBTSArMDAwMCwgTGVhaCBSb3dlIHZpYSBHcnViLWRldmVs
IHdyb3RlOgo+IGknbSBub3Qgc3VyZSBpZiB0aGUgZ3J1YiBkZXZzIGhhdmUgc2VlbiB0aGlzIG9y
IG5vdC4gYW55d2F5LCBzZWUKPiBhdHRhY2hlZCBwYXRjaGVzLiBpIGRpZG4ndCBtYWtlIHRoZXNl
IG15c2VsZiBidXQgaSdtIHNlbmRpbmcgdGhlbSBoZXJlLgo+IGl0J3MgdGhlIFBIQyAocGFzc3dv
cmQgaGFzaCBjb21wZXRpdGlvbikgaW1wbGVtZW50YXRpb24gb2YgYXJnb24yLAo+IGFkYXB0ZWQg
Zm9yIHRoZSBncnViIHNvdXJjZSBjb2RlLiBpJ3ZlIGJlZW4gdXNpbmcgdGhpcyBpbiBsaWJyZWJv
b3QgYW5kCj4gaXQgd29ya3MgdmVyeSB3ZWxsLCBhbGxvd3MgdXNlIG9mIGNyeXB0b21vdW50IG9u
IG1vZGVybiBMVUtTMiB3aXRoCj4gYXJnb24yIGtleSBkZXJpdiwgc28geW91IGRvbid0IG5lZWQg
dG8gZG93bmdyYWRlIHRvIGx1a3MxIG9yIHBia2RmMgo+IGFueW1vcmUuIGkgd3JvdGUgYWJvdXQg
aXQgaGVyZTogaHR0cHM6Ly9saWJyZWJvb3Qub3JnL25ld3MvYXJnb24yLmh0bWwKPgo+IG9uZSB0
aGluZyB0byBub3RlIGlzIHRoYXQgdGhvdWdoIHRoZSBjb2RlIGlzIGZyZWUgc29mdHdhcmUsIGl0
J3MgYQo+IHBlcm1pc3NpdmUgbm9uLWNvcHlsZWZ0IGxpY2Vuc2U7IGkgc3RpbGwgdGhpbmsgZ3J1
YiBzaG91bGQgbWFrZSB1c2Ugb2YKPiBpdCwgcmVnYXJkbGVzcy4gZ3J1YiBoYXMgbGFja2VkIGFy
Z29uMiBmb3IgeWVhcnMgbm93LCBhbmQgcmUtd3JpdGluZyBpdAo+IHdpbGwgcHJvYmFibHkgYmUg
YSBsb3Qgb2Ygd2FzdGVkIGVmZm9ydCBpZiB0aGUgcGhjIG9uZSB3b3Jrcy4KPgo+IHRoZSBwaGMg
aW1wbGVtZW50YXRpb24gd2FzIG9yaWdpbmFsbHkgYWRhcHRlZCBieSBzb21lb25lIG5hbWVkIEF4
ZWwsIHRvCj4gdGhlIGFyY2hsaW51eCBhdXIgZm9yIGdydWIgMi4wNjoKPiBodHRwczovL2F1ci5h
cmNobGludXgub3JnL2NnaXQvYXVyLmdpdC90cmVlLz9oPWdydWItaW1wcm92ZWQtbHVrczItZ2l0
JmlkPTFjNzkzMmQ5MGYxZjYyZDBmZDU0ODVjNWViOGFkNzlmYTRjMmY1MGQKPgo+IG5pY2hvbGFz
IGpvaG5zb24gKGh0dHBzOi8vbmljaG9sYXNqb2huc29uLmNoLykgY29udGFjdGVkIG1lIHRlbGxp
bmcgbWUKPiBoZSdkIHJlLWFkYXB0ZWQgdGhlIGNvZGUgZm9yIGdydWIgMi4xMiwgb24gdG9wIG9m
IHRoZSByYzEgdGFnLiBpIHRoZW4KPiBzdGFydGVkIHVzaW5nIGl0IGluIGxpYnJlYm9vdCdzIGdy
dWIuCj4KPiBpdCB3b3VsZCBiZSBuaWNlIGlmIHRoaXMgY291bGQgbWFrZSBpdCBpbnRvIHRoZSBn
cnViIDIuMTIgcmVsZWFzZSEgdGhlCj4gcGF0Y2hlcyBhcmUgYXR0YWNoZWQuCj4KPiBQUzogdGhl
IG9yaWdpbmFsIFBIQyBjb2RlIGlzIGhlcmU6Cj4gaHR0cHM6Ly9naXRodWIuY29tL1AtSC1DL3Bo
Yy13aW5uZXItYXJnb24yCgpJdCBzZWVtcyB0byBtZSB0aGlzIGlzIGJhc2VkIG9uIFBhdHJpY2sg
U3RlaW5oYXJkdCB3b3JrLiBBRkFJQ1QgUGF0cmljawppcyBnb2luZyB0byByZXBvc3QgbmV3IHZl
cnNpb24gb2YgdGhlIHBhdGNoIHNldCBhZnRlciB0aGUgcmVsZWFzZS4gU28sCkkgaG9wZSBpdCB3
aWxsIGJlIGluY2x1ZGVkIGluIHRoZSBHUlVCIDIuMTQuIFdlIGFyZSBub3QgYWJsZSB0byB0YWtl
IHRoaXMKcGF0Y2ggc2V0IGludG8gdXBjb21pbmcgcmVsZWFzZSBpbiB0aGlzIHN0YWdlIG9mIGRl
dmVsb3BtZW50LiBTb3JyeQphYm91dCB0aGF0Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
