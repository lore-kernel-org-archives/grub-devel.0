Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 316E2F4BB73
	for <grub-devel@archiver.kernel.org>; Tue, 24 Feb 2026 18:48:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vuxRa-00053Z-HN; Tue, 24 Feb 2026 13:47:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vuxRS-00053K-AF
 for grub-devel@gnu.org; Tue, 24 Feb 2026 13:47:30 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vuxRO-0000p0-PW
 for grub-devel@gnu.org; Tue, 24 Feb 2026 13:47:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
 Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
 References; bh=T6JyqTrePz03C9hYNLTYZTtZ0k3yzGV1he1oZPyvvaM=; t=1771958846;
 x=1772563646; b=HezHtXj97UpG1HqDt4EogpqGGcFLRTu+5ThKy4+BKOIX70/PFkXplHjTF+vPI
 ftJ31aUH4sHMElmDPi3tYoN/JLNmRF64Pfva5B2JmqDC+UsCBe0xl5WZHmBOSs9rq+9UIZv4hVKnk
 zIFBkH5s+c0Sho4q3f6lP3AlhyqIUaphgTxcB7mhzWpqTL3JO/QadNc6yJut1qz2LQ2VUputhbBpJ
 9bxqn29/lhrQBAzoilfNYwaB8F4hgxXMEaiD5yISVfrKCMq5NnOMAkXMfr9/tpBhPH8JPTQ/BZtZR
 PB9pzWx9woxQu1Ngv/PvvYQyM/JPpD9VeXxNalRzwfk1CZUtJg==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.99) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1vuxRH-00000003m4s-2kiC; Tue, 24 Feb 2026 19:47:19 +0100
Received: from p5dc55f29.dip0.t-ipconnect.de ([93.197.95.41]
 helo=[192.168.178.61]) by inpost2.zedat.fu-berlin.de (Exim 4.99)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1vuxRH-000000045Lz-1Tqe; Tue, 24 Feb 2026 19:47:19 +0100
Message-ID: <a6569e7cb403b2be9b28417869ee6ce0b3760107.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v18 11/20] powerpc_ieee1275: Read the db and dbx secure
 boot variables
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com, 
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com, 
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com, 
 nayna@linux.ibm.com, ssrish@linux.ibm.com, Sudhakar Kuppusamy
 <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com, Daniel Kiper
 <daniel.kiper@oracle.com>
Date: Tue, 24 Feb 2026 19:47:18 +0100
In-Reply-To: <20251006072508.19088-12-sudhakar@linux.ibm.com>
References: <20251006072508.19088-1-sudhakar@linux.ibm.com>
 <20251006072508.19088-12-sudhakar@linux.ibm.com>
