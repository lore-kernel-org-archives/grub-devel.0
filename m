Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3CD8DC54E65
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 18:34:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIAkR-0001QT-6q; Thu, 22 May 2025 14:34:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uIAkP-0001Of-Gb
 for grub-devel@gnu.org; Thu, 22 May 2025 14:34:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uIAkN-0000RU-Mk
 for grub-devel@gnu.org; Thu, 22 May 2025 14:34:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42392 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1842787AblEVSe0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 May 2025 20:34:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 May 2025 20:34:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v2 06/21] crypto: move storage for grub_crypto_pk_* to
 crypto.c
Message-ID: <20250522183425.t5yk7izfvfzd6vox@tomti.i.net-space.pl>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
 <20250326193242.703506-7-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250326193242.703506-7-sudhakar@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDE6MDI6MjdBTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEZyb206IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+Cj4gVGhl
IHdheSBnY3J5X3JzYSBhbmQgZnJpZW5kcyAodGhlIGFzeW1tZXRyaWMgY2lwaGVycykgYXJlIGxv
YWRlZCBmb3IgdGhlCj4gcGdwIG1vZHVsZSBpcyBhIGJpdCBxdWlya3kuCj4KPiBpbmNsdWRlL2dy
dWIvY3J5cHRvLmggY29udGFpbnM6Cj4gICBleHRlcm4gc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1
Yl9jcnlwdG9fcGtfcnNhOwo+Cj4gY29tbWFuZHMvcGdwLmMgY29udGFpbnMgdGhlIGFjdHVhbCBz
dG9yYWdlOgo+ICAgc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfcnNhOwo+Cj4g
QW5kIHRoZSBtb2R1bGUgaXRzZWxmIHNhdmVzIHRvIHRoZSBzdG9yYWdlIGluIHBncC5jOgo+ICAg
R1JVQl9NT0RfSU5JVChnY3J5X3JzYSkKPiAgIHsKPiAgICAgZ3J1Yl9jcnlwdG9fcGtfcnNhID0g
Jl9nY3J5X3B1YmtleV9zcGVjX3JzYTsKPiAgIH0KPgo+IFRoaXMgaXMgYW5ub3lpbmc6IGdjcnlf
cnNhIG5vdyBoYXMgYSBkZXBlbmRlbmN5IG9uIHBncCEKPgo+IFdlIHdhbnQgdG8gYmUgYWJsZSB0
byBicmluZyBpbiBnY3J5X3JzYSB3aXRob3V0IGJyaW5naW5nIGluIFBHUCwKPiBzbyBtb3ZlIHRo
ZSBzdG9yYWdlIHRvIGNyeXB0by5jLgo+Cj4gUHJldmlvdXNseSwgZ2NyeV9yc2EgZGVwZW5kZWQg
b24gcGdwIGFuZCBtcGkuIE5vdyBpdCBkZXBlbmRzIG9uCj4gY3J5cHRvIGFuZCBtcGkuIEFzIHBn
cCBkZXBlbmRzIG9uIGNyeXB0bywgdGhpcyBkb2Vzbid0IGFkZCBhbnkgbmV3Cj4gbW9kdWxlIGRl
cGVuZGVuY2llcyB1c2luZyB0aGUgUEdQIHZlcmZpZXIuCj4KPiBbRldJVywgdGhlIHN0b3J5IGlz
IGRpZmZlcmVudCBmb3IgdGhlIHN5bW1ldHJpYyBjaXBoZXJzLiBjcnlwdG9kaXNrCj4gYW5kIGZy
aWVuZHMgKHpmcyBlbmNyeXB0aW9uIGV0YykgdXNlIGdydWJfY3J5cHRvX2xvb2t1cF9jaXBoZXJf
YnlfbmFtZSgpCj4gdG8gZ2V0IGEgY2lwaGVyIGhhbmRsZS4gVGhhdCBkZXBlbmRzIG9uIGdydWJf
Y2lwaGVycyBiZWluZyBwb3B1bGF0ZWQKPiBieSBwZW9wbGUgY2FsbGluZyBncnViX2NpcGhlcl9y
ZWdpc3Rlci4gaW1wb3J0X2djcnkucHkgZW5zdXJlcyB0aGF0IHRoZQo+IHN5bW1ldHJpYyBjaXBo
ZXJzIGNhbGwgaXQuXQo+Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51
eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4Lmli
bS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwu
Y29tPgo+IFJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+
CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
