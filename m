Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC855C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 13:19:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1RPn-0002eL-U0; Fri, 10 Nov 2023 08:19:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r1RPj-0002Sd-HL
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:19:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r1RPb-0001E5-Ka
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:19:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38350 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S205453AbjKJNS5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 10 Nov 2023 14:18:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 10 Nov 2023 14:18:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Hari Bathini <hbathini@linux.ibm.com>
Cc: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH 6/9] kern/ieee1275/init: ppc64: Implement
 alloc_mem_restricted
Message-ID: <20231110131852.pc76lhpapngtj2on@tomti.i.net-space.pl>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-7-stefanb@linux.ibm.com>
 <731922f7-b782-7d89-ff42-af7e33448e4f@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <731922f7-b782-7d89-ff42-af7e33448e4f@linux.ibm.com>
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

T24gRnJpLCBOb3YgMTAsIDIwMjMgYXQgMDY6Mzk6NTZQTSArMDUzMCwgSGFyaSBCYXRoaW5pIHdy
b3RlOgo+IE9uIDMxLzEwLzIzIDExOjIwIHBtLCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+ID4gSW1w
bGVtZW50IGFsbG9jX21lbV9yZXN0cmljdGVkIHRoYXQgdXNlcyByZWdpb25zX2NsYWltKCkgZm9y
IG1lbW9yeQo+ID4gYWxsb2NhdGlvbi4gVGhlIGllZWUxMjc1IGxvYWRlciB3aWxsIHVzZSB0aGlz
IGZ1bmN0aW9uIG9uIFBvd2VyVk0KPiA+IGFuZCBQb3dlcktWTSBhbmQgdGh1cyBhdm9pZCB1c2Fn
ZSBvZiBtZW1vcnkgdGhhdCBpdCBpcyBub3QgYWxsb3dlZAo+ID4gdG8gdXNlLgo+ID4KPiA+IFNp
Z25lZC1vZmYtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiA+IENj
OiBIYXJpIEJhdGhpbmkgPGhiYXRoaW5pQGxpbnV4LmlibS5jb20+Cj4gPiBDYzogUGF2aXRocmEg
UHJha2FzaCA8cGF2cmFtcHVAaW4uaWJtLmNvbT4KPiA+IENjOiBNaWNoYWVsIEVsbGVybWFuIDxt
cGVAZWxsZXJtYW4uaWQuYXU+Cj4gPiBDYzogQ2Fyb2x5biBTY2hlcnJlciA8Y3BzY2hlcnJAdXMu
aWJtLmNvbT4KPiA+IENjOiBNYWhlc2ggU2FsZ2FvbmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+
Cj4gPiBDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFpbkBsaW51eC5pYm0uY29tPgo+ID4gLS0t
Cj4gPiAgIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAgICAgICAgfCA3ICsrKysrKysK
PiA+ICAgaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCB8IDMgKysrCj4gPiAg
IDIgZmlsZXMgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
bml0LmMKPiA+IGluZGV4IDU0MmE0YzU5NS4uNmEzNTMyYWE3IDEwMDY0NAo+ID4gLS0tIGEvZ3J1
Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4gPiArKysgYi9ncnViLWNvcmUva2Vybi9pZWVl
MTI3NS9pbml0LmMKPiA+IEBAIC01ODUsNiArNTg1LDEzIEBAIHJlZ2lvbl9jbGFpbSAoZ3J1Yl91
aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUs
Cj4gPiAgICAgcmV0dXJuIHJldDsKPiA+ICAgfQo+ID4gK2ludAo+ID4gK2FsbG9jX21lbV9yZXN0
cmljdGVkIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9y
eV90eXBlX3QgdHlwZSwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgdm9pZCAqY3R4KQo+ID4g
K3sKPiA+ICsgIHJldHVybiByZWdpb25zX2NsYWltIChhZGRyLCBsZW4sIHR5cGUsIGN0eCk7Cj4g
PiArfQo+ID4gKwo+ID4gICBzdGF0aWMgZ3J1Yl9lcnJfdAo+ID4gICBncnViX2llZWUxMjc1X21t
X2FkZF9yZWdpb24gKGdydWJfc2l6ZV90IHNpemUsIHVuc2lnbmVkIGludCBmbGFncykKPiA+ICAg
ewo+ID4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgg
Yi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCj4gPiBpbmRleCA2YmZkM2Q5
ODYuLjE0ZTM3OTA4ZSAxMDA2NDQKPiA+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUx
Mjc1L2FsbG9jLmgKPiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9j
LmgKPiA+IEBAIC0xNCw0ICsxNCw3IEBAIHN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVlc3Qgewo+
ID4gICAgIGdydWJfc2l6ZV90IGFsaWduOyAgICAgIC8qIGFsaWdubWVudCByZXN0cmljdGlvbnMg
Ki8KPiA+ICAgfTsKPiA+ICtpbnQgRVhQT1JUX0ZVTkMoYWxsb2NfbWVtX3Jlc3RyaWN0ZWQpIChn
cnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLAo+ID4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLCB2b2lkICpj
dHgpOwo+ID4gKwo+Cj4gV2h5IG5vdCBleHBvcnQgcmVnaW9uc19jbGFpbSgpIGl0c2VsZiBpbnN0
ZWFkIG9mIGludHJvZHVjaW5nIHRoaXMKPiBuZXcgZnVuY3Rpb24/CgpZZWFoLCBnb29kIHBvaW50
LiBCeSB0aGUgd2F5LCBhbGwgZXhwb3J0ZWQgZnVuY3Rpb25zIGhhdmUgdG8gYmUgcHJlZml4ZWQK
d2l0aCAiZ3J1Yl8iLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