User-Agent: Evolution 3.58.3 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 93.197.95.41
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -32
X-Spam_score: -3.3
X-Spam_bar: ---
X-Spam_report: (-3.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.358, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.659,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGVsbG8gU3VkaGFrYXIsCgpPbiBNb24sIDIwMjUtMTAtMDYgYXQgMTI6NTQgKzA1MzAsIFN1ZGhh
a2FyIEt1cHB1c2FteSB3cm90ZToKPiBFbmhhbmNpbmcgdGhlIGluZnJhc3RydWN0dXJlIHRvIGVu
YWJsZSB0aGUgUGxhdGZvcm0gS2V5c3RvcmUgKFBLUykgZmVhdHVyZSwKPiB3aGljaCBwcm92aWRl
cyBhY2Nlc3MgdG8gdGhlIFNCX1ZFUlNJT04sIGRiLCBhbmQgZGJ4IHNlY3VyZSBib290IHZhcmlh
Ymxlcwo+IGZyb20gUEtTLgo+IAo+IElmIFBLUyBpcyBlbmFibGVkLCBpdCB3aWxsIHJlYWQgc2Vj
dXJlIGJvb3QgdmFyaWFibGVzIHN1Y2ggYXMgZGIgYW5kIGRieAo+IGZyb20gUEtTIGFuZCBleHRy
YWN0IEVGSSBTaWduYXR1cmUgTGlzdCAoRVNMKSBmcm9tIGl0LiBUaGUgRVNMcyB3b3VsZCBiZQo+
IHNhdmVkIGluIHRoZSBQbGF0Zm9ybSBLZXlzdG9yZSBidWZmZXIsIGFuZCB0aGUgYXBwZW5kZWRz
aWcgbW9kdWxlIHdvdWxkCj4gcmVhZCBpdCBsYXRlciB0byBleHRyYWN0IHRoZSBjZXJ0aWZpY2F0
ZSdzIGRldGFpbHMgZnJvbSBFU0wuCj4gCj4gSW4gdGhlIGZvbGxvd2luZyBzY2VuYXJpb3MsIHN0
YXRpYyBrZXkgbWFuYWdlbWVudCBtb2RlIHdpbGwgYmUgYWN0aXZhdGVkOgo+ICAxLiBXaGVuIFNl
Y3VyZSBCb290IGlzIGVuYWJsZWQgd2l0aCBzdGF0aWMga2V5IG1hbmFnZW1lbnQgbW9kZQo+ICAy
LiBXaGVuIFNCX1ZFUlNJT04gaXMgdW5hdmFpbGFibGUgYnV0IFNlY3VyZSBCb290IGlzIGVuYWJs
ZWQKPiAgMy4gV2hlbiBQS1Mgc3VwcG9ydCBpcyB1bmF2YWlsYWJsZSBidXQgU2VjdXJlIEJvb3Qg
aXMgZW5hYmxlZAo+IAo+IE5vdGU6LQo+IAo+ICBTQl9WRVJTSU9OOiBLZXkgTWFuYWdlbWVudCBN
b2RlCj4gIDEgLSBFbmFibGUgZHluYW1pYyBrZXkgbWFuYWdlbWVudCBtb2RlLiBSZWFkIHRoZSBk
YiBhbmQgZGJ4IHZhcmlhYmxlcyBmcm9tIFBLUywKPiAgICAgIGFuZCB1c2UgdGhlbSBmb3Igc2ln
bmF0dXJlIHZlcmlmaWNhdGlvbi4KPiAgMCAtIEVuYWJsZSBzdGF0aWMga2V5IG1hbmFnZW1lbnQg
bW9kZS4gUmVhZCBrZXlzIGZyb20gdGhlIEdSVUIgRUxGIE5vdGUgYW5kCj4gICAgICB1c2UgaXQg
Zm9yIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uCj4gCj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBBdm5pc2gg
Q2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gKC4uLikKCkl0IHNlZW1zIHRoYXQgdGhpcyBw
YXJ0aWN1bGFyIGNoYW5nZSBicm9rZSB0aGUgZ3J1Yi1lbXUgYnVpbGQgb24gMzItYml0IFBvd2Vy
UEMuCgpDb25maWd1cmluZyB0aGUgYnVpbGQgd2l0aCAtLXdpdGgtcGxhdGZvcm09ZW11IGZhaWxz
IG9uIDMyLWJpdCBQb3dlclBDIHdpdGg6CgovdXNyL2Jpbi9sZDogYXBwZW5kZWRzaWcubW9kdWxl
OiBpbiBmdW5jdGlvbiBgZ3J1Yl9tb2RfaW5pdCc6Ci9ob21lL2dsYXViaXR6L2dydWIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmM6MTYxNTooLnRleHQrMHgyYWI0
KTogdW5kZWZpbmVkIHJlZmVyZW5jZSB0byBgZ3J1Yl9wa3NfZ2V0X2tleXN0b3JlJwovdXNyL2Jp
bi9sZDogYXBwZW5kZWRzaWcubW9kdWxlOiBpbiBmdW5jdGlvbiBgY3JlYXRlX2Ric19mcm9tX3Br
cyc6Ci9ob21lL2dsYXViaXR6L2dydWIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2Fw
cGVuZGVkc2lnLmM6MTQwMDooLnRleHQrMHgyYzNjKTogdW5kZWZpbmVkIHJlZmVyZW5jZSB0byBg
Z3J1Yl9wa3NfZnJlZV9kYXRhJwpjb2xsZWN0MjogZXJyb3I6IGxkIHJldHVybmVkIDEgZXhpdCBz
dGF0dXMKCkJ1aWxkaW5nIHdpdGggLS13aXRoLXBsYXRmb3JtPWllZWUxMjc1IHN1Y2NlZWRzLCBo
b3dldmVyLgoKUGxlYXNlIHNlZSB0aGUgZnVsbCBidWlsZCBsb2cgaW4gWzFdLgoKSSBwcmV2aW91
c2x5IGF0dHJpYnV0ZWQgdGhpcyB0byBiZSBhIGJ1ZyBpbiB0aGUgRGViaWFuIHBhY2thZ2UgYXMg
bXkgZmlyc3QgdGVzdCBvbiB0aGUKdXBzdHJlYW0gY29kZSB3YXMganVzdCB3aXRoIC0td2l0aC1w
bGF0Zm9ybT1pZWVlMTI3NSBidXQgbm90IHdpdGggLS13aXRoLXBsYXRmb3JtPWVtdSwKc28gdGhh
dCBJIGNvdWxkbid0IHJlcHJvZHVjZSB0aGUgcHJvYmxlbSB3aXRoIHRoZSB1cHN0cmVhbSBnaXQg
cmVwb3NpdG9yeSBjb2RlIGZpcnN0IFsyXS4KCkhvd2V2ZXIsIGl0J3MgY29uZmlybWVkIG5vdyB0
byBiZSBhbiB1cHN0cmVhbSBidWcuCgpDb3VsZCB5b3UgaGF2ZSBhIGxvb2sgd2hhdCBjb3VsZCBi
ZSB0aGUgcHJvYmxlbSB3aXRoIGdydWItZW11IG9uIDMyLWJpdCBQb3dlclBDPyBJIGFzc3VtZQpp
dCdzIGp1c3QgbWlzc2luZyBhbiBvYmplY3QgZmlsZSBoZXJlIG9uIHRoZSBsaW5rZXIgY29tbWFu
ZCBsaW5lIG9yIHR3byBzeW1ib2xzIHRoYXQgbmVlZAp0byBiZSBleGNsdWRlZCBmb3IgZ3J1Yi1l
bXUuCgpUaGFua3MsCkFkcmlhbgoKPiBbMV0gaHR0cHM6Ly9idWlsZGQuZGViaWFuLm9yZy9zdGF0
dXMvZmV0Y2gucGhwP3BrZz1ncnViMiZhcmNoPXBvd2VycGMmdmVyPTIuMTQtMiZzdGFtcD0xNzcw
NzQxMjMxJnJhdz0wCj4gWzJdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1
Yi1kZXZlbC8yMDI2LTAyL21zZzAwMDA0Lmh0bWwKCi0tIAogLicnYC4gIEpvaG4gUGF1bCBBZHJp
YW4gR2xhdWJpdHoKOiA6JyA6ICBEZWJpYW4gRGV2ZWxvcGVyCmAuIGAnICAgUGh5c2ljaXN0CiAg
YC0gICAgR1BHOiA2MkZGIDhBNzUgODRFMCAyOTU2IDk1NDYgIDAwMDYgNzQyNiAzQjM3IEY1QjUg
RjkxMwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
