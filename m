Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AE27DC27C40
	for <grub-devel@archiver.kernel.org>; Thu, 24 Aug 2023 14:54:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qZBiW-0006vv-E6; Thu, 24 Aug 2023 10:53:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qZBiT-0006vV-Lv
 for grub-devel@gnu.org; Thu, 24 Aug 2023 10:53:45 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qZBiQ-0004hH-OI
 for grub-devel@gnu.org; Thu, 24 Aug 2023 10:53:45 -0400
Received: from [141.14.220.45] (g45.guest.molgen.mpg.de [141.14.220.45])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 708E461E5FE01
 for <grub-devel@gnu.org>; Thu, 24 Aug 2023 16:53:28 +0200 (CEST)
Message-ID: <d47edf94-a093-45c6-96ab-614793ecb483@molgen.mpg.de>
Date: Thu, 24 Aug 2023 16:53:28 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: x86: Apply microcode updates in GRUB?
Content-Language: en-US
To: grub-devel@gnu.org
References: <ba3b2ceb-7fc7-a3f8-a4be-33d433332114@molgen.mpg.de>
 <CADWks+aXWzUjrnUXKSY8bZJi9pXYc7bAWmVU17S34o7CVZf5OQ@mail.gmail.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <CADWks+aXWzUjrnUXKSY8bZJi9pXYc7bAWmVU17S34o7CVZf5OQ@mail.gmail.com>
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx3.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RGVhciBEaW1pdHJpLAoKClRoYW5rIHlvdSBmb3IgeW91ciBhbnN3ZXIuCgpBbSAwOC4wOC4yMyB1
bSAxNzoyNSBzY2hyaWViIERpbWl0cmkgSm9obiBMZWRrb3Y6Cj4gT24gU2F0LCAyOSBKdWwgMjAy
MyBhdCAwNjo1NCwgUGF1bCBNZW56ZWwgd3JvdGU6Cgo+PiBPbiB4ODYgbWljcm9jb2RlIHVwZGF0
ZXMgb2Z0ZW4gYXJlIHJlY29tbWVuZGVkIHRvIGJlIGFwcGxpZWQgdG8gZml4Cj4+IGJ1Z3MuIEp1
c3QgcmVjZW50bHkgbmV3IG1pY3JvY29kZSB1cGRhdGVzIHdoZXJlIHB1Ymxpc2hlZCBmb3IgQU1E
IFplbiAyCj4+IHByb2Nlc3NvcnMgdG8gZml4IOKAnFplbmJsZWVk4oCdIFsxXS4KPj4KPj4gQ3Vy
cmVudGx5LCB0aGVzZSB1cGRhdGVzIGFyZSBzaGlwcGVkIGFuZCBhcHBsaWVkIGJ5IHRoZSBmaXJt
d2FyZSwgYW5kIOKAkwo+PiBtYWlubHkgZHVlIHRvIHRoZSBwcm9wcmlldGFyeSBhbmQgY2xvc2Vk
IHNvdXJjZSB4ODYgZmlybXdhcmUgZWNvc3lzdGVtCj4+IGlzIHNsb3cgdG8gc2hpcCB0aGVzZSB1
cGRhdGVzIGFuZCBmaXJtd2FyZSB1cGRhdGVzIGFyZSBjdW1iZXJzb21lIHRvCj4+IGFwcGx5IGlu
IHRoaXMgZWNvc3lzdGVtIOKAkyB0aGUgb3BlcmF0aW5nIHN5c3RlbXMgbGlrZSB0aGUgTGludXgg
a2VybmVsCj4+IFsyXSAoYnV0IEkgYmVsaWV2ZSBhbHNvIE1pY3Jvc29mdCBXaW5kb3dzKSBhbHNv
IHN1cHBvcnQgdG8gYXBwbHkgdGhlc2UKPj4gdXBkYXRlcy4KPj4KPj4gU2hvdWxkIGJvb3QgbG9h
ZGVycyBiZSBhYmxlIHRvIGFwcGx5IHRoZXNlIHVwZGF0ZXMsIHNvIHRoZXNlIGNhbiBiZQo+PiBh
cHBsaWVkIG9uIHN5c3RlbXMgZm9yIG9wZXJhdGluZyBzeXN0ZW1zIHdpdGhvdXQgc3VjaCBhIGZl
YXR1cmU/Cj4gCj4gTW9zdCBkaXN0cmlidXRpb25zIGFscmVhZHkgZG8gdGhpcyB2aWEgZWFybHkt
aW5pdHJkLiBGb3IgZXhhbXBsZSwgb24KPiBhbGwgdWJ1bnR1IHN5c3RlbXMgaWYgeW91IHVucGFj
ayBpbml0cmFtZnMgd2l0aCBgdW5ta2luaXRyYW1mc2AKPiBjb21tYW5kIHlvdSB3aWxsIG5vdGlj
ZSBlYXJseTEgYW5kIGVhcmx5MiB1bmNvbXByZXNzZWQgaW5pdHJkIHBvcnRpb25zCj4gdGhhdCBj
b250YWluIEludGVsIGFuZCBBTUQgbWljcm9jb2RlLiB0aGVzZSBhcmUgbG9hZGVkIGFuZCBhcHBs
aWVkIGJ5Cj4ga2VybmVsIGVhcmx5IG9uLCBiZWZvcmUgdW5wYWNraW5nIHRoZSByZXN0IG9mIHRo
ZSBpbml0cmQgb3IKPiBpbml0aWFsaXNpbmcgdGhlIHN5c3RlbS4KPiAKPiBTcGVjaWZpY2FsbHkg
Zm9yIFplbmJsZWVkLCBVYnVudHUgU2VjdXJpdHkgdGVhbSBoYXMgc2hpcHBlZAo+IGFtZDY0LW1p
Y3JvY29kZSBwYWNrYWdlIGF0IENSRCB0aW1lLCB3aGljaCBpcyBhdXRvbWF0aWNhbGx5IGluc3Rh
bGxlZAo+IGJ5IGFsbCBzeXN0ZW1zIGFuZCB0aHVzIGEgcmVib290IGhhcyBhbHJlYWR5IGFwcGxp
ZWQgdGhvc2UuCgpEb2VzIENSRCBtZWFuIENhcmdvIFJlYWR5IERhdGU/CgpUaGFuayB5b3UgZm9y
IHRoZSBleHBsYW5hdGlvbi4gSSB3YXMgd2VsbCBhd2FyZSBvZiB0aGF0LiBJdCBpcyB2ZXJ5IApH
TlUvTGludXggZm9jdXNlZCB0aG91Z2gsIGFuZCBHUlVCIGFsc28gbG9hZHMgb3RoZXIgcHJvZ3Jh
bXMuIElmIHRoZSAKYm9vdCBsb2FkZXIgd291bGQgZG8gdGhhdCwgbm90IGFsbCBvcGVyYXRpbmcg
c3lzdGVtcyB3b3VsZCBuZWVkIHRvIAppbXBsZW1lbnQgdGhhdC4gQW55d2F5LCBpdOKAmXMgcHJl
c2VudCBpbiB0aGUgTGludXgga2VybmVsLCBzbyDigJMgYXMgYSAKTGludXggdXNlciDigJMgSSBj
YW4gc3RpbGwgdXNlIHRoYXQuCgo+IFRoaXMgaXMgYSBzdGFuZGFyZCBtZWNoYW5pc20gdGhhdCBp
cyBhbHJlYWR5IGltcGxlbWVudGVkIGJ5IGFsbAo+IGRpc3RyaWJ1dGlvbnMgKGkuZS4gVWJ1bnR1
LCBVYnVudHUgQ29yZSwgRmVkb3JhLCBldGMpLiBJZiB5b3VyCj4gZGlzdHJpYnV0aW9uL2Rldmlj
ZSBkb2Vzbid0IGluc3RhbGwgYW5kIGRvZXNuJ3QgZ2VuZXJhdGUgZWFybHkgaW5pdHJkLAo+IHBs
ZWFzZSBpbXBsZW1lbnQgdGhhdC4gUmVmZXJlbmNlIGltcGxlbWVudGF0aW9ucyBhcmUgYXZhaWxh
YmxlIGluCj4gaW5pdHJhbWZzLXRvb2xzIChkZWJpYW4vdWJ1bnR1KSwgY29yZS1pbml0cmQgKHVi
dW50dSBjb3JlKSwgZHJhY3V0LAo+IGFuZCBsaWtlbHkgbWFueSBvdGhlcnMuCgpCYWNrIHRoZW4s
IHJlYWRpbmcgdXAgb24gdGhlIGNob2ljZXMsIEkgZG8gbm90IGxpa2UgdGhpcywgYXMgeW91IG5l
ZWQgCnRoZSB3cmFwcGVycyBgbHNpbml0cmFtZnNgIGFuZCBgdW5ta2luaXRyYW1mc2AgdG8gZWFz
aWx5IGRlYWwgd2l0aCB0aGVzZSAKZmlsZXMuIEZvciBvdXIgZGlzdHJpYnV0aW9uIE1hckl1WCB3
ZSB3ZW50IHRoZSBzZXBhcmF0ZSBmaWxlcyBmb3IgdGhlIAptaWNyb2NvZGUgdXBkYXRlIGFyY2hp
dmVzLCBhbmQgbGV0IEdSVUIgbG9hZCB0aGVtIGFuZCBwYXNzIHRvIHRoZSBMaW51eCAKa2VybmVs
IFszXS4KCj4gSXQgaXMgYSBuaWNlIHByb3BlcnR5IHRvIGJ1bmRsZSB0aGlzIGluIHRoZSBpbml0
cmQsIGFzIHNvbWV0aW1lcyB0aGVyZQo+IGFyZSBtaWNyb2NvZGUgcmVncmVzc2lvbnMsIHRodXMg
Ym9vdGluZyBvbGQga2VybmVsIGFiaSwgd2l0aCBhbiBvbGQKPiBpbml0cmQsIHdpdGggYW4gb2xk
IG1pY3JvY29kZSBpcyBkZXNpcmFibGUuCgpJdOKAmXMgYSB0d28tZWRnZWQgc3dvcmQsIGFzIHBl
b3BsZSBkbyBub3Qga25vdyB3aGF0IG1pY3JvY29kZSB1cGRhdGVzIGFyZSAKZ29pbmcgdG8gYmUg
YXBwbGllZCB1c2luZyBvbGRlciBib290IGVudHJpZXMuCgoKS2luZCByZWdhcmRzLAoKUGF1bAoK
Cj4+IFsxXTogaHR0cHM6Ly9sb2NrLmNtcHhjaGc4Yi5jb20vemVuYmxlZWQuaHRtbAo+PiBbMl06
IGh0dHBzOi8vZG9jcy5rZXJuZWwub3JnL2FyY2gveDg2L21pY3JvY29kZS5odG1sWzNdOiBodHRw
czovL2dpdGh1Yi5tb2xnZW4ubXBnLmRlL21hcml1eDY0L214dG9vbHMvcHVsbC8zNDIKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
