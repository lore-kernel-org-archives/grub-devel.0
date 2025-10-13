Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5AE7ECCD18D
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 13:53:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8IzJ-0008Fr-LP; Mon, 13 Oct 2025 09:53:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8IzI-0008Fg-6X
 for grub-devel@gnu.org; Mon, 13 Oct 2025 09:53:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v8IzF-0000I0-75
 for grub-devel@gnu.org; Mon, 13 Oct 2025 09:53:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56654 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1409137AblJMNxL (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 13 Oct 2025 15:53:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 13 Oct 2025 15:53:07 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v4 01/12] misc: add z length modifier support
Message-ID: <20251013135307.h6ko33hcue4i3slw@tomti.i.net-space.pl>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-2-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251009071845.318828-2-mchang@suse.com>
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

T24gVGh1LCBPY3QgMDksIDIwMjUgYXQgMDM6MTg6MzRQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBBZGQgc3VwcG9ydCBmb3IgdGhlICd6JyBsZW5ndGggbW9k
aWZpZXIgaW4gdGhlIHByaW50ZiBjb2RlLiBUaGlzIGFsbG93cwo+IHByaW50aW5nIG9mIHNpemVf
dCBhbmQgc3NpemVfdCB2YWx1ZXMgdXNpbmcgJXp1LCAlemQgYW5kIHJlbGF0ZWQKPiBmb3JtYXRz
LiBUaGUgcGFyc2VyIG1hcHMgJ3onIHRvIHRoZSBjb3JyZWN0IGludGVnZXIgd2lkdGggYmFzZWQg
b24KPiBzaXplb2YgKHNpemVfdCkuCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxt
Y2hhbmdAc3VzZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9rZXJuL21pc2MuYyB8IDIwICsrKysr
KysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspCj4KPiBk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5j
Cj4gaW5kZXggMmI3OTIyMzkzLi5mZjYxNGFkZDUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tl
cm4vbWlzYy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4gQEAgLTI2LDYgKzI2LDcg
QEAKPiAgI2luY2x1ZGUgPGdydWIvaTE4bi5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgo+
ICAjaW5jbHVkZSA8Z3J1Yi9jaGFyc2V0Lmg+Cj4gKyNpbmNsdWRlIDxzdGRkZWYuaD4KPgo+ICB1
bmlvbiBwcmludGZfYXJnCj4gIHsKPiBAQCAtNzM5LDYgKzc0MCw5IEBAIHBhcnNlX3ByaW50Zl9h
cmdfZm10IChjb25zdCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4gICAg
Q09NUElMRV9USU1FX0FTU0VSVCAoc2l6ZW9mIChsb25nKSA8PSBzaXplb2YgKGxvbmcgbG9uZykp
Owo+ICAgIENPTVBJTEVfVElNRV9BU1NFUlQgKHNpemVvZiAobG9uZyBsb25nKSA9PSBzaXplb2Yg
KHZvaWQgKikKPiAgCQkgICAgICAgfHwgc2l6ZW9mIChpbnQpID09IHNpemVvZiAodm9pZCAqKSk7
Cj4gKyAgQ09NUElMRV9USU1FX0FTU0VSVCAoc2l6ZW9mIChzaXplX3QpID09IHNpemVvZiAodW5z
aWduZWQpCj4gKwkJICAgICAgIHx8IHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVk
IGxvbmcpCj4gKwkJICAgICAgIHx8IHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVk
IGxvbmcgbG9uZykpOwo+Cj4gICAgZm10ID0gZm10MDsKPiAgICB3aGlsZSAoKGMgPSAqZm10Kysp
ICE9IDApCj4gQEAgLTc3MywxMSArNzc3LDE3IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25z
dCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4gIAlmbXQrKzsKPgo+ICAg
ICAgICBjID0gKmZtdCsrOwo+ICsgICAgICBpZiAoYyA9PSAneicpCj4gKwl7Cj4gKwkgIGMgPSAq
Zm10Kys7Cj4gKwkgIGdvdG8gZG9fY291bnQ7Cj4gKwl9Cj4gICAgICAgIGlmIChjID09ICdsJykK
PiAgCWMgPSAqZm10Kys7Cj4gICAgICAgIGlmIChjID09ICdsJykKPiAgCWMgPSAqZm10Kys7Cj4K
PiArIGRvX2NvdW50Ogo+ICAgICAgICBzd2l0Y2ggKGMpCj4gIAl7Cj4gIAljYXNlICdwJzoKPiBA
QCAtODc0LDYgKzg4NCwxNCBAQCBwYXJzZV9wcmludGZfYXJnX2ZtdCAoY29uc3QgY2hhciAqZm10
MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAo+ICAJICBjb250aW51ZTsKPiAgCX0KPgo+ICsg
ICAgICBpZiAoYyA9PSAneicpCj4gKwl7Cj4gKwkgIGMgPSAqZm10Kys7Cj4gKwkgIGlmIChzaXpl
b2YgKHNpemVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nKSkKClRoaXMuLi4KCj4gKwkgICAg
bG9uZ2ZtdCA9IDE7Cj4gKwkgIGVsc2UgaWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVu
c2lnbmVkIGxvbmcgbG9uZykpCgouLi4gYW5kIHRoaXMgc2hvdWxkIGJlIGJ1aWxkIHRpbWUgY2hl
Y2suLi4KCj4gKwkgICAgbG9uZ2ZtdCA9IDI7Cj4gKwl9CgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
