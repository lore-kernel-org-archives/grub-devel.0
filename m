Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A558CC3064E
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 15:24:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWeql-0001Hz-Cv; Thu, 17 Aug 2023 11:23:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qWeqk-0001Hr-5V
 for grub-devel@gnu.org; Thu, 17 Aug 2023 11:23:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qWeqi-0005sG-01
 for grub-devel@gnu.org; Thu, 17 Aug 2023 11:23:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34820 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198546AbjHQPMp (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Aug 2023 17:12:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Aug 2023 17:12:44 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: grub-devel@gnu.org, development@efficientek.com, ps@pks.im
Subject: Re: regression in cryptomount -u
Message-ID: <20230817151244.xcky7wowmdwq2364@tomti.i.net-space.pl>
References: <20230817105037.13760a4a.olaf@aepfle.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230817105037.13760a4a.olaf@aepfle.de>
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

QWRkaW5nIEdsZW5uIGFuZCBQYXRyaWNrLi4uCgpPbGFmLCBwbGVhc2UgYWx3YXlzIENDIGF0IGxl
YXN0IG9yaWdpbmFsIGF1dGhvciBvZiB0aGUgcGF0Y2guLi4KClRoYW5rcyBmb3IgdGhlIHJlcG9y
dCEKCk9uIFRodSwgQXVnIDE3LCAyMDIzIGF0IDEwOjUyOjU4QU0gKzAyMDAsIE9sYWYgSGVyaW5n
IHdyb3RlOgo+IFByaW9yIGNvbW1pdCAzY2YyZTg0OGJjMDMgKCJkaXNrL2NyeXB0b2Rpc2s6IEFs
bG93cyBVVUlEcyB0byBiZSBjb21wYXJlZAo+IGluIGEgZGFzaC1pbnNlbnNpdGl2ZSBtYW5uZXIi
KSB0aGUgZ3J1Yi5jZmcgYmVsb3cgd29ya2VkIGFzIGV4cGVjdGVkOgo+IGNyZWF0ZSBhIG1lbnUs
IHdoaWNoIGlmIHNlbGVjdGVkIHRyaWVzIHRvIG9wZW4gdGhlIHNwZWNpZmllZCBwYXJ0aXRpb24K
PiBhbmQgZG9lcyBmdXJ0aGVyIHByb2Nlc3NpbmcuIEluIGNhc2UgdGhlIHBhc3NwaHJhc2Ugd2Fz
IHdyb25nLCBpdCB3b3VsZAo+IGp1c3QgcmV0dXJuIGFuZCBvZmZlciB0aGUgbWVudSBhZ2Fpbi4K
Pgo+IFdpdGggdGhlIGNvbW1pdCBhYm92ZSwgdGhlIHNwZWNpZmllZCBwYXJ0aXRpb24gaXMgb3Bl
bmVkLCBidXQgY3J5cHRvbW91bnQKPiByZXR1cm5zIGFuIGVycm9yLiBBcyBhIHJlc3VsdCBubyBm
dXJ0aGVyIHByb2Nlc3NpbmcgaXMgZG9uZSwgdGhlIG1lbnUgaXMKPiBzaG93biBhZ2Fpbi4gSXQg
bmVlZHMgdG8gYmUgc2VsZWN0ZWQgb25jZSBtb3JlIHRvIGRvIHRoZSBhY3R1YWwgcHJvY2Vzc2lu
Zy4KPgo+IFRoaXMgY2hhbmdlIHdvcmtzIGZvciBtZToKPgo+IC0tLSBhL2dydWItY29yZS9kaXNr
L2NyeXB0b2Rpc2suYwo+ICsrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwo+IEBAIC0x
MjM2LDcgKzEyMzYsNyBAQCBncnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2UgKGNvbnN0IGNoYXIg
Km5hbWUsCj4gICAgZGV2ID0gZ3J1Yl9jcnlwdG9kaXNrX3NjYW5fZGV2aWNlX3JlYWwgKG5hbWUs
IHNvdXJjZSwgY2FyZ3MpOwo+ICAgIGlmIChkZXYpCj4gICAgICB7Cj4gLSAgICAgIHJldCA9IChj
YXJncy0+c2VhcmNoX3V1aWQgIT0gTlVMTCAmJiBncnViX3N0cmNhc2VjbXAgKGNhcmdzLT5zZWFy
Y2hfdXVpZCwgZGV2LT51dWlkKSA9PSAwKTsKPiArICAgICAgcmV0ID0gY2FyZ3MtPnNlYXJjaF91
dWlkICYmICFncnViX3V1aWRjYXNlY21wKGNhcmdzLT5zZWFyY2hfdXVpZCwgZGV2LT51dWlkLCBz
aXplb2YoZGV2LT51dWlkKSk7Cj4gICAgICAgIGdvdG8gY2xlYW51cDsKPiAgICAgIH0KPgo+Cj4K
PiBzdWJtZW51IHggewo+ICAgaW5zbW9kIGx1a3MKPiAgIGlmIGNyeXB0b21vdW50IC11ICR7dXVp
ZF93aXRob3V0X2Rhc2hlc30gOyB0aGVuCj4gICAgIGRvX3dvcmsKPiAgIGZpCj4gfQoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
