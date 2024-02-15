Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 32A27C48BC4
	for <grub-devel@archiver.kernel.org>; Thu, 15 Feb 2024 13:52:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rac9D-0002rz-6N; Thu, 15 Feb 2024 08:51:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rac9B-0002pb-1N
 for grub-devel@gnu.org; Thu, 15 Feb 2024 08:51:29 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rac97-0001ye-Ti
 for grub-devel@gnu.org; Thu, 15 Feb 2024 08:51:27 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47156 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2212761AbkBONvU (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 15 Feb 2024 14:51:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 15 Feb 2024 14:51:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Jon DeVree <nuxi@vault24.org>, mlewando@redhat.com,
 nfrayer@redhat.com, phcoder@gmail.com, sebastian@breakpoint.cc
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] fs/xfs: Handle non-continuous data blocks in directory
 extents
Message-ID: <20240215135118.7tnaqehjvydtudss@tomti.i.net-space.pl>
References: <20240211153457.31786-2-nuxi@vault24.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240211153457.31786-2-nuxi@vault24.org>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

QWRkaW5nIE1hcnRhLCBOaWNvbGFzLCBTZWJhc3RpYW4gYW5kIFZsYWRpbWlyLi4uCgpKb24sIHRo
YW5rIHlvdSBmb3IgdGhlIHBhdGNoIQoKTWFydGEsIE5pY29sYXMgYW5kIFNlYmFzdGlhbiwgbWF5
IEkgYXNrIHlvdSB0byBydW4gdGVzdHMgd2l0aCB0aGlzIGZpeD8KCkRhbmllbAoKT24gU3VuLCBG
ZWIgMTEsIDIwMjQgYXQgMTA6MzQ6NThBTSAtMDUwMCwgSm9uIERlVnJlZSB3cm90ZToKPiBUaGUg
ZGlyZWN0b3J5IGV4dGVudCBsaXN0IGRvZXMgbm90IGhhdmUgdG8gYmUgYSBjb250aW51b3VzIGxp
c3Qgb2YgZGF0YQo+IGJsb2Nrcy4gV2hlbiBHUlVCIHRyaWVzIHRvIHJlYWQgYSBub24tZXhpc3Rh
bnQgbWVtYmVyIG9mIHRoZSBsaXN0LAo+IGdydWJfeGZzX3JlYWRfZmlsZSgpIHdpbGwgcmV0dXJu
IGEgYmxvY2sgb2YgemVybydlZCBtZW1vcnkuIENoZWNraW5nIGZvcgo+IGEgemVybydlZCBtYWdp
YyBudW1iZXIgaXMgc3VmZmljaWVudCB0byBza2lwIHRoaXMgbm9uLWV4aXN0YW50IGRhdGEKPiBi
bG9jay4KPgo+IFByaW9yIHRvIGNvbW1pdCAwNzMxOGVlN2UgdGhpcyB3YXMgaGFuZGxlZCBhcyBh
IHN1YnRsZSBzaWRlIGVmZmVjdCBvZgo+IHJlYWRpbmcgdGhlIChub24tZXhpc3RhbnQpIHRhaWwg
ZGF0YSBzdHJ1Y3R1cmUuIFNpbmNlIHRoZSBibG9jayB3YXMKPiB6ZXJvJ2VkIHRoZSBjb21wdXRh
dGlvbiBvZiB0aGUgbnVtYmVyIG9mIGRpcmVjdG9yeSBlbnRyaWVzIGluIHRoZSBibG9jawo+IHdv
dWxkIHJldHVybiAwIGFzIHdlbGwuCj4KPiBGaXhlczogMDczMThlZTdlIChmcy94ZnM6IEZpeCBY
RlMgZGlyZWN0b3J5IGV4dGVudCBwYXJzaW5nKQo+IEZpeGVzOiBodHRwczovL2J1Z3ppbGxhLnJl
ZGhhdC5jb20vc2hvd19idWcuY2dpP2lkPTIyNTQzNzAKPiBTaWduZWQtb2ZmLWJ5OiBKb24gRGVW
cmVlIDxudXhpQHZhdWx0MjQub3JnPgo+IC0tLQo+ICBncnViLWNvcmUvZnMveGZzLmMgfCAxMCAr
KysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCj4gaW5kZXggYmMy
MjI0ZGJiLi5hNmNjZTljZmUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jCj4gKysr
IGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCj4gQEAgLTkwMiw2ICs5MDIsNyBAQCBncnViX3hmc19pdGVy
YXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKPiAgCQkJCQlncnViX3hmc19maXJzdF9k
ZShkaXItPmRhdGEsIGRpcmJsb2NrKTsKPiAgCSAgICBpbnQgZW50cmllcyA9IC0xOwo+ICAJICAg
IGNoYXIgKmVuZCA9IGRpcmJsb2NrICsgZGlyYmxrX3NpemU7Cj4gKwkgICAgZ3J1Yl91aW50MzJf
dCBtYWdpYzsKPgo+ICAJICAgIG51bXJlYWQgPSBncnViX3hmc19yZWFkX2ZpbGUgKGRpciwgMCwg
MCwKPiAgCQkJCQkgIGJsayA8PCBkaXJibGtfbG9nMiwKPiBAQCAtOTEyLDYgKzkxMywxNSBAQCBn
cnViX3hmc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKPiAgCSAgICAgICAg
cmV0dXJuIDA7Cj4gIAkgICAgICB9Cj4KPiArCSAgICAvKgo+ICsJICAgICAqIElmIHRoaXMgZGF0
YSBibG9jayBpc24ndCBhY3R1YWxseSBwYXJ0IG9mIHRoZSBleHRlbnQgbGlzdCB0aGVuCj4gKwkg
ICAgICogZ3J1Yl94ZnNfcmVhZF9maWxlKCkgcmV0dXJucyBhIGJsb2NrIG9mIHplcm9zLiBTbyBp
ZiB0aGUgbWFnaWMgbnVtYmVyCj4gKwkgICAgICogZmllbGQgaXMgYWxsIHplcm9zIHRoZW4gdGhp
cyBibG9jayBzaG91bGQgYmUgc2tpcHBlZC4KPiArCSAgICAgKi8KPiArCSAgICBtYWdpYyA9ICoo
Z3J1Yl91aW50MzJfdCAqKWRpcmJsb2NrOwo+ICsJICAgIGlmICghbWFnaWMpCj4gKwkgICAgICBj
b250aW51ZTsKPiArCj4gIAkgICAgLyoKPiAgCSAgICAgKiBMZWFmIGFuZCB0YWlsIGluZm9ybWF0
aW9uIGFyZSBvbmx5IGluIHRoZSBkYXRhIGJsb2NrIGlmIHRoZSBudW1iZXIKPiAgCSAgICAgKiBv
ZiBleHRlbnRzIGlzIDEuCj4gLS0KPiAyLjQzLjAKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
