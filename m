Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 159BACCD1AB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 11:41:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBXDR-0004mP-12; Wed, 22 Oct 2025 07:41:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vBXDM-0004m6-OG
 for grub-devel@gnu.org; Wed, 22 Oct 2025 07:41:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vBXDK-0002wy-Ae
 for grub-devel@gnu.org; Wed, 22 Oct 2025 07:41:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37558 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S27235AblJVLlG (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 22 Oct 2025 13:41:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 22 Oct 2025 13:41:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v6 01/12] misc: add z length modifier support
Message-ID: <20251022114101.w4e7r25ebs4ry44s@tomti.i.net-space.pl>
References: <20251017090143.326215-1-mchang@suse.com>
 <20251017090143.326215-2-mchang@suse.com>
 <20251021151758.kuuetfsabik3nk2l@tomti.i.net-space.pl>
 <ibn43wklrrhdynejvypswbofatlvb7lxeq2y5cj3ruj4incjwg@zq2efjzqnnvv>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ibn43wklrrhdynejvypswbofatlvb7lxeq2y5cj3ruj4incjwg@zq2efjzqnnvv>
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

T24gV2VkLCBPY3QgMjIsIDIwMjUgYXQgMTI6MzA6MjNQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBPbiBUdWUsIE9jdCAyMSwgMjAyNSBhdCAwNToxNzo1OFBN
ICswMjAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gPiBPbiBGcmksIE9jdCAxNywgMjAyNSBhdCAw
NTowMTozMlBNICswODAwLCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4g
PiBBZGQgc3VwcG9ydCBmb3IgdGhlICd6JyBsZW5ndGggbW9kaWZpZXIgaW4gdGhlIHByaW50ZiBj
b2RlLiBUaGlzIGFsbG93cwo+ID4gPiBwcmludGluZyBvZiBzaXplX3QgYW5kIHNzaXplX3QgdmFs
dWVzIHVzaW5nICV6dSwgJXpkIGFuZCByZWxhdGVkCj4gPiA+IGZvcm1hdHMuIFRoZSBwYXJzZXIg
bWFwcyAneicgdG8gdGhlIGNvcnJlY3QgaW50ZWdlciB3aWR0aCBiYXNlZCBvbgo+ID4gPiBzaXpl
b2YgKHNpemVfdCkuCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1j
aGFuZ0BzdXNlLmNvbT4KPiA+ID4gUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdt
YWlsLmNvbT4KPiA+ID4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgMjAgKysr
KysrKysrKysrKysrKysrKysKPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCsp
Cj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNv
cmUva2Vybi9taXNjLmMKPiA+ID4gaW5kZXggMmI3OTIyMzkzLi5mZjYxNGFkZDUgMTAwNjQ0Cj4g
PiA+IC0tLSBhL2dydWItY29yZS9rZXJuL21pc2MuYwo+ID4gPiArKysgYi9ncnViLWNvcmUva2Vy
bi9taXNjLmMKPiA+ID4gQEAgLTI2LDYgKzI2LDcgQEAKPiA+ID4gICNpbmNsdWRlIDxncnViL2kx
OG4uaD4KPiA+ID4gICNpbmNsdWRlIDxncnViL3R5cGVzLmg+Cj4gPiA+ICAjaW5jbHVkZSA8Z3J1
Yi9jaGFyc2V0Lmg+Cj4gPiA+ICsjaW5jbHVkZSA8c3RkZGVmLmg+Cj4gPiA+Cj4gPiA+ICB1bmlv
biBwcmludGZfYXJnCj4gPiA+ICB7Cj4gPiA+IEBAIC03MzksNiArNzQwLDkgQEAgcGFyc2VfcHJp
bnRmX2FyZ19mbXQgKGNvbnN0IGNoYXIgKmZtdDAsIHN0cnVjdCBwcmludGZfYXJncyAqYXJncywK
PiA+ID4gICAgQ09NUElMRV9USU1FX0FTU0VSVCAoc2l6ZW9mIChsb25nKSA8PSBzaXplb2YgKGxv
bmcgbG9uZykpOwo+ID4gPiAgICBDT01QSUxFX1RJTUVfQVNTRVJUIChzaXplb2YgKGxvbmcgbG9u
ZykgPT0gc2l6ZW9mICh2b2lkICopCj4gPiA+ICAJCSAgICAgICB8fCBzaXplb2YgKGludCkgPT0g
c2l6ZW9mICh2b2lkICopKTsKPiA+ID4gKyAgQ09NUElMRV9USU1FX0FTU0VSVCAoc2l6ZW9mIChz
aXplX3QpID09IHNpemVvZiAodW5zaWduZWQpCj4gPiA+ICsJCSAgICAgICB8fCBzaXplb2YgKHNp
emVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nKQo+ID4gPiArCQkgICAgICAgfHwgc2l6ZW9m
IChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZyBsb25nKSk7Cj4gPiA+Cj4gPiA+ICAg
IGZtdCA9IGZtdDA7Cj4gPiA+ICAgIHdoaWxlICgoYyA9ICpmbXQrKykgIT0gMCkKPiA+ID4gQEAg
LTc3MywxMSArNzc3LDE3IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFyICpmbXQw
LCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4gPiA+ICAJZm10Kys7Cj4gPiA+Cj4gPiA+ICAg
ICAgICBjID0gKmZtdCsrOwo+ID4gPiArICAgICAgaWYgKGMgPT0gJ3onKQo+ID4gPiArCXsKPiA+
ID4gKwkgIGMgPSAqZm10Kys7Cj4gPiA+ICsJICBnb3RvIGRvX2NvdW50Owo+ID4gPiArCX0KPiA+
ID4gICAgICAgIGlmIChjID09ICdsJykKPiA+ID4gIAljID0gKmZtdCsrOwo+ID4gPiAgICAgICAg
aWYgKGMgPT0gJ2wnKQo+ID4gPiAgCWMgPSAqZm10Kys7Cj4gPiA+Cj4gPiA+ICsgZG9fY291bnQ6
Cj4gPiA+ICAgICAgICBzd2l0Y2ggKGMpCj4gPiA+ICAJewo+ID4gPiAgCWNhc2UgJ3AnOgo+ID4g
PiBAQCAtODc0LDYgKzg4NCwxNCBAQCBwYXJzZV9wcmludGZfYXJnX2ZtdCAoY29uc3QgY2hhciAq
Zm10MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAo+ID4gPiAgCSAgY29udGludWU7Cj4gPiA+
ICAJfQo+ID4gPgo+ID4gPiArICAgICAgaWYgKGMgPT0gJ3onKQo+ID4gPiArCXsKPiA+ID4gKwkg
IGMgPSAqZm10Kys7Cj4gPiA+ICsJICBpZiAoc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5z
aWduZWQgbG9uZykpCj4gPiA+ICsJICAgIGxvbmdmbXQgPSAxOwo+ID4gPiArCSAgZWxzZSBpZiAo
c2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZyBsb25nKSkKPiA+ID4gKwkg
ICAgbG9uZ2ZtdCA9IDI7Cj4gPgo+ID4gSSBoYXZlIGp1c3QgcmVhbGl6ZWQgd2Ugc2hvdWxkIHBy
b2JhYmx5IGhhdmU6Cj4gPgo+ID4gI2lmZGVmIEdSVUJfVVRJTAo+ID4gICBpZiAoc2l6ZW9mIChz
aXplX3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZykpCj4gPiAgICAgbG9uZ2ZtdCA9IDE7Cj4g
PiAgIGVsc2UgaWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcgbG9u
ZykpCj4gPiAgICAgbG9uZ2ZtdCA9IDI7Cj4gPiAjZWxzZQo+ID4gICBpZiAoc2l6ZW9mIChncnVi
X3NpemVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nKSkKPiA+ICAgICBsb25nZm10ID0gMTsK
PiA+ICAgZWxzZSBpZiAoc2l6ZW9mIChncnViX3NpemVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBs
b25nIGxvbmcpKQo+ID4gICAgIGxvbmdmbXQgPSAyOwo+ID4gI2VuZGlmCj4gPgo+ID4gU2FtZSBm
b3IgQ09NUElMRV9USU1FX0FTU0VSVCgpIGFib3ZlLgo+ID4KPiA+IElmIGl0IG1ha2VzIHNlbnNl
IGZvciB5b3UgcGxlYXNlIHBvc3QgdXBkYXRlZCBwYXRjaCBzZXQuIEkgd2FudCB0byBtZXJnZQo+
ID4gaXQgdG9tb3Jyb3cuLi4KPgo+IFRoZSB0eXBlIHNpemVfdCBpcyBub3Qgb25seSB1c2VkIGlu
IExpbnV4IHV0aWxpdGllcyBidXQgYWxzbyBieSBjb3JlCj4gY29tcG9uZW50cyB0aGF0IGltcG9y
dCBzb3VyY2VzIGZyb20gTGludXggbGlicmFyaWVzLCBzdWNoIGFzIGxpYmdjcnlwdAo+IGFuZCB6
c3RkLCB3aGljaCBydW4gaW4gR1JVQidzIGFyY2gtcGxhdGZvcm0gcHJlLWJvb3QgZW52aXJvbm1l
bnQuCj4KPiBMaWtld2lzZSwgZ3J1Yl9zaXplX3QgaXMgbm90IGxpbWl0ZWQgdG8gdGhlIHByZS1i
b290IGNvbnRleHQgYnV0IGlzIGFsc28KPiB1c2VkIGluIExpbnV4IHV0aWxpdGllcy4KPgo+IEFz
IGEgcmVzdWx0LCB0aGVpciBzY29wZSBpcyBub3QgcmVzdHJpY3RlZCBieSBjb25kaXRpb25hbCBj
aGVja3MuIEVhY2gKPiB0eXBlIHNob3VsZCBmb2xsb3cgaXRzIG93biBlc3RhYmxpc2hlZCBjb252
ZW50aW9uIGZvciBwb3J0YWJsZSBmb3JtYXQKPiBzcGVjaWZpZXJzOiAneicgZm9yIHNpemVfdCBh
bmQgUFJJW3V4XUdSVUJfU0laRSBmb3IgZ3J1Yl9zaXplX3QuIFRoaXMKPiBjYW4gYXZvaWQgYW1i
aWd1aXR5LgoKVWdoLi4uIFNvbWVob3cgSSB0b3RhbGx5IGZvcmdvdCBhYm91dCBQUklbdXhdR1JV
Ql9TSVpFLi4uIDotKApJZ25vcmUgbXkgY29tbWVudCB0aGVuLi4uCgpEYW5pZWwKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
