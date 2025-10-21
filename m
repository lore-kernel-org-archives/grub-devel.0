Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 747FACCD1A7
	for <grub-devel@archiver.kernel.org>; Tue, 21 Oct 2025 15:18:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBE7m-0001pq-5L; Tue, 21 Oct 2025 11:18:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vBE7j-0001pR-Vz
 for grub-devel@gnu.org; Tue, 21 Oct 2025 11:18:08 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vBE7h-0002eE-Uw
 for grub-devel@gnu.org; Tue, 21 Oct 2025 11:18:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35878 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278988AblJUPSA (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 21 Oct 2025 17:18:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 21 Oct 2025 17:17:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v6 01/12] misc: add z length modifier support
Message-ID: <20251021151758.kuuetfsabik3nk2l@tomti.i.net-space.pl>
References: <20251017090143.326215-1-mchang@suse.com>
 <20251017090143.326215-2-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251017090143.326215-2-mchang@suse.com>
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

T24gRnJpLCBPY3QgMTcsIDIwMjUgYXQgMDU6MDE6MzJQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBBZGQgc3VwcG9ydCBmb3IgdGhlICd6JyBsZW5ndGggbW9k
aWZpZXIgaW4gdGhlIHByaW50ZiBjb2RlLiBUaGlzIGFsbG93cwo+IHByaW50aW5nIG9mIHNpemVf
dCBhbmQgc3NpemVfdCB2YWx1ZXMgdXNpbmcgJXp1LCAlemQgYW5kIHJlbGF0ZWQKPiBmb3JtYXRz
LiBUaGUgcGFyc2VyIG1hcHMgJ3onIHRvIHRoZSBjb3JyZWN0IGludGVnZXIgd2lkdGggYmFzZWQg
b24KPiBzaXplb2YgKHNpemVfdCkuCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxt
Y2hhbmdAc3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWls
LmNvbT4KPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgMjAgKysrKysrKysrKysrKysrKysr
KysKPiAgMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKPiBpbmRleCAyYjc5
MjIzOTMuLmZmNjE0YWRkNSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9taXNjLmMKPiAr
KysgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKPiBAQCAtMjYsNiArMjYsNyBAQAo+ICAjaW5jbHVk
ZSA8Z3J1Yi9pMThuLmg+Cj4gICNpbmNsdWRlIDxncnViL3R5cGVzLmg+Cj4gICNpbmNsdWRlIDxn
cnViL2NoYXJzZXQuaD4KPiArI2luY2x1ZGUgPHN0ZGRlZi5oPgo+Cj4gIHVuaW9uIHByaW50Zl9h
cmcKPiAgewo+IEBAIC03MzksNiArNzQwLDkgQEAgcGFyc2VfcHJpbnRmX2FyZ19mbXQgKGNvbnN0
IGNoYXIgKmZtdDAsIHN0cnVjdCBwcmludGZfYXJncyAqYXJncywKPiAgICBDT01QSUxFX1RJTUVf
QVNTRVJUIChzaXplb2YgKGxvbmcpIDw9IHNpemVvZiAobG9uZyBsb25nKSk7Cj4gICAgQ09NUElM
RV9USU1FX0FTU0VSVCAoc2l6ZW9mIChsb25nIGxvbmcpID09IHNpemVvZiAodm9pZCAqKQo+ICAJ
CSAgICAgICB8fCBzaXplb2YgKGludCkgPT0gc2l6ZW9mICh2b2lkICopKTsKPiArICBDT01QSUxF
X1RJTUVfQVNTRVJUIChzaXplb2YgKHNpemVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCkKPiArCQkg
ICAgICAgfHwgc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZykKPiArCQkg
ICAgICAgfHwgc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZyBsb25nKSk7
Cj4KPiAgICBmbXQgPSBmbXQwOwo+ICAgIHdoaWxlICgoYyA9ICpmbXQrKykgIT0gMCkKPiBAQCAt
NzczLDExICs3NzcsMTcgQEAgcGFyc2VfcHJpbnRmX2FyZ19mbXQgKGNvbnN0IGNoYXIgKmZtdDAs
IHN0cnVjdCBwcmludGZfYXJncyAqYXJncywKPiAgCWZtdCsrOwo+Cj4gICAgICAgIGMgPSAqZm10
Kys7Cj4gKyAgICAgIGlmIChjID09ICd6JykKPiArCXsKPiArCSAgYyA9ICpmbXQrKzsKPiArCSAg
Z290byBkb19jb3VudDsKPiArCX0KPiAgICAgICAgaWYgKGMgPT0gJ2wnKQo+ICAJYyA9ICpmbXQr
KzsKPiAgICAgICAgaWYgKGMgPT0gJ2wnKQo+ICAJYyA9ICpmbXQrKzsKPgo+ICsgZG9fY291bnQ6
Cj4gICAgICAgIHN3aXRjaCAoYykKPiAgCXsKPiAgCWNhc2UgJ3AnOgo+IEBAIC04NzQsNiArODg0
LDE0IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJp
bnRmX2FyZ3MgKmFyZ3MsCj4gIAkgIGNvbnRpbnVlOwo+ICAJfQo+Cj4gKyAgICAgIGlmIChjID09
ICd6JykKPiArCXsKPiArCSAgYyA9ICpmbXQrKzsKPiArCSAgaWYgKHNpemVvZiAoc2l6ZV90KSA9
PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcpKQo+ICsJICAgIGxvbmdmbXQgPSAxOwo+ICsJICBlbHNl
IGlmIChzaXplb2YgKHNpemVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nIGxvbmcpKQo+ICsJ
ICAgIGxvbmdmbXQgPSAyOwoKSSBoYXZlIGp1c3QgcmVhbGl6ZWQgd2Ugc2hvdWxkIHByb2JhYmx5
IGhhdmU6CgojaWZkZWYgR1JVQl9VVElMCiAgaWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2Yg
KHVuc2lnbmVkIGxvbmcpKQogICAgbG9uZ2ZtdCA9IDE7CiAgZWxzZSBpZiAoc2l6ZW9mIChzaXpl
X3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZyBsb25nKSkKICAgIGxvbmdmbXQgPSAyOwojZWxz
ZQogIGlmIChzaXplb2YgKGdydWJfc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcpKQog
ICAgbG9uZ2ZtdCA9IDE7CiAgZWxzZSBpZiAoc2l6ZW9mIChncnViX3NpemVfdCkgPT0gc2l6ZW9m
ICh1bnNpZ25lZCBsb25nIGxvbmcpKQogICAgbG9uZ2ZtdCA9IDI7CiNlbmRpZgoKU2FtZSBmb3Ig
Q09NUElMRV9USU1FX0FTU0VSVCgpIGFib3ZlLgoKSWYgaXQgbWFrZXMgc2Vuc2UgZm9yIHlvdSBw
bGVhc2UgcG9zdCB1cGRhdGVkIHBhdGNoIHNldC4gSSB3YW50IHRvIG1lcmdlCml0IHRvbW9ycm93
Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
