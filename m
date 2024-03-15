Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D84CC54E58
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 15:09:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rl9Ba-0002mX-Kz; Fri, 15 Mar 2024 11:09:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rl9BU-0002j0-Sq
 for grub-devel@gnu.org; Fri, 15 Mar 2024 11:09:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rl9BS-0007bV-Tv
 for grub-devel@gnu.org; Fri, 15 Mar 2024 11:09:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39362 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2086178AbkCOPJD (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 15 Mar 2024 16:09:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 15 Mar 2024 16:09:02 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] disk: Prioritize OS disk devices over memdisk and procfs
Message-ID: <20240315150902.4i3oo5mlumzjmwse@tomti.i.net-space.pl>
References: <20240315090028.32516-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240315090028.32516-1-mchang@suse.com>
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

T24gRnJpLCBNYXIgMTUsIDIwMjQgYXQgMDU6MDA6MjhQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBSZWZpbmUgaXRlcmF0aW9uIHRvIHByaW9yaXRpemUgcmV0
dXJuaW5nIHN5c3RlbSBkaXNrIGRldmljZXMgb3Zlcgo+IG1lbWRpc2sgYW5kIHByb2Nmcy4gVGhp
cyBhZGp1c3RtZW50IGJyaW5ncyBhYm91dCBhIG1vZGVzdCBpbXByb3ZlbWVudCBpbgo+IHNlYXJj
aCBlZmZpY2llbmN5LCBwYXJ0aWN1bGFybHkgZHVyaW5nIGZpbGUgb3IgVVVJRC1iYXNlZAo+IHNl
YXJjaGVzIGZvciBhIHJvb3QgZmlsZSBzeXN0ZW0uIEFkZGl0aW9uYWxseSwgaXQgaGVscHMgbWl0
aWdhdGUKPiBwb3RlbnRpYWwgY29sbGlzaW9ucyBpbiBmaWxlLWJhc2VkIHNlYXJjaGVzIHdoZXJl
IG1lbWRpc2sgbWF5IG1pc3Rha2VubHkKPiB0YWtlIHByZWNlZGVuY2Ugb3ZlciBzeXN0ZW0gZGlz
a3MuCgpJdCBzZWVtcyB0byBtZSB5b3UgY291bGQgZG8gdGhpcyB3aXRob3V0IGFkZGluZyBhZGRp
dGlvbmFsIGxvb3BzLiBJZiBpdAppcyBub3QgcG9zc2libGUgdGhlIGNoYW5nZSBiZWdzIGZvciBj
b21tZW50LgoKRGFuaWVsCgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0Bz
dXNlLmNvbT4KPiAtLS0KPiAgaW5jbHVkZS9ncnViL2Rpc2suaCB8IDcgKysrKysrLQo+ICAxIGZp
bGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0
IGEvaW5jbHVkZS9ncnViL2Rpc2suaCBiL2luY2x1ZGUvZ3J1Yi9kaXNrLmgKPiBpbmRleCBmYmYy
M2RmN2YuLmIzZTRmMWM4YiAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvZGlzay5oCj4gKysr
IGIvaW5jbHVkZS9ncnViL2Rpc2suaAo+IEBAIC0yNDIsNyArMjQyLDEyIEBAIGdydWJfZGlza19k
ZXZfaXRlcmF0ZSAoZ3J1Yl9kaXNrX2Rldl9pdGVyYXRlX2hvb2tfdCBob29rLCB2b2lkICpob29r
X2RhdGEpCj4KPiAgICBmb3IgKHB1bGwgPSAwOyBwdWxsIDwgR1JVQl9ESVNLX1BVTExfTUFYOyBw
dWxsKyspCj4gICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5uZXh0
KQo+IC0gICAgICBpZiAocC0+ZGlza19pdGVyYXRlICYmIChwLT5kaXNrX2l0ZXJhdGUpIChob29r
LCBob29rX2RhdGEsIHB1bGwpKQo+ICsgICAgICBpZiAoKHAtPmlkICE9IEdSVUJfRElTS19ERVZJ
Q0VfTUVNRElTS19JRCAmJiBwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX1BST0NGU19JRCkgJiYg
cC0+ZGlza19pdGVyYXRlICYmIChwLT5kaXNrX2l0ZXJhdGUpIChob29rLCBob29rX2RhdGEsIHB1
bGwpKQo+ICsJcmV0dXJuIDE7Cj4gKwo+ICsgIGZvciAocHVsbCA9IDA7IHB1bGwgPCBHUlVCX0RJ
U0tfUFVMTF9NQVg7IHB1bGwrKykKPiArICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsg
cDsgcCA9IHAtPm5leHQpCj4gKyAgICAgIGlmICgocC0+aWQgPT0gR1JVQl9ESVNLX0RFVklDRV9N
RU1ESVNLX0lEIHx8IHAtPmlkID09IEdSVUJfRElTS19ERVZJQ0VfUFJPQ0ZTX0lEKSAmJiBwLT5k
aXNrX2l0ZXJhdGUgJiYgKHAtPmRpc2tfaXRlcmF0ZSkgKGhvb2ssIGhvb2tfZGF0YSwgcHVsbCkp
Cj4gIAlyZXR1cm4gMTsKPgo+ICAgIHJldHVybiAwOwoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
