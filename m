Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 82F7DCAC5A5
	for <grub-devel@archiver.kernel.org>; Wed, 24 Sep 2025 19:14:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1UmL-00078X-Dg; Wed, 24 Sep 2025 15:03:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1Ukk-0006Tl-Ud
 for grub-devel@gnu.org; Wed, 24 Sep 2025 15:02:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1Uim-00073P-CT
 for grub-devel@gnu.org; Wed, 24 Sep 2025 15:02:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34794 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2273266AblIXS7o (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 24 Sep 2025 20:59:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 24 Sep 2025 20:59:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH v12 12/22] appended signatures: Introducing key
 management environment variable
Message-ID: <20250924185943.c3li6xkzmgkj7qdh@tomti.i.net-space.pl>
References: <20250922092814.39630-1-sudhakar@linux.ibm.com>
 <20250922092814.39630-13-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250922092814.39630-13-sudhakar@linux.ibm.com>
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

T24gTW9uLCBTZXAgMjIsIDIwMjUgYXQgMDI6NTc6NTNQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEludHJvZHVjaW5nIHRoZSBhcHBlbmRlZCBzaWduYXR1cmUga2V5IG1hbmFn
ZW1lbnQgZW52aXJvbm1lbnQgdmFyaWFibGUuCj4gSXQgaXMgYXV0b21hdGljYWxseSBzZXQgdG8g
ZWl0aGVyICJzdGF0aWMiIG9yICJkeW5hbWljIiBiYXNlZCBvbiB0aGUKPiBQbGF0Zm9ybSBLZXlT
dG9yZS4KPgo+ICJzdGF0aWMiOiBFbmZvcmNlIHN0YXRpYyBrZXkgbWFuYWdlbWVudCBzaWduYXR1
cmUgdmVyaWZpY2F0aW9uLgo+ICAgICAgICAgICBUaGlzIGlzIHRoZSBkZWZhdWx0LiBXaGVuIHRo
ZSBHUlVCIGlzIGxvY2tlZCBkb3duLAo+ICAgICAgICAgICB1c2VyIGNhbm5vdCBjaGFuZ2UgdGhl
IHZhbHVlIGJ5IHNldHRpbmcgdGhlIGFwcGVuZGVkc2lnX2tleV9tZ210Cj4gICAgICAgICAgIHZh
cmlhYmxlIGJhY2sgdG8gImR5bmFtaWMiLgo+Cj4gImR5bmFtaWMiOiBFbmZvcmNlIGR5bmFtaWMg
a2V5IG1hbmFnZW1lbnQgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbi4KPiAgICAgICAgICAgIFdoZW4g
dGhlIEdSVUIgaXMgbG9ja2VkIGRvd24sIHVzZXIgY2Fubm90IGNoYW5nZSB0aGUgdmFsdWUKPiAg
ICAgICAgICAgIGJ5IHNldHRpbmcgdGhlIGFwcGVuZGVkc2lnX2tleV9tZ210IHZhcmlhYmxlIGJh
Y2sgdG8gInN0YXRpYyIuCj4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRl
ZHNpZy9hcHBlbmRlZHNpZy5jIHwgNzUgKysrKysrKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNo
YW5nZWQsIDc1IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFu
ZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRl
ZHNpZy9hcHBlbmRlZHNpZy5jCj4gaW5kZXggMjg4YjczMzlhLi4zMGQ0NTMwMDcgMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKPiArKysg
Yi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwo+IEBAIC0zMyw2
ICszMyw3IEBACj4gICNpbmNsdWRlIDxsaWJ0YXNuMS5oPgo+ICAjaW5jbHVkZSA8Z3J1Yi9lbnYu
aD4KPiAgI2luY2x1ZGUgPGdydWIvbG9ja2Rvd24uaD4KPiArI2luY2x1ZGUgPGdydWIvcG93ZXJw
Yy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oPgo+Cj4gICNpbmNsdWRlICJhcHBlbmRlZHNp
Zy5oIgo+Cj4gQEAgLTk0LDYgKzk1LDE2IEBAIHN0YXRpYyBzYl9kYXRhYmFzZV90IGRiID0gey5j
ZXJ0cyA9IE5VTEwsIC5jZXJ0X2VudHJpZXMgPSAwfTsKPiAgICovCj4gIHN0YXRpYyBib29sIGNo
ZWNrX3NpZ3MgPSBmYWxzZTsKPgo+ICsvKgo+ICsgKiBhcHBlbmRfa2V5X21nbXQ6IEtleSBNYW5h
Z2VtZW50IE1vZGVzCj4gKyAqIEZhbHNlOiBTdGF0aWMga2V5IG1hbmFnZW1lbnQgKHVzZSBidWls
dC1pbiBLZXlzKS4gVGhpcyBpcyBkZWZhdWx0Lgo+ICsgKiBUcnVlOiBEeW5hbWljIGtleSBtYW5h
Z2VtZW50ICh1c2UgUGxhdGZvcm0gS2V5U290cmUpLgo+ICsgKi8KPiArc3RhdGljIGJvb2wgYXBw
ZW5kX2tleV9tZ210ID0gZmFsc2U7Cj4gKwo+ICsvKiBQbGF0Zm9ybSBLZXlTdG9yZSBkYiBhbmQg
ZGJ4LiAqLwo+ICtzdGF0aWMgZ3J1Yl9wa3NfdCAqcGtzX2tleXN0b3JlOwo+ICsKPiAgc3RhdGlj
IGdydWJfc3NpemVfdAo+ICBwc2V1ZG9fcmVhZCAoc3RydWN0IGdydWJfZmlsZSAqZmlsZSwgY2hh
ciAqYnVmLCBncnViX3NpemVfdCBsZW4pCj4gIHsKPiBAQCAtNDc1LDYgKzQ4Niw0NiBAQCBncnVi
X2Vudl93cml0ZV9zZWMgKHN0cnVjdCBncnViX2Vudl92YXIgKnZhciBfX2F0dHJpYnV0ZV9fICgo
dW51c2VkKSksIGNvbnN0IGNoYQo+ICAgIHJldHVybiByZXQ7Cj4gIH0KPgo+ICtzdGF0aWMgY29u
c3QgY2hhciAqCj4gK2dydWJfZW52X3JlYWRfa2V5X21nbXQgKHN0cnVjdCBncnViX2Vudl92YXIg
KnZhciBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gKyAgICAgICAgICAgICAgICAgICAgICAg
IGNvbnN0IGNoYXIgKnZhbCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCj4gK3sKPiArICBpZiAo
YXBwZW5kX2tleV9tZ210ID09IHRydWUpCj4gKyAgICByZXR1cm4gImR5bmFtaWMiOwo+ICsKPiAr
ICByZXR1cm4gInN0YXRpYyI7Cj4gK30KPiArCj4gK3N0YXRpYyBjaGFyICoKPiArZ3J1Yl9lbnZf
d3JpdGVfa2V5X21nbXQgKHN0cnVjdCBncnViX2Vudl92YXIgKnZhciBfX2F0dHJpYnV0ZV9fICgo
dW51c2VkKSksIGNvbnN0IGNoYXIgKnZhbCkKPiArewo+ICsgIGNoYXIgKnJldDsKPiArCj4gKyAg
LyoKPiArICAgKiBEbyBub3QgYWxsb3cgdGhlIHZhbHVlIHRvIGJlIGNoYW5nZWQgaWYgc2lnbmF0
dXJlIHZlcmlmaWNhdGlvbiBpcwo+ICsgICAqIChjaGVja19zaWdzIGlzIHNldCB0byBlbmZvcmNl
KSBlbmFibGVkIGFuZCBHUlVCIGlzIGxvY2tlZCBkb3duLgoKcy8oY2hlY2tfc2lncyBpcyBzZXQg
dG8gZW5mb3JjZSkgZW5hYmxlZC9lbmFibGVkIChjaGVja19zaWdzIGlzIHNldCB0byB0cnVlKS8K
Cj4gKyAgICovCj4gKyAgaWYgKGNoZWNrX3NpZ3MgPT0gdHJ1ZSAmJiBncnViX2lzX2xvY2tkb3du
ICgpID09IEdSVUJfTE9DS0RPV05fRU5BQkxFRCkKPiArICAgIHsKPiArICAgICAgcmV0ID0gZ3J1
Yl9zdHJkdXAgKGdydWJfZW52X3JlYWRfa2V5X21nbXQgKE5VTEwsIE5VTEwpKTsKPiArICAgICAg
aWYgKHJldCA9PSBOVUxMKQo+ICsgICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9N
RU1PUlksICJvdXQgb2YgbWVtb3J5Iik7Cj4gKwo+ICsgICAgICByZXR1cm4gcmV0Owo+ICsgICAg
fQo+ICsKPiArICBpZiAoKCp2YWwgPT0gJzEnKSB8fCAoKnZhbCA9PSAnZCcpKQo+ICsgICAgYXBw
ZW5kX2tleV9tZ210ID0gdHJ1ZTsKPiArICBlbHNlIGlmICgoKnZhbCA9PSAnMCcpIHx8ICgqdmFs
ID09ICdzJykpCj4gKyAgICBhcHBlbmRfa2V5X21nbXQgPSBmYWxzZTsKCkkgd291bGQgYmUgY29u
c2lzdGVudCBhbmQgZXhwZWN0ICJkeW5hbWljIiBvciAic3RhdGljIiBvbmx5LgoKQW5kIEkgaG9w
ZSB0aGVzZSB2YWx1ZXMgYXJlIGRvY3VtZW50ZWQgaW4gdGhlIEdSVUIgZG9jcy4KCj4gKyAgcmV0
ID0gZ3J1Yl9zdHJkdXAgKGdydWJfZW52X3JlYWRfa2V5X21nbXQgKE5VTEwsIE5VTEwpKTsKPiAr
ICBpZiAocmV0ID09IE5VTEwpCj4gKyAgICBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVN
T1JZLCAib3V0IG9mIG1lbW9yeSIpOwo+ICsKPiArICByZXR1cm4gcmV0Owo+ICt9CgpPdGhlcndp
c2UgTEdUTS4uLgoKSWYgeW91IGZpeCB0aGVzZSB0d28gbWlub3IgaXNzdWVzIHlvdSBjYW4gYWRk
IG15IFJCIHRvIHRoaXMgcGF0Y2guCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
