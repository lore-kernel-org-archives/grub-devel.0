Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 456FCCA1008
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 16:11:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk4Cq-0000hv-9g; Fri, 30 Aug 2024 12:10:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk4Co-0000ha-Db
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:10:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk4Cm-0003fi-V3
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:10:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41974 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2240444AbkH3QK3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 30 Aug 2024 18:10:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 30 Aug 2024 18:10:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 21/25] cryptodisk: Fallback to passphrase
Message-ID: <20240830161028.3qgya7f44tud4xgj@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-22-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-22-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTk6MDRQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gRnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xl
LmNvbT4KPgo+IElmIGEgcHJvdGVjdG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVu
bG9jayB0aGUgZGlzaywgZmFsbCBiYWNrCj4gdG8gYXNraW5nIGZvciB0aGUgcGFzc3BocmFzZS4g
SG93ZXZlciwgYW4gZXJyb3Igd2FzIHNldCBpbmRpY2F0aW5nIHRoYXQKPiB0aGUgcHJvdGVjdG9y
KHMpIGZhaWxlZC4gTGF0ZXIgY29kZSAoZS5nLiwgTFVLUyBjb2RlKSBmYWlscyBhcwo+IGBncnVi
X2Vycm5vYCBpcyBub3cgc2V0LiBQcmludCB0aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwg
YmVmb3JlCj4gcHJvY2VlZGluZyB3aXRoIHRoZSBwYXNzcGhyYXNlLgoKVGhpcyBiZWhhdmlvciBo
YXMgdG8gYmUgZG9jdW1lbnRlZCBpbiB0aGUgR1JVQiBkb2NzLgoKPiBTaWduZWQtb2ZmLWJ5OiBQ
YXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVm
YW5iQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8
IDE3ICsrKysrKysrKysrKysrKystCj4gIDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCsp
LCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlz
ay5jIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gaW5kZXggNmY3Mzk0OTQyLi4xYTk5
NGQ5MzUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gQEAgLTExNjcsNiArMTE2NywxMCBAQCBncnVi
X2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKPiAgCSAgcmV0
ID0gY3ItPnJlY292ZXJfa2V5IChzb3VyY2UsIGRldiwgY2FyZ3MpOwo+ICAJICBpZiAocmV0ICE9
IEdSVUJfRVJSX05PTkUpCj4gIAkgICAgewo+ICsJICAgICAgLyogUmVzZXQga2V5IGRhdGEgdG8g
dHJpZ2dlciB0aGUgcGFzc3BocmFzZSBwcm9tcHQgbGF0ZXIgKi8KPiArCSAgICAgIGNhcmdzLT5r
ZXlfZGF0YSA9IE5VTEw7Cj4gKwkgICAgICBjYXJncy0+a2V5X2xlbiA9IDA7Cj4gKwo+ICAJICAg
ICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1lIChzb3VyY2UtPnBhcnRpdGlvbik7Cj4g
IAkgICAgICBncnViX2RwcmludGYgKCJjcnlwdG9kaXNrIiwKPiAgCQkJICAgICJyZWNvdmVyZWQg
YSBrZXkgZnJvbSBrZXkgcHJvdGVjdG9yICVzIGJ1dCBpdCAiCj4gQEAgLTExOTIsNyArMTE5Niw2
IEBAIGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChjb25zdCBjaGFyICpuYW1lLAo+
ICAJCSAgc291cmNlLT5uYW1lLCBzb3VyY2UtPnBhcnRpdGlvbiAhPSBOVUxMID8gIiwiIDogIiIs
Cj4gIAkJICBwYXJ0ICE9IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsK
PiAgICAgICAgZ3J1Yl9mcmVlIChwYXJ0KTsKPiAtICAgICAgZ290byBlcnJvcjsKPiAgICAgIH0K
Pgo+ICAgIGlmIChjYXJncy0+a2V5X2xlbikKPiBAQCAtMTIwNyw2ICsxMjEwLDE4IEBAIGdydWJf
Y3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChjb25zdCBjaGFyICpuYW1lLAo+ICAgICAgICB1
bnNpZ25lZCBsb25nIHRyaWVzID0gMzsKPiAgICAgICAgY29uc3QgY2hhciAqdHJpZXNfZW52Owo+
Cj4gKyAgICAgIC8qCj4gKyAgICAgICAqIFByaW50IHRoZSBlcnJvciBmcm9tIGtleSBwcm90ZWN0
b3JzIGFuZCBjbGVhciBncnViX2Vycm5vLgoKSSB0aGluayB5b3Ugc2hvdWxkIGV4cGxhaW4gd2h5
IHlvdSBoYXZlIHRvIGRvIGl0IGhlcmUuIFNvbWV0aGluZyBzaW1pbGFyCnRvIHRoZSBjb21taXQg
bWVzc2FnZS4uLgoKPiArICAgICAgICogU2luY2UgJy0tcHJvdGVjdG9yJyBkb2Vzbid0IG5vdCBj
b2V4aXN0IHdpdGggJy0tcGFzc3dvcmQnIGFuZAoKcy9kb2Vzbid0IG5vdC9jYW5ub3QvPwoKPiAr
ICAgICAgICogJy0ta2V5LWZpbGUnLCBvbmx5ICJjYXJncy0+a2V5X2xlbiA9PSAwIiBpcyBleHBl
Y3RlZCBpZiBhbGwKPiArICAgICAgICoga2V5IHByb3RlY3RvcnMgZmFpbC4KPiArICAgICAgICov
Cj4gKyAgICAgIGlmIChncnViX2Vycm5vKQoKaWYgKGdydWJfZXJybm8gIT0gR1JVQl9FUlJfTk9O
RSkKCj4gKwl7Cj4gKwkgIGdydWJfcHJpbnRfZXJyb3IgKCk7Cj4gKwkgIGdydWJfZXJybm8gPSBH
UlVCX0VSUl9OT05FOwo+ICsJfQoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
