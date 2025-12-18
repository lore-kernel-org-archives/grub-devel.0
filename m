Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58D4BD6E2DE
	for <grub-devel@archiver.kernel.org>; Thu, 18 Dec 2025 19:10:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWJNe-0002Eu-9C; Thu, 18 Dec 2025 14:09:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWJNc-0002EY-U7
 for grub-devel@gnu.org; Thu, 18 Dec 2025 14:09:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWJNb-00047p-EM
 for grub-devel@gnu.org; Thu, 18 Dec 2025 14:09:40 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44096 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998669AblLRTJf (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 18 Dec 2025 20:09:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 18 Dec 2025 20:09:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Cc: Alec Brown <alec.r.brown@oracle.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH] disk/ieee1275 : Add a fix for memory leaks in ofdisk
Message-ID: <20251218190934.qa4n4xqyll2ijh73@tomti.i.net-space.pl>
References: <20251201094123.46464-1-avnish@linux.ibm.com>
 <CH3PR10MB6834EBD452D0DB3397BD6486BCDBA@CH3PR10MB6834.namprd10.prod.outlook.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CH3PR10MB6834EBD452D0DB3397BD6486BCDBA@CH3PR10MB6834.namprd10.prod.outlook.com>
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

T24gTW9uLCBEZWMgMDEsIDIwMjUgYXQgMTA6MzQ6MjlQTSArMDAwMCwgQWxlYyBCcm93biB2aWEg
R3J1Yi1kZXZlbCB3cm90ZToKPiBPbiBNb24sIERlY2VtYmVyIDEsIDIwMjUgYXQgNDo0MSBBTSwg
QXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPiB3cm90ZToKPiA+IEFkZGluZyBh
IGZpeCBmb3IgbWVtb3J5IGxlYWtzLiBJbiBjYXNlIG9mIG92ZXJmbG93IGNoZWNrIGZhaWxzLCBu
b3QgZnJlZWluZyAncCcgYW5kICdwLQo+ID4gPmdydWJfZGV2cGF0aCcgd2lsbCByZXN1bHQgaW4g
bWVtb3J5IGxlYWtzLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5p
c2hAbGludXguaWJtLmNvbT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9kaXNrL2llZWUxMjc1L29m
ZGlzay5jIHwgNyArKysrKy0tCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEy
NzUvb2ZkaXNrLmMgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+ID4gaW5kZXgg
ZGJjMGYxYS4uM2E5MGE3MSAxMDA2NDQKPiA+IC0tLSBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1
L29mZGlzay5jCj4gPiArKysgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+ID4g
QEAgLTkzLDYgKzkzLDcgQEAgb2ZkaXNrX2hhc2hfYWRkX3JlYWwgKGNoYXIgKmRldnBhdGgpCj4g
PiAgICAgICAgZ3J1Yl9hZGQgKHN6LCBzaXplb2YgKCJpZWVlMTI3NS8iKSwgJnN6KSkKPiA+ICAg
ICAgewo+ID4gICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8oIm92
ZXJmbG93IGRldGVjdGVkIHdoaWxlIG9idGFpbmluZyBzaXplIG9mIGRldmljZQo+ID4gcGF0aCIp
KTsKPiA+ICsgICAgICBncnViX2ZyZWUgKHApOwo+ID4gICAgICAgIHJldHVybiBOVUxMOwo+ID4g
ICAgICB9Cj4gPgo+ID4gQEAgLTEwOCw4ICsxMDksMTAgQEAgb2ZkaXNrX2hhc2hfYWRkX3JlYWwg
KGNoYXIgKmRldnBhdGgpCj4gPiAgICAgIHsKPiA+ICAgICAgICBpZiAoZ3J1Yl9hZGQgKGdydWJf
c3RybGVuIChwLT5kZXZwYXRoKSwgMywgJnN6KSkKPiA+ICAJewo+ID4gLQkgIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8oIm92ZXJmbG93IGRldGVjdGVkIHdoaWxlIG9idGFp
bmluZyBzaXplIG9mIGFuIG9wZW4KPiA+IHBhdGgiKSk7Cj4gPiAtCSAgcmV0dXJuIE5VTEw7Cj4g
PiArICAgICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgTl8oIm92ZXJm
bG93IGRldGVjdGVkIHdoaWxlIG9idGFpbmluZyBzaXplIG9mIGFuCj4gPiBvcGVuIHBhdGgiKSk7
Cj4gPiArICAgICAgICAgIGdydWJfZnJlZSAocC0+Z3J1Yl9kZXZwYXRoKTsKPiA+ICsgICAgICAg
ICAgZ3J1Yl9mcmVlIChwKTsKPiA+ICsgICAgICAgICAgcmV0dXJuIE5VTEw7Cj4gPiAgCX0KPiA+
Cj4gPiAgICAgICAgcC0+b3Blbl9wYXRoID0gZ3J1Yl9tYWxsb2MgKHN6KTsKPiA+IC0tCj4gPiAy
LjUyLjAKPgo+IExHVE0hIFRoYW5rcyEKPgo+IFJldmlld2VkLWJ5OiBBbGVjIEJyb3duIDxhbGVj
LnIuYnJvd25Ab3JhY2xlLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
