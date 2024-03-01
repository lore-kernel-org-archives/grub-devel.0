Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 78787C5478C
	for <grub-devel@archiver.kernel.org>; Fri,  1 Mar 2024 14:51:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rg4Dk-0005Uf-Vy; Fri, 01 Mar 2024 09:50:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rg4Df-0005MQ-7Q
 for grub-devel@gnu.org; Fri, 01 Mar 2024 09:50:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rg4Dd-0002nY-Ik
 for grub-devel@gnu.org; Fri, 01 Mar 2024 09:50:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50918 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998705AbkCAOue (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 1 Mar 2024 15:50:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 1 Mar 2024 15:50:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gao Xiang <hsiangkao@linux.alibaba.com>
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>, development@efficientek.com,
 grub-devel@gnu.org
Subject: Re: [PATCH v4 rebased 1/2] fs/erofs: Add support for EROFS
Message-ID: <20240301145033.j6xfgrxshg2e3dxy@tomti.i.net-space.pl>
References: <20240219062238.285667-1-zhaoyifan@sjtu.edu.cn>
 <20240229175954.2nj2u2uer3d6mz4m@tomti.i.net-space.pl>
 <617ec0b1-74b2-4b57-8757-c4a0ae1ae8c0@linux.alibaba.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <617ec0b1-74b2-4b57-8757-c4a0ae1ae8c0@linux.alibaba.com>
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

T24gRnJpLCBNYXIgMDEsIDIwMjQgYXQgMTA6MDg6MzNBTSArMDgwMCwgR2FvIFhpYW5nIHdyb3Rl
Ogo+IEhpIERhbmllbCwKPgo+IE9uIDIwMjQvMy8xIDAxOjU5LCBEYW5pZWwgS2lwZXIgd3JvdGU6
Cj4gPiBPbiBNb24sIEZlYiAxOSwgMjAyNCBhdCAwMjoyMjoyM1BNICswODAwLCBZaWZhbiBaaGFv
IHdyb3RlOgo+ID4gPiBFUk9GUyBbMV0gaXMgYSBsaWdodHdlaWdodCByZWFkLW9ubHkgZmlsZXN5
c3RlbSBkZXNpZ25lZCBmb3IgcGVyZm9ybWFuY2UKPiA+ID4gd2hpY2ggaGFzIGFscmVhZHkgYmVl
biBzaGlwcGVkIGluIG1vc3QgTGludXggZGlzdHJpYnV0aW9ucyBhcyB3ZWxsIGFzIHdpZGVseQo+
ID4gPiB1c2VkIGluIHNldmVyYWwgc2NlbmFyaW9zLCBzdWNoIGFzIEFuZHJvaWQgc3lzdGVtIHBh
cnRpdGlvbnMsIGNvbnRhaW5lcgo+ID4gPiBpbWFnZXMsIGFuZCByb290ZnMgZm9yIGVtYmVkZGVk
IGRldmljZXMuCj4gPiA+Cj4gPiA+IFRoaXMgcGF0Y2ggYnJpbmdzIEVST0ZTIHVuY29tcHJlc3Nl
ZCBzdXBwb3J0LiBOb3csIGl0J3MgcG9zc2libGUgdG8gYm9vdAo+ID4gPiBkaXJlY3RseSB0aHJv
dWdoIEdSVUIgd2l0aCBhbiBFUk9GUyByb290ZnMuCj4gPiA+Cj4gPiA+IEVST0ZTIGNvbXByZXNz
ZWQgZmlsZXMgd2lsbCBiZSBzdXBwb3J0ZWQgbGF0ZXIgc2luY2UgaXQgaGFzIG1vcmUgd29yayB0
bwo+ID4gPiBwb2xpc2guCj4gPiA+Cj4gPiA+IFsxXSBodHRwczovL2Vyb2ZzLmRvY3Mua2VybmVs
Lm9yZwo+ID4gPgo+ID4gPiBSZXZpZXdlZC1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50
QGVmZmljaWVudGVrLmNvbT4KPiA+ID4gUmV2aWV3ZWQtYnk6IEdhbyBYaWFuZyA8aHNpYW5na2Fv
QGxpbnV4LmFsaWJhYmEuY29tPgo+ID4gRGlkIHRoZXkgcmV2aWV3IHRoZSBwYXRjaCBzZXQgaGVy
ZT8gSWYgbm8gdGhlc2UgbGluZXMgc2hvdWxkIGJlIGRyb3BwZWQuCj4gPiBJZiB5ZXMgdGhleSBz
aG91bGQgZ28gYmVoaW5kIFNpZ25lZC1vZmYtYnkgYmVsb3cuLi4KPgo+IFRoYW5rcyBmb3IgdGhl
IHJlcGx5IQo+Cj4gQXMgZm9yIEdsZW5uJ3MgcmV2aWV3LCBzZWU6Cj4gaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvZ3J1Yi1kZXZlbC8yMDIzMDcyMDEyMTk1MC4zZDMwMzlkNEBjcmFzcy1IUC1aQm9v
ay0xNS1HMi8KPgo+IEFzIGZvciBteSBvd24gcmV2aWV3LCBzZWUgdGhlIGxhc3QgcGFydCBvZjoK
PiBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsLzAzMDE4ODMzLTU0MjAtNzIwZS1l
ZTUxLWQ2OGM1ZGMxMTZlNEBsaW51eC5hbGliYWJhLmNvbS8KClRoYW5rcyBmb3IgY2xhcmlmaWNh
dGlvbi4KCj4gSSdtIG5vdCBzdXJlIGlmIHRoZXkgYXJlIG91dGRhdGVkLCBidXQgR2xlbm4gaXMg
YWxzbyBpbiB0aGUgbG9vcCwgc28KPiBmZWVsIGZyZWUgdG8gcmVwbHkgaWYgdGhlcmUgYXJlIHNv
bWUgb2JqZWN0aW9uIGhlcmUuCgpEdWUgdG8gc2lnbmlmaWNhbnQgbnVtYmVyIG9mIGNoYW5nZXMg
d2hpY2ggaGF2ZSB0byBiZSBhcHBsaWVkIGFmdGVyCnJldmlldyBib3RoIFJCcyBoYXZlIHRvIGJl
IGRyb3BwZWQuCgo+IEZvciBUaGUgcmVtYWluaW5nIHBhcnQsIGxldCdzIHdhaXQgWWlmYW4gdG8g
YWRkcmVzcy4KCk9LLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
