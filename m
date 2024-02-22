Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CDACC54788
	for <grub-devel@archiver.kernel.org>; Thu, 22 Feb 2024 14:58:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rdAVz-0006fA-AU; Thu, 22 Feb 2024 09:57:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rdAVw-0006bw-Id
 for grub-devel@gnu.org; Thu, 22 Feb 2024 09:57:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rdAVv-0003Ot-0C
 for grub-devel@gnu.org; Thu, 22 Feb 2024 09:57:32 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59168 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1855142AbkBVO51 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Feb 2024 15:57:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Feb 2024 15:57:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gfxmenu: resolve false grub_errno disrupting boot process
Message-ID: <20240222145726.6lb4vofciuow62vt@tomti.i.net-space.pl>
References: <20240219032911.12730-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240219032911.12730-1-mchang@suse.com>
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

T24gTW9uLCBGZWIgMTksIDIwMjQgYXQgMTE6Mjk6MTFBTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBXaGVuIGVuYWJsaW5nIGdmeG1lbnUgYW5kIGNob29zaW5n
IHRvIGJvb3QgdGhlIFhlbiBoeXBlcnZpc29yIGZyb20gaXRzCj4gbWVudSwgYW4gZXJyb3Igb2Nj
dXJyZWQ6Cj4KPiAiZXJyb3I6IC4uLy4uL2dydWItY29yZS92aWRlby9iaXRtYXBfc2NhbGUuYzo0
MjpudWxsIHNyYyBiaXRtYXAgaW4KPiBncnViX3ZpZGVvX2NyZWF0ZV9zY2FsZWQuIgo+Cj4gVGhl
IGVycm9yIGlzIHJldHVybmVkIGJ5IGdydWJfdmlkZW9fYml0bWFwX2NyZWF0ZV9zY2FsZWQoKSB3
aGVuIHRoZQo+IHNvdXJjZSBwaXhtYXAgaXMgbm90IHRoZXJlLiBUaGUgaW5pdF9iYWNrZ3JvdW5k
KCkgdXNlcyBpdCB0byBzY2FsZSB1cAo+IHRoZSBiYWNrZ3JvdW5kIGltYWdlIHNvIGl0IGNhbiBm
dWxseSBmaXQgaW50byB0aGUgc2NyZWVuIHJlc29sdXRpb24uCj4KPiBIb3dldmVyIG5vdCBhbGwg
YmFja2dyb3VuZHMgYXJlIHNldCBieSBhIGltYWdlLCBpZSB0aGUgImRlc2t0b3AtaW1hZ2UiCj4g
cHJvcGVydHkgb2YgdGhlIHRoZW1lIGZpbGUuIEluc3RlYWQgYSBjb2xvciBjb2RlIG1heSBiZSB1
c2VkLCBmb3IKPiBleGFtcGxlIG9wZW5TVVNFJ3MgZ3JlZW4gYmFja2dyb3VuZCB1c2VzICJkZXNr
dG9wLWNvbG9yIiBwcm9wZXJ0eToKPgo+ICBkZXNrdG9wLWNvbG9yOiAiIzBEMjAyRiIKPgo+IFNv
IGl0IGlzIGFic29sdXRlbHkgZmluZSB0byBjYWxsIGluaXRfYmFja2dyb3VuZCgpIHdpdGhvdXQg
YSByYXcgcGl4bWFwCj4gaWYgY29sb3IgY29kZSBpcyB1c2VkLiBBIG1pc3NpbmcgY2hlY2sgaGFz
IHRvIGJlIGFkZGVkIHRvIGVuc3VyZSB0aGUKPiBncnViX2Vycm5vIHdpbGwgbm90IGJlIGVycm9u
ZW91c2x5IHNldCBhbmQgZ2V0cyBpbiB0aGUgd2F5IG9mIGVuc3VpbmcKPiBib290IHByb2Nlc3Mu
Cj4KPiBUaGUgcmVhc29uIGl0IGhhcHBlbnMgc3BvcmFkaWNhbGx5IGlzIGR1ZSB0byBncnViX2Vy
cm5vIGlzIHJlc2V0IHRvCj4gR1JVQl9FUlJfTk9ORSBpbiBvdGhlciBwbGFjZXMgaWYgYSBmdW5j
dGlvbidzIGVycm9yIHJldHVybiBjYW4gYmUKPiBpZ25vcmVkLiBJbiBwYXJ0aWN1bGFyIHRoaXMg
aHVuayBpbiBncnViX2dmeG1lbnVfY3JlYXRlX2JveCgpIGRvZXMgdGhlCj4gbWFqb3JpdHkgb2Yg
dGhlIHJlc2V0IG9mIGdydWJfZXJybm8gcmV0dXJuZWQgYnkgaW5pdF9iYWNrZ3JvdW5kKCksIGJ1
dAo+IHRoZSBwYXRoIG1heSBub3QgYmUgYWx3YXlzIGNob3Nlbi4KPgo+ICAgICBncnViX3ZpZGVv
X2JpdG1hcF9sb2FkICgmYm94LT5yYXdfcGl4bWFwc1tpXSwgcGF0aCk7Cj4gICAgIGdydWJfZnJl
ZSAocGF0aCk7Cj4KPiAgICAgLyogSWdub3JlIG1pc3NpbmcgcGl4bWFwcy4gICovCj4gICAgIGdy
dWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+Cj4gSW4gYW55IGNhc2UsIHdlIGNhbm5vdCBhY2Nv
dW50IG9uIHN1Y2ggcmFuZG9tIGJlaGF2aW9yIGFuZCBzaG91bGQgb25seQo+IHJldHVybiBncnVi
X2Vycm5vIGlmIGl0IGlzIGp1c3RpZmllZC4KPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hh
bmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2dmeG1lbnUvdmlldy5jIHwg
NSArKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2dmeG1lbnUvdmlldy5jIGIvZ3J1Yi1jb3JlL2dmeG1lbnUvdmlldy5jCj4g
aW5kZXggNjM1ODAwNGIyLi44ZWQzZmQxZTYgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2dmeG1l
bnUvdmlldy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2dmeG1lbnUvdmlldy5jCj4gQEAgLTU1Niw2ICs1
NTYsMTEgQEAgaW5pdF9iYWNrZ3JvdW5kIChncnViX2dmeG1lbnVfdmlld190IHZpZXcpCj4gICAg
aWYgKHZpZXctPnNjYWxlZF9kZXNrdG9wX2ltYWdlKQo+ICAgICAgcmV0dXJuOwo+Cj4gKyAgLyog
WW91IGRvbid0IGhhdmUgdG8gc2NhbGUgYSByYXcgaW1hZ2UgaWYgaXQncyBub3QgcHJlc2VudDsg
dGhpcyBwcmV2ZW50cwo+ICsgICAqIHNldHRpbmcgZ3J1Yl9lcnJubyBhbmQgZGlzcnVwdGluZyBh
IGNvbW1hbmQncyBleGVjdXRpb24uICovCj4gKyAgaWYgKHZpZXctPnJhd19kZXNrdG9wX2ltYWdl
ID09IE5VTEwpCj4gKyAgICByZXR1cm47CgpJIHRoaW5rIGl0IHdvdWxkIGJlIG1vcmUgbG9naWNh
bCB0byBwdXQgdGhpcyBjaGVjayBiZWZvcmUgdmlldy0+c2NhbGVkX2Rlc2t0b3BfaW1hZ2UgY2hl
Y2suClRob3VnaCBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4uLi4KSSB3aWxsIGZpeCBpdCBteXNlbGYgYmVmb3JlIHB1c2guLi4KCj4gKwo+ICAgIHN0
cnVjdCBncnViX3ZpZGVvX2JpdG1hcCAqc2NhbGVkX2JpdG1hcDsKPiAgICBpZiAodmlldy0+ZGVz
a3RvcF9pbWFnZV9zY2FsZV9tZXRob2QgPT0KPiAgICAgICAgR1JVQl9WSURFT19CSVRNQVBfU0VM
RUNUSU9OX01FVEhPRF9TVFJFVENIKQoKVGhhbmtzLAoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
