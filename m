Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07CECECD6D0
	for <grub-devel@archiver.kernel.org>; Wed, 11 Feb 2026 17:49:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqELJ-0002zq-Vc; Wed, 11 Feb 2026 12:49:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vqELI-0002zf-Cf
 for grub-devel@gnu.org; Wed, 11 Feb 2026 12:49:36 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vqELG-00069v-Ja
 for grub-devel@gnu.org; Wed, 11 Feb 2026 12:49:36 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51600 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2284331AbmBKRt3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 11 Feb 2026 18:49:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 11 Feb 2026 18:49:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org, floppym@gentoo.org
Subject: Re: [PATCH v2 0/8] Improve ld.lld-21+ compatibility when building
 i386-pc target
Message-ID: <20260211174927.aovid47otvkxnhec@tomti.i.net-space.pl>
References: <cover.1770683931.git.nvinson234@gmail.com>
 <20260210154741.6zzavjzf3pr3qw2h@tomti.i.net-space.pl>
 <5d473776-e5dc-402e-8038-e395ae42821a@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5d473776-e5dc-402e-8038-e395ae42821a@gmail.com>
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

T24gVHVlLCBGZWIgMTAsIDIwMjYgYXQgMDY6Mjc6NDlQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IE9uIDIvMTAvMjYgMTA6NDcsIERhbmllbCBLaXBlciB3cm90ZToKPiA+IE9uIE1v
biwgRmViIDA5LCAyMDI2IGF0IDA3OjQzOjI4UE0gLTA1MDAsIE5pY2hvbGFzIFZpbnNvbiB3cm90
ZToKPiA+ID4gU3RhcnRpbmcgd2l0aCBsZC5sbHZtLTIxLCBhbnkgYXR0ZW1wdCBjcmVhdGUgYSBu
b24tcmVsb2NhdGFibGUgYmluYXJ5IGFuZCBzZXQKPiA+ID4gb25lIG1vcmUgc2VjdG9uIGFkZHJl
c3NlcyBiZWxvdyAweDQwMDAwMCByZXN1bHRzIGluIGEgbGlua2VyIGVycm9yLiBGdXJ0aGVybW9y
ZSwKPiA+ID4gdGhlIGRpZmZlcmVuY2VzIGJldHdlZW4gbGQuYmZkIGFuZCBsZC5sbGQgbWFkZSBm
aW5kaW5nIGEgcHJvcGVyIHNldCBvZgo+ID4gPiBjb21tYW5kLWxpbmUgZmxhZ3MgdGh0IHdvcmtl
ZCB3aXRoIGJvdGggbGlua2VycyBhbmQgYnlwYXNzIHRoZSBpbWFnZSBiYXNlCj4gPiA+IGFkZHJl
c3MgcmVzdHJpY3Rpb24gZGlmZmljdWx0LiBUaGVyZWZvcmUsIHRoZSBhcHByb2FjaCBvZiB1c2lu
ZyBhIGN1c3RvbSBsaW5rZXIKPiA+ID4gc2NyaXB0IHdhcyBhZG9wdGVkIHRvIHNvbHZlIHRoZSBp
c3N1ZS4KPiA+ID4KPiA+ID4gVGhpcyBhcHByb2FjaCB3YXMgdGVzdGVkIHVzaW5nOgo+ID4gPgo+
ID4gPiAuLi9jb25maWd1cmUgQ0M9Y2xhbmcgQ1hYPWNsYW5nKysgTERGTEFHUz0iLWZ1c2UtbGQ9
bGxkIiBUQVJHRVRfTERGTEFHUz0iLWZ1c2UtbGQ9bGxkIiAtLXdpdGgtcGxhdGZvcm09cGMKPiA+
ID4gLi4vY29uZmlndXJlIENDPWNsYW5nIENYWD1jbGFuZysrIC0td2l0aC1wbGF0Zm9ybT1wYyAo
Ym90aCB3aXRoIGxkLmxsZCBhcyB0aGUgZGVmYXVsdCBhbmQgbGQuYmZkIGFzIHRoZSBkZWZhdWx0
KQo+ID4gPiAuLi9jb25maWd1cmUgQ0M9Z2NjIENYWD1nKysgLS13aXRoLXBsYXRmb3JtPXBjCj4g
PiA+Cj4gPiA+IGFuZCBhIFZNIHdhcyB1c2VkIGZvciB0ZXN0aW5nLiBUbyBidWlsZCB0aGUgZGlz
ayBpbWFnZXMgdGhlIFZNIHdhcyBib290ZWQgd2l0aCwKPiA+ID4gdGhlIGZvbGxvd2luZyBzY3Jp
cHRzIHdlcmUgdXNlZDoKPiA+Cj4gPiBbLi4uXQo+ID4KPiA+ID4gSW4gYWxsIGNhc2VzLCB0aGUg
Vk0gc3VjY2Vzc2Z1bGx5IGJvb3RlZCB0byB0aGUgc3RhbmRhcmQgR1JVQiBwcm9tcHQuCj4gPiA+
Cj4gPiA+IE5pY2hvbGFzIFZpbnNvbiAoOCk6Cj4gPiA+ICAgIGkzODYvcGMvaW50Lmg6IGNvbmRp
dGlvbmFsbHkgYXBwbHkgcmVncGFybSBhdHRyLgo+ID4gPiAgICBncnViLWNvcmU6IFVwZGF0ZSBr
ZXJuZWwgaW1hZ2UgZ2VuZXJhdGlvbgo+ID4gPiAgICBpMzg2LWN5Z3dpbi1pbWctbGQuc2MgLT4g
aTM4Ni1jeWd3aW4taW1nLmxkcwo+ID4gPiAgICBSZXZlcnQgImNvbmZpZ3VyZTogUHJpbnQgYSBt
b3JlIGhlbHBmdWwgZXJyb3IgaWYgYXV0b2NvbmYtYXJjaGl2ZSBpcwo+ID4gPiAgICAgIG5vdCBp
bnN0YWxsZWQiCj4gPiA+ICAgIFJldmVydCAiY29uZmlndXJlOiBDaGVjayBsaW5rZXIgZm9yIC0t
aW1hZ2UtYmFzZSBzdXBwb3J0Igo+ID4gPiAgICBSZXZlcnQgIklOU1RBTEw6IEFkZCBub3RlIHRo
YXQgdGhlIEdOVSBBdXRvY29uZiBBcmNoaXZlIG1heSBiZSBuZWVkZWQiCj4gPiA+ICAgIGNvbmZp
Z3VyZTogZHJvcCAtVHRleHQgY2hlY2tzIGZvciBpMzg2LXBjCj4gPgo+ID4gRm9yIGFsbCB0aGVz
ZSBwYXRjaGVzIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPi4uLgo+ID4KPiA+ID4gICAgQzIzIGZpeGVzOiBmaXggc3RyY2hyKCkgYW5kIHN0cnJjaHIo
KSBoYW5kbGluZwo+ID4KPiA+IEl0IHNlZW1zIHRvIG1lIHRoYXQgdGhpcyBwYXRjaCBkb2VzIG1v
cmUgdGhhbiBjb21taXQgbWVzc2FnZSBzYXlzLgo+ID4gSSB0aGluayBpdCBoYXMgdG8gYmUgc3Bs
aXQgaW50byBtb3JlIHBhcnRzIG9yIGNvbW1pdCBtZXNzYWdlIGhhcyB0byBiZQo+ID4gaW1wcm92
ZWQuCj4KPiBJIGFkbWl0IHRoZSBtZXNzYWdlIGlzIGEgYml0IHRlcnNlLCBidXQgSSBrZXB0IHRo
ZSBjaGFuZ2VzIHRvIGEgbWluaW11bS4gSQo+IGRpZCwgaG93ZXZlciwgZm9yZ2V0IHRvIG1lbnRp
b24gc3Ryc3RyKCkuCgpJZiB5b3UgbWVudGlvbiBzdHJzdHIoKSBJIGFtIE9LIHdpdGggaXQuLi4K
Cj4gUHV0IHNpbXBseSwgd2l0aCBDMjMsIGlmIHRoZSBmaXJzdCBhcmd1bWVudCB0byBzdHJzdHIo
KSwgc3RyY2hyKCksIG9yCj4gc3RycmNoYXIoKSBpcyBhIGNvbnN0IGNoYXIgKiwgdGhlIHJlc3Vs
dCBpcyBhIGNvbnN0IGNoYXIgKi4gQzIzIGFsc28gbWFkZQo+IHRoaXMgY2hhbmdlIHRvIGFib3V0
IDkgb3Igc28gb3RoZXIgZnVuY3Rpb25zLgo+Cj4gQXMgYSByZXN1bHQsIG1vc3Qgb2YgdGhlIGNo
YW5nZXMgd2VyZSBqdXN0IGNoYW5naW5nIGEgdmFyaWFibGUgZnJvbSAnY2hhciAqJwo+IHRvICdj
b25zdCBjaGFyIConLgo+Cj4gVGhlIGNoYW5nZXMgZm9yIG9mcGF0aC5jIGFyZSBhIGJpdCBtb3Jl
IGludm9sdmVkIGJlY2F1c2UgdGhlIG9yaWdpbmFsIGNvZGUKPiB3b3VsZCBtb2RpZnkgdGhlIHN0
cmluZyAnZWQnIHBvaW50ZWQgdG8uIFdpdGggQzIzLCBlZCBuZWVkcyB0byBiZSBhICdjb25zdAo+
IGNoYXIgKicgYmVjYXVzZSBzeXNmc19wYXRoIGlzIGEgJ2NvbnN0IGNoYXIgKicuIFRoaXMgYWxz
byBtZWFucyB0aGF0IHRoZQo+IGxpbmUgIipxID0gJ1wwJyIgaXMgbm8gbG9uZ2VyIHZhbGlkIGJl
Y2F1c2UgeW91IGNhbm5vdCBzYWZlbHkgbW9kaWZ5IGEgY29uc3QKPiBjaGFyIHN0cmluZy4KPgo+
IEkgc2F3IHR3byBvcHRpb25zIHRvIGZpeCB0aGlzLCB0aGUgZmlyc3Qgd2FzIHRvIG1vZGlmeSB0
aGUgbGluZSB0byBiZSBxID0KPiBzdHJuZHVwKC4uLik7LCBhZGQgdGhlIHJlcXVpc2l0ZSBlcnJv
ciBjaGVja2luZywgYW5kIHRoZW4gbWFrZSBzdXJlIHRvIGZyZWUKPiBxIGp1c3QgYmVmb3JlIGV2
ZXJ5IHN1YnNlcXVlbnQgcmV0dXJuLiBUaGUgc2Vjb25kIG9wdGlvbiwgaXMgd2hhdCBJIGRpZCwK
PiBmaW5kIHRoZSBkaWZmZXJlbmNlIGJldHdlZW4gcSBhbmQgZWQsIHNhdmUgaXQgb2ZmLCBhbmQg
dGhlbiByZXBsYWNlIHRoZQo+IHN0cmxlbihlZCkgY2FsbHMgd2l0aCB0aGF0IGRpZmZlcmVuY2Uu
Cj4KPiBJIGJlbGlldmUgdGhlIHNlY29uZCBhcHByb2FjaCBpcyB0aGUgYmV0dGVyIG9mIHRoZSB0
d28uIEl0IGRpZCBoYXZlIHRoZQo+IGFuY2lsbGFyeSBlZmZlY3Qgb2YgdXBkYXRpbmcgYSBmZXcg
c25wcmludGYoKSBjYWxscyBhbmQgdGhlIHBhdGhfc2l6ZQo+IGNhbGN1bGF0aW9uOyBob3dldmVy
LCB0aGVzZSBjaGFuZ2VzIGFyZSByZXF1aXJlZCB3aXRoIHRoaXMgYXBwcm9hY2guCgpJIGFtIE9L
IHdpdGggc2Vjb25kIGFwcHJvYWNoIGJ1dCBJIHRoaW5rIHRoaXMgY2hhbmdlIHNob3VsZCBnbyB0
bwpzZXBhcmF0ZSBwYXRjaCwgd2l0aCBhbiBleHBsYW5hdGlvbiBsaWtlIGFib3ZlLCBiZWNhdXNl
IGl0IGlzIG1vcmUKY29tcGxpY2F0ZWQgdGhhbiBqdXN0IGFkZGluZyBjb25zdC4KCj4gSWYgeW91
J2QgcHJlZmVyLCBJIGNhbiByZS1zdWJtaXQgcGF0Y2ggOCB3aXRoIHRoZXNlIGRldGFpbHMgaW4g
dGhlIGNvbW1pdAo+IG1lc3NhZ2UuIEFsdGVybmF0aXZlbHksIGlmIHlvdSB3b3VsZCBwcmVmZXIg
dGhlIHN0cm5kdXAoKSBhcHByb2FjaCwgSSB3aWxsCj4gcmVzcGluIHRoaXMgcGF0Y2ggc2VyaWVz
IHdpdGhvdXQgcGF0Y2ggOCwgYW5kIHRoZW4gc3VibWl0IGEgcmUtd29ya2VkIEMyMwo+IHBhdGNo
IGFzIGEgc2VwYXJhdGUgcmVxdWVzdC4KCkp1c3Qgc3BsaXQgcGF0Y2ggIzggYXMgSSBzdWdnZXN0
ZWQgYWJvdmUgYW5kIHJlcG9zdCBDMjMgYXMgc2VwYXJhdGUgc2VyaWVzLgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
