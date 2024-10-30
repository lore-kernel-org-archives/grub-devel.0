Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85CF7D6B6A6
	for <grub-devel@archiver.kernel.org>; Wed, 30 Oct 2024 16:13:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6BJY-0001mw-Qv; Wed, 30 Oct 2024 12:12:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6BJX-0001mX-3U
 for grub-devel@gnu.org; Wed, 30 Oct 2024 12:12:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6BJU-0001qb-MQ
 for grub-devel@gnu.org; Wed, 30 Oct 2024 12:12:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53398 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2243397AbkJ3QMt (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Oct 2024 17:12:49 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Oct 2024 17:12:48 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, lsandova@redhat.com
Subject: Re: [PATCH] kern/main: Fix cmdpath in root directory
Message-ID: <20241030161248.dw7x6i3qsy6pgxzc@tomti.i.net-space.pl>
References: <20241029075718.377757-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241029075718.377757-1-mchang@suse.com>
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

QWRkaW5nIExlby4uLgoKT24gVHVlLCBPY3QgMjksIDIwMjQgYXQgMDM6NTc6MThQTSArMDgwMCwg
TWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGUgImNtZHBhdGgiIGVudmly
b25tZW50IHZhcmlhYmxlIGlzIHNldCBhdCBzdGFydHVwIHRvIHRoZSBsb2NhdGlvbgo+IGZyb20g
d2hpY2ggdGhlIGdydWIgaW1hZ2UgaXMgbG9hZGVkLiBJdCBpbmNsdWRlcyBhIGRldmljZSBwYXJ0
IGFuZCwKPiBvcHRpb25hbGx5LCBhbiBhYnNvbHV0ZSBkaXJlY3RvcnkgbmFtZSBpZiB0aGUgZ3J1
YiBpbWFnZSBpcyBib290ZWQgYXMgYQo+IGZpbGUgaW4gYSBsb2NhbCBmaWxlLXN5c3RlbSBkaXJl
Y3RvcnksIG9yIGluIGEgcmVtb3RlIHNlcnZlciBkaXJlY3RvcnksCj4gbGlrZSBURlRQLgo+Cj4g
VGhpcyBlbnRpcmUgcHJvY2VzcyByZWxpZXMgb24gZmlybXdhcmUgdG8gcHJvdmlkZSB0aGUgY29y
cmVjdCBkZXZpY2UKPiBwYXRoIG9mIHRoZSBib290ZWQgaW1hZ2UuCj4KPiBXZSBlbmNvdW50ZXJl
ZCBhbiBpc3N1ZSB3aGVuIHRoZSBpbWFnZSBpcyBib290ZWQgZnJvbSB0aGUgcm9vdAo+IGRpcmVj
dG9yeSwgd2hlcmUgdGhlIGFic29sdXRlIGRpcmVjdG9yeSBuYW1lICIvIiBpcyBkaXNjYXJkZWQu
IFRoaXMKPiBtYWtlcyBpdCB1bmNsZWFyIHdoZXRoZXIgdGhlIHJvb3QgcGF0aCB3YXMgbWlzc2lu
ZyBpbiB0aGUgZmlybXdhcmUKPiBwcm92aWRlZCBkZXZpY2UgcGF0aCBvciBpZiBpdCBpcyBzaW1w
bHkgdGhlIHJvb3QgZGlyZWN0b3J5LiBUaGlzCj4gYW1iaWd1aXR5IGNhbiBjYXVzZSBjb25mdXNp
b24gaW4gY3VzdG9tIHNjcmlwdHMsIHBvdGVudGlhbGx5IGNhdXNpbmcKPiB0aGVtIHRvIGludGVy
cHJldCBmaXJtd2FyZSBkYXRhIGluY29ycmVjdGx5IGFuZCB0cmlnZ2VyIHVuaW50ZW5kZWQKPiBm
YWxsYmFjayBtZWFzdXJlcy4KPgo+IFRoaXMgcGF0Y2ggZml4ZXMgdGhlIHByb2JsZW0gYnkgcHJv
cGVybHkgYXNzaWduaW5nIHRoZSAiZndwYXRoIiByZXR1cm5lZAo+IGJ5ICJncnViX21hY2hpbmVf
Z2V0X2Jvb3Rsb2NhdGlvbigpIiB0byAiY21kcGF0aCIuIFRoZSBmaXggaXMgYmFzZWQgb24KPiB0
aGUgZmFjdCB0aGF0IGZ3cGF0aCBpcyBOVUxMIGlmIHRoZSBmaXJtd2FyZSBkaWRu4oCZdCBwcm92
aWRlIGEgcGF0aCBwYXJ0Cj4gb3IgYW4gTlVMIGNoYXJhY3RlciwgIiIsIGlmIGl0IHJlcHJlc2Vu
dHMgdGhlIHJvb3QgZGlyZWN0b3J5LiBXaXRoIHRoaXMsCj4gaXQgYmVjb21lcyBwb3NzaWJsZSB0
byBjbGVhcmx5IGRpc3Rpbmd1aXNoOgo+Cj4gLSBjbWRwYXRoPShoZDAsMSkgLSBFaXRoZXIgdGhl
IGltYWdlIGlzIGJvb3RlZCBmcm9tIHRoZSBmaXJzdCAocmF3KQo+ICAgcGFydGl0aW9uLCBvciB0
aGUgZmlybXdhcmUgZmFpbGVkIHRvIHByb3ZpZGUgdGhlIHBhdGggcGFydC4KPiAtIGNtZHBhdGg9
KGhkMCwxKS8gLSBUaGUgaW1hZ2UgaXMgYm9vdGVkIGZyb20gdGhlIHJvb3QgZGlyZWN0b3J5IGlu
IHRoZQo+ICAgZmlyc3QgcGFydGl0aW9uLgo+Cj4gQXMgYSBzaWRlIG5vdGUsIHRoZSBmaXggaXMg
c2ltaWxhciB0byBbMV0sIGJ1dCB3aXRob3V0IHRoZSByZW5hbWluZwo+IHBhcnQuCj4KPiBbMV0g
aHR0cHM6Ly9tYWlsLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0xMC9tc2cw
MDE1NS5odG1sCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5j
b20+Cj4gLS0tCj4gIGdydWItY29yZS9rZXJuL21haW4uYyB8IDYgKysrKystCj4gIDEgZmlsZSBj
aGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9tYWluLmMgYi9ncnViLWNvcmUva2Vybi9tYWluLmMKPiBpbmRleCBkMjk0
OTRkNTQuLjY2NDUxNzNjMSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9tYWluLmMKPiAr
KysgYi9ncnViLWNvcmUva2Vybi9tYWluLmMKPiBAQCAtMTM2LDcgKzEzNiwxMSBAQCBncnViX3Nl
dF9wcmVmaXhfYW5kX3Jvb3QgKHZvaWQpCj4gICAgICB7Cj4gICAgICAgIGNoYXIgKmNtZHBhdGg7
Cj4KPiAtICAgICAgY21kcGF0aCA9IGdydWJfeGFzcHJpbnRmICgiKCVzKSVzIiwgZndkZXZpY2Us
IGZ3cGF0aCA/IDogIiIpOwo+ICsgICAgICBpZiAoZndwYXRoICYmICpmd3BhdGggPT0gJ1wwJykK
PiArCWNtZHBhdGggPSBncnViX3hhc3ByaW50ZiAoIiglcykvIiwgZndkZXZpY2UpOwo+ICsgICAg
ICBlbHNlCj4gKwljbWRwYXRoID0gZ3J1Yl94YXNwcmludGYgKCIoJXMpJXMiLCBmd2RldmljZSwg
ZndwYXRoID8gOiAiIik7CgpXb3VsZCBub3QgdGhpcyBiZWxvdyB3b3JrPwoKICBjbWRwYXRoID0g
Z3J1Yl94YXNwcmludGYgKCIoJXMpJXMiLCBmd2RldmljZSwgKGZ3cGF0aCA9PSBOVUxMIHx8ICpm
d3BhdGggPT0gJ1wwJykgPyAiLyIgOiBmd3BhdGgpOwoKQW5kIGlmIHllcyBkb2VzIHRoaXMgKGNv
bXBsZXRlbHkpIHJlcGxhY2UgdGhlIHBhdGNoIG1lbnRpb25lZCBieSB5b3UgYWJvdmU/CgpMYXN0
IGJ1dCBub3QgbGVhc3QsIHBsZWFzZSBuZXh0IHRpbWUgQ0Mgb3JpZ2luYWwgYXV0aG9yIG9mIHRo
ZSBwYXRjaCB5b3UKYXJlIHJlZmVycmluZyB0by4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
