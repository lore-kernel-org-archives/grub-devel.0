Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D25FBCFC50C
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 04:43:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMcqa-0005TQ-Kf; Fri, 21 Nov 2025 20:55:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vMbmb-0001Gu-IE
 for grub-devel@gnu.org; Fri, 21 Nov 2025 19:47:24 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vMbmR-00082a-86
 for grub-devel@gnu.org; Fri, 21 Nov 2025 19:47:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43342 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281420AblKUSkX (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 21 Nov 2025 19:40:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 21 Nov 2025 19:40:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Radoslav Kolev <radoslav.kolev@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 5/5] blsuki: error out if unexpected arguments are supplied
Message-ID: <20251121184021.staglgtmuydh6ghs@tomti.i.net-space.pl>
References: <20251121095052.3585756-1-radoslav.kolev@suse.com>
 <20251121095052.3585756-6-radoslav.kolev@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251121095052.3585756-6-radoslav.kolev@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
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

T24gRnJpLCBOb3YgMjEsIDIwMjUgYXQgMTE6NTA6NTJBTSArMDIwMCwgUmFkb3NsYXYgS29sZXYg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gVGhpcyBjYW4gYmUgZXNwZWNpYWxseSBoZWxwZnVsLCBh
cyB0aGUgRmVkb3JhIHZlcnNpb24gb2YgdGhlIGJsc2NmZwo+IGFjdHVhbGx5IG1hZGUgdXNlIG9m
IGFyZ3VtZW50cy4gSW4gY2FzZSBvZiBvbGQgY29uZmlncy9zY3JpcHRzIHRoZQo+IG5ldyBpbXBs
ZW1lbnRhdGlvbiB3aWxsIG5vdyBlcnJvciBvdXQgaW5zdGVhZCBvZiBmYWxsaW5nIGJhY2sgdG8K
PiBkZWZhdWx0cyBzaWxlbnRseS4KPgo+IFNpZ25lZC1vZmYtYnk6IFJhZG9zbGF2IEtvbGV2IDxy
YWRvc2xhdi5rb2xldkBzdXNlLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3Vr
aS5jIHwgMTIgKysrKysrKy0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyks
IDUgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3Vr
aS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gaW5kZXggMGZkNDQ1OGU2Li45OTEx
YmNiZTggMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gQEAgLTE0MDksNyArMTQwOSw3IEBAIGJsc3Vr
aV9jcmVhdGVfZW50cmllcyAoYm9vbCBzaG93X2RlZmF1bHQsIGJvb2wgc2hvd19ub25fZGVmYXVs
dCwgY2hhciAqZW50cnlfaWQsCj4gIH0KPgo+ICBzdGF0aWMgZ3J1Yl9lcnJfdAo+IC1ibHN1a2lf
Y21kIChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgZW51bSBibHN1a2lfY21kX3R5cGUgY21k
X3R5cGUpCj4gK2Jsc3VraV9jbWQgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJn
YywgZW51bSBibHN1a2lfY21kX3R5cGUgY21kX3R5cGUpCj4gIHsKPiAgICBncnViX2Vycl90IGVy
cjsKPiAgICBzdHJ1Y3QgZ3J1Yl9hcmdfbGlzdCAqc3RhdGUgPSBjdHh0LT5zdGF0ZTsKPiBAQCAt
MTQyMCw2ICsxNDIwLDggQEAgYmxzdWtpX2NtZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQs
IGVudW0gYmxzdWtpX2NtZF90eXBlIGNtZF90eXBlKQo+ICAgIGJvb2wgc2hvd19ub25fZGVmYXVs
dCA9IGZhbHNlOwo+ICAgIGJvb2wgYWxsID0gdHJ1ZTsKPiAgICBlbnRyaWVzID0gTlVMTDsKPiAr
ICBpZiAoYXJnYyAhPSAwKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9B
UkdVTUVOVCwgTl8oIm5vIGFyZ3VtZW50cyBleHBlY3RlZCwgc2VlIC0taGVscCIpKTsKClBsZWFz
ZSBjaGVjayB0aGlzIGluIHRoZSBjYWxsZXIgaW5zdGVhZCBvZiBjYWxsZWUuCgpPdGhlciBwYXRj
aGVzIExHVE0uIFRob3VnaCBJIHRoaW5rIHBhdGNoICMxIHNob3VsZCBoYXZlIGF0IGxlYXN0IG9u
ZQpzZW50ZW5jZSBvZiBleHBsYW5hdGlvbiB3aGF0IGhhcyB0byBiZSBmaXhlZC4gT3RoZXJ3aXNl
IGl0IGlzIG5vdApvYnZpb3VzIGF0IGZpcnN0IHNpZ2h0IHdoYXQgaXMgZ29pbmcgb24gdGhlcmUu
Li4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
