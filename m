Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50AC4CCD18D
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 15:45:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8Kje-0007NU-Po; Mon, 13 Oct 2025 11:45:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8Kja-0007N2-LO
 for grub-devel@gnu.org; Mon, 13 Oct 2025 11:45:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8KjX-0007Or-Vt
 for grub-devel@gnu.org; Mon, 13 Oct 2025 11:45:14 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56998 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1409137AblJMPpG (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Oct 2025 17:45:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Oct 2025 17:45:04 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>, Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v4 01/12] misc: add z length modifier support
Message-ID: <20251013154504.4scpv266c5zd77wy@tomti.i.net-space.pl>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-2-mchang@suse.com>
 <20251013135307.h6ko33hcue4i3slw@tomti.i.net-space.pl>
 <9727c7e2-6531-4e21-8b8c-23c3ae6ead99@gmx.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <9727c7e2-6531-4e21-8b8c-23c3ae6ead99@gmx.de>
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

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDQ6MDM6MjhQTSArMDIwMCwgSGVpbnJpY2ggU2NodWNo
YXJkdCB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBPbiAxMC8xMy8yNSAxNTo1MywgRGFuaWVsIEtp
cGVyIHdyb3RlOgo+ID4gT24gVGh1LCBPY3QgMDksIDIwMjUgYXQgMDM6MTg6MzRQTSArMDgwMCwg
TWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+ID4gQWRkIHN1cHBvcnQgZm9y
IHRoZSAneicgbGVuZ3RoIG1vZGlmaWVyIGluIHRoZSBwcmludGYgY29kZS4gVGhpcyBhbGxvd3MK
PiA+ID4gcHJpbnRpbmcgb2Ygc2l6ZV90IGFuZCBzc2l6ZV90IHZhbHVlcyB1c2luZyAlenUsICV6
ZCBhbmQgcmVsYXRlZAo+ID4gPiBmb3JtYXRzLiBUaGUgcGFyc2VyIG1hcHMgJ3onIHRvIHRoZSBj
b3JyZWN0IGludGVnZXIgd2lkdGggYmFzZWQgb24KPiA+ID4gc2l6ZW9mIChzaXplX3QpLgo+ID4g
Pgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4g
PiA+IC0tLQo+ID4gPiAgIGdydWItY29yZS9rZXJuL21pc2MuYyB8IDIwICsrKysrKysrKysrKysr
KysrKysrCj4gPiA+ICAgMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykKPiA+ID4KPiA+
ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21pc2MuYyBiL2dydWItY29yZS9rZXJuL21p
c2MuYwo+ID4gPiBpbmRleCAyYjc5MjIzOTMuLmZmNjE0YWRkNSAxMDA2NDQKPiA+ID4gLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gPiA+ICsrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwo+
ID4gPiBAQCAtMjYsNiArMjYsNyBAQAo+ID4gPiAgICNpbmNsdWRlIDxncnViL2kxOG4uaD4KPiA+
ID4gICAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgo+ID4gPiAgICNpbmNsdWRlIDxncnViL2NoYXJz
ZXQuaD4KPiA+ID4gKyNpbmNsdWRlIDxzdGRkZWYuaD4KPiA+ID4KPiA+ID4gICB1bmlvbiBwcmlu
dGZfYXJnCj4gPiA+ICAgewo+ID4gPiBAQCAtNzM5LDYgKzc0MCw5IEBAIHBhcnNlX3ByaW50Zl9h
cmdfZm10IChjb25zdCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4gPiA+
ICAgICBDT01QSUxFX1RJTUVfQVNTRVJUIChzaXplb2YgKGxvbmcpIDw9IHNpemVvZiAobG9uZyBs
b25nKSk7Cj4gPiA+ICAgICBDT01QSUxFX1RJTUVfQVNTRVJUIChzaXplb2YgKGxvbmcgbG9uZykg
PT0gc2l6ZW9mICh2b2lkICopCj4gPiA+ICAgCQkgICAgICAgfHwgc2l6ZW9mIChpbnQpID09IHNp
emVvZiAodm9pZCAqKSk7Cj4gPiA+ICsgIENPTVBJTEVfVElNRV9BU1NFUlQgKHNpemVvZiAoc2l6
ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkKQo+ID4gPiArCQkgICAgICAgfHwgc2l6ZW9mIChzaXpl
X3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZykKPiA+ID4gKwkJICAgICAgIHx8IHNpemVvZiAo
c2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcgbG9uZykpOwo+ID4gPgo+ID4gPiAgICAg
Zm10ID0gZm10MDsKPiA+ID4gICAgIHdoaWxlICgoYyA9ICpmbXQrKykgIT0gMCkKPiA+ID4gQEAg
LTc3MywxMSArNzc3LDE3IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFyICpmbXQw
LCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4gPiA+ICAgCWZtdCsrOwo+ID4gPgo+ID4gPiAg
ICAgICAgIGMgPSAqZm10Kys7Cj4gPiA+ICsgICAgICBpZiAoYyA9PSAneicpCj4gPiA+ICsJewo+
ID4gPiArCSAgYyA9ICpmbXQrKzsKPiA+ID4gKwkgIGdvdG8gZG9fY291bnQ7Cj4gPiA+ICsJfQo+
ID4gPiAgICAgICAgIGlmIChjID09ICdsJykKPiA+ID4gICAJYyA9ICpmbXQrKzsKPiA+ID4gICAg
ICAgICBpZiAoYyA9PSAnbCcpCj4gPiA+ICAgCWMgPSAqZm10Kys7Cj4gPiA+Cj4gPiA+ICsgZG9f
Y291bnQ6Cj4gPiA+ICAgICAgICAgc3dpdGNoIChjKQo+ID4gPiAgIAl7Cj4gPiA+ICAgCWNhc2Ug
J3AnOgo+ID4gPiBAQCAtODc0LDYgKzg4NCwxNCBAQCBwYXJzZV9wcmludGZfYXJnX2ZtdCAoY29u
c3QgY2hhciAqZm10MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAo+ID4gPiAgIAkgIGNvbnRp
bnVlOwo+ID4gPiAgIAl9Cj4gPiA+Cj4gPiA+ICsgICAgICBpZiAoYyA9PSAneicpCj4gPiA+ICsJ
ewo+ID4gPiArCSAgYyA9ICpmbXQrKzsKPiA+ID4gKwkgIGlmIChzaXplb2YgKHNpemVfdCkgPT0g
c2l6ZW9mICh1bnNpZ25lZCBsb25nKSkKPiA+Cj4gPiBUaGlzLi4uCj4gPgo+ID4gPiArCSAgICBs
b25nZm10ID0gMTsKPiA+ID4gKwkgIGVsc2UgaWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2Yg
KHVuc2lnbmVkIGxvbmcgbG9uZykpCj4gPgo+ID4gLi4uIGFuZCB0aGlzIHNob3VsZCBiZSBidWls
ZCB0aW1lIGNoZWNrLi4uCj4KPiBIZWxsbyBEYW5pZWwsCj4KPiBUaGUgY29tcGlsZXIgd2lsbCBl
dmFsdWF0ZSB0aGUgY3VycmVudCBpZnMgYXQgYnVpbGQgdGltZSBpZiB5b3UgZG9uJ3QgYnVpbGQK
PiB3aXRoIE8wLgoKQWhoaC4uLiBSaWdodCwgc29tZWhvdyBJIGZvcmdvdCBhYm91dCB0aGF0LiBQ
bGVhc2UgaWdub3JlIG15IGNvbW1lbnQgdGhlbi4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
