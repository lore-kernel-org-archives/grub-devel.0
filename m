Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4CBA8C369AE
	for <grub-devel@archiver.kernel.org>; Fri, 11 Apr 2025 14:39:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u3FX8-0003qx-MS; Fri, 11 Apr 2025 10:39:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u3FX5-0003mx-UG
 for grub-devel@gnu.org; Fri, 11 Apr 2025 10:39:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u3FX4-0001z5-Bm
 for grub-devel@gnu.org; Fri, 11 Apr 2025 10:39:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46598 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2268418AblDKOi5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Apr 2025 16:38:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Apr 2025 16:38:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] ia64: Disable optimizations using floating-point
 arithmetics
Message-ID: <20250411143853.vohu7pnt2gbuhqe5@tomti.i.net-space.pl>
References: <20250410104545.3758686-1-phcoder@gmail.com>
 <20250410153239.nvdjv2dmz6yjh2zf@tomti.i.net-space.pl>
 <CAEaD8JPagk1MNvC=ZZ8toPhBY5UZzf2wTkQdRCBAhpzi5XQJ4g@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JPagk1MNvC=ZZ8toPhBY5UZzf2wTkQdRCBAhpzi5XQJ4g@mail.gmail.com>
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

T24gVGh1LCBBcHIgMTAsIDIwMjUgYXQgMDY6MzQ6MjZQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gUmVnYXJkcwo+IFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCj4KPiBMZSBqZXUuIDEwIGF2ci4gMjAyNSwgMTg6MzIsIERhbmllbCBLaXBlciA8ZGtp
cGVyQG5ldC1zcGFjZS5wbD4gYSDDqWNyaXTCoDoKPiAgICAgIE9uIFRodSwgQXByIDEwLCAyMDI1
IGF0IDAxOjQ1OjM3UE0gKzAzMDAsIFZsYWRpbWlyIFNlcmJpbmVua28gd3JvdGU6Cj4gICAgICA+
IFRoZXkgZG9uJ3Qgd29yayBpbiBza2kgZW11bGF0b3IgYW5kIHdlIGRvbid0IHJlYWxseSBuZWVk
IHRoZW0KPiAgICAgID4KPiAgICAgID4gU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5r
byA8cGhjb2RlckBnbWFpbC5jb20+Cj4gICAgICA+IC0tLQo+ICAgICAgPsKgIGNvbmZpZ3VyZS5h
Y8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIHwgNCArKy0tCj4gICAgICA+wqAgZ3J1Yi1jb3JlL01h
a2VmaWxlLmNvcmUuZGVmIHwgMiArLQo+ICAgICAgPsKgIDIgZmlsZXMgY2hhbmdlZCwgMyBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+ICAgICAgPgo+ICAgICAgPiBkaWZmIC0tZ2l0IGEv
Y29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCj4gICAgICA+IGluZGV4IDI1ZjNmZjkzMi4uZWNi
OGJjNjY2IDEwMDY0NAo+ICAgICAgPiAtLS0gYS9jb25maWd1cmUuYWMKPiAgICAgID4gKysrIGIv
Y29uZmlndXJlLmFjCj4gICAgICA+IEBAIC05MzMsOSArOTMzLDkgQEAgaWYgdGVzdCB4IiRwbGF0
Zm9ybSIgIT0geGVtdSA7IHRoZW4KPiAgICAgID7CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCBbZ3J1Yl9jdl90YXJnZXRfY2Nfc29mdF9mbG9hdD0iLQo+ICAgICAgbWFyY2g9cnY2
NGltYWNfemljc3JfemlmZW5jZWkgLW1hYmk9bHA2NCJdLCBbXSkKPiAgICAgID7CoCDCoCDCoCBm
aQo+ICAgICAgPsKgIMKgIMKgIGlmIHRlc3QgIngkdGFyZ2V0X2NwdSIgPSB4aWE2NDsgdGhlbgo+
ICAgICAgPiAtwqAgwqAgwqAgwqBDRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tbm8taW5saW5lLWZs
b2F0LWRpdmlkZSAtbW5vLQo+ICAgICAgaW5saW5lLXNxcnQgLVdlcnJvciIKPiAgICAgID4gK8Kg
IMKgIMKgIMKgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbW5vLWlubGluZS1pbnQtZGl2aWRlIC1t
bm8taW5saW5lLQo+ICAgICAgZmxvYXQtZGl2aWRlIC1tbm8taW5saW5lLXNxcnQgLVdlcnJvciIK
PiAgICAgID7CoCDCoCDCoCDCoCDCoEFDX0NPTVBJTEVfSUZFTFNFKFtBQ19MQU5HX1BST0dSQU0o
W1tdXSwgW1tdXSldLAo+ICAgICAgPiAtwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
W2dydWJfY3ZfdGFyZ2V0X2NjX3NvZnRfZmxvYXQ9Ii1tbm8taW5saW5lLQo+ICAgICAgZmxvYXQt
ZGl2aWRlIC1tbm8taW5saW5lLXNxcnQiXSwgW10pCj4gICAgICA+ICvCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCBbZ3J1Yl9jdl90YXJnZXRfY2Nfc29mdF9mbG9hdD0iLW1uby1pbmxp
bmUtCj4gICAgICBpbnQtZGl2aWRlIC1tbm8taW5saW5lLWZsb2F0LWRpdmlkZSAtbW5vLWlubGlu
ZS1zcXJ0Il0sIFtdKQo+Cj4gICAgICBJIHRoaW5rIHlvdSBhcmUgZGVhbGluZyB3aXRoIGludCBp
bnN0ZWFkIG9mIGZsb2F0LiBJIHN1cHBvc2UgdGhlCj4gICAgICBzdWJqZWN0Cj4gICAgICBoYXMg
dG8gYmUgZml4ZWQuCj4gLW1pbmxpbmUtaW50LWRpdmlkZSByZXBsYWNlZCBpbnRlZ2VyIGRpdmlz
aW9ucyB3aXRoIGZsb2F0aW5nIHBvaW50IG9wZXJhdGlvbnMuCgpJdCBsb29rcyB0aGVyZSBpcyBu
byAtbWlubGluZS1pbnQtZGl2aWRlLiBUaG91Z2ggdGhlcmUgYXJlIC1taW5saW5lLWludC1kaXZp
ZGUtbWluLWxhdGVuY3kKYW5kIC1taW5saW5lLWludC1kaXZpZGUtbWF4LXRocm91Z2hwdXQuCgo+
IFNvIGl0IGRvZXMgdXNlIGZvciBhcml0aG1ldGljIGRlc3BpdGUgaXRzIG5hbWUKClNvLCBJIHRo
aW5rIGl0IHNob3VsZCBiZSBiZXR0ZXIgZXhwbGFpbmVkIGluIHRoZSBjb21taXQgbWVzc2FnZS4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
