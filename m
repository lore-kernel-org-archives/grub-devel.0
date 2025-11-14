Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 361E5CE8D52
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 16:27:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJwde-0002Xc-Nd; Fri, 14 Nov 2025 11:27:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJwdG-0002UP-IH
 for grub-devel@gnu.org; Fri, 14 Nov 2025 11:26:43 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJwdF-0003Jd-35
 for grub-devel@gnu.org; Fri, 14 Nov 2025 11:26:42 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55902 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2149176AblKNQ0f (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Nov 2025 17:26:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Nov 2025 17:26:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] linguas: Ensure that scripts runs from the directory
 that it resides
Message-ID: <20251114162634.5pmh23uru2y73tqt@tomti.i.net-space.pl>
References: <20251109223152.3741702-1-development@efficientek.com>
 <20251112203909.gtk2tht32rhr2m7x@tomti.i.net-space.pl>
 <20251112201834.3ccf85a4@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251112201834.3ccf85a4@crass-HP-ZBook-15-G2>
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

T24gV2VkLCBOb3YgMTIsIDIwMjUgYXQgMDg6MTg6MzRQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gV2VkLCAxMiBOb3YgMjAyNSAyMTozOTowOSArMDEwMCA+IERhbmllbCBLaXBl
ciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4gPiBPbiBTdW4sIE5vdiAwOSwgMjAyNSBh
dCAwNDozMTo1MlBNIC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+ID4gVGhlIHNjcmlw
dCBhc3N1bWVzIHRoYXQgaXQgaXMgcnVuIGZyb20gdGhlIHJvb3Qgb2YgdGhlIHNvdXJjZSB0cmVl
LAo+ID4gPiB3aGljaCBpcyB3aGVyZSBpdCBpcyBsb2NhdGVkLiBTbyB0aGlzIHNob3VsZCBiZSBl
bmZvcmNlZCB0byBwcmV2ZW50Cj4gPiA+IGFjY2lkZW50YWwgbWlzdXNlcy4KPiA+ID4KPiA+ID4g
U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KPiA+ID4gLS0tCj4gPiA+ICBsaW5ndWFzLnNoIHwgNSArKysrKwo+ID4gPiAgMSBmaWxlIGNo
YW5nZWQsIDUgaW5zZXJ0aW9ucygrKQo+ID4gPgo+ID4gPiBkaWZmIC0tZ2l0IGEvbGluZ3Vhcy5z
aCBiL2xpbmd1YXMuc2gKPiA+ID4gaW5kZXggYjk1YWQ0ZjdkOWMyLi40NWNkZjJhYzE0YWMgMTAw
NzU1Cj4gPiA+IC0tLSBhL2xpbmd1YXMuc2gKPiA+ID4gKysrIGIvbGluZ3Vhcy5zaAo+ID4gPiBA
QCAtMSw1ICsxLDEwIEBACj4gPiA+ICAjIS9iaW4vc2gKPiA+ID4KPiA+ID4gK1NESVI9JChyZWFs
cGF0aCAtZSAiJDAiKQo+ID4KPiA+IFNESVI9JChyZWFkbGluayAtZiAiJDAiKQo+Cj4gSSdtIGN1
cmlvdXMsIHdoeSBkbyB5b3UgcHJlZmVyIHRoaXM/IE9uIERlYmlhbiB0aGV5IGJvdGggY29tZSBm
cm9tIHRoZQo+IGNvcmV1dGlscyBwYWNrYWdlLiBUaGV5IGJvdGggcmVzb2x2ZSBzeW1saW5rcywg
c28gZnVuY3Rpb25hbGx5IEkKPiBiZWxpZXZlIHRoZXkgYXJlIHRoZSBzYW1lLiBBY2NvcmRpbmcg
dG8gdGhlIERlYmlhbiByZWFkbGluayBtYW4gcGFnZSwKPiAiTm90ZSByZWFscGF0aCgxKSBpcyB0
aGUgcHJlZmVycmVkIGNvbW1hbmQgdG8gdXNlIGZvciBjYW5vbmljYWxpemF0aW9uCj4gZnVuY3Rp
b25hbGl0eS4iIEkgZmluZCB0aGUgbmFtZSBhIGxpdHRsZSBtb3JlIGludHVpdGl2ZSwgYXMgd2Ug
d2FudCB0aGUKPiByZWFsIHBhdGggYW5kIHRoZSBhcmd1bWVudCBtaWdodCBub3QgYmUgYSBsaW5r
IHRvIGJlIHJlYWQsIHdoaWNoIGlzCj4gd2hhdCByZWFkbGluayBzdWdnZXN0cyB0byBtZS4gSXMg
cmVhZGxpbmsgYW4gb2xkZXIgdXRpbCwgYW5kIHRodXMgbW9yZQo+IHdpZGVseSBzdXBwb3J0ZWQ/
CgpXaGVuIEkgd2FzIHJlc29sdmluZyB0aGUgc2FtZSBwcm9ibGVtIHllYXJzIGFnbyB0aGVyZSB3
YXNuJ3Qgc3VjaCBub3RlCmluIHRoZSByZWFkbGluaygxKSBtYW4uIEhvd2V2ZXIsIGlmIGl0IGlz
IHRoZXJlIHJpZ2h0IG5vdyB0aGVuIEkgdGhpbmsKaXQgbWFrZXMgbW9yZSBzZW5zZSB0byB1c2Ug
cmVhbHBhdGggaW5zdGVhZC4gVGhvdWdoIEkgdGhpbmsgeW91IHNob3VsZAptZW50aW9uIGluIHRo
ZSBjb21taXQgbWVzc2FnZSB3aHkgeW91IGNob3NlIGl0IGluc3RlYWQgb2YgcmVhZGxpbmsuCgo+
ID4gPiArU0RJUj0ke1NESVIlLyp9Cj4gPgo+ID4gU0RJUj0kKGRpcm5hbWUgIiRTRElSIikKPgo+
IEFsc28sIHdoeSB0aGlzIGlzIHByZWZlcmFibGU/IE15IGd1ZXNzIGlzIHRoYXQgaXQgaXMgbW9y
ZQo+IHJlYWRhYmxlLiBJIGNob3NlIHRoZSBwdXJlIHNoZWxsIGFwcHJvYWNoIGJlY2F1c2UgaXRz
IG9uZSBsZXNzIGV4ZWMgYW5kCgpZZXAuLi4KCj4gZXh0ZXJuYWwgYmluYXJ5IGRlcGVuZGVuY3ku
IFRoYXQgc3ludGF4IGlzIHN1cHBvcnRlZCBvbiBib3RoIHNoIGFuZAo+IGRhc2gsIHNvIEkgZXhw
ZWN0IHdpZGUgY29tcGF0aWJpbGl0eS4KCkkgdGhpbmsgaXQgZG9lcyBub3QgbWF0dGVyIG11Y2gg
aGVyZS4gSG93ZXZlciwgaWYgeW91IHByZWZlciBzaGVsbAphcHByb2FjaCBwbGVhc2UgZXhwbGFp
biB5b3VyIGNob2ljZSBpbiB0aGUgY29tbWl0IG1lc3NhZ2UuCgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
