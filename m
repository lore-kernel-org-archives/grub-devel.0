Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57DC1D6E2B1
	for <grub-devel@archiver.kernel.org>; Thu, 18 Dec 2025 17:26:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWHl0-0000Zw-BV; Thu, 18 Dec 2025 12:25:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWHks-0000Z5-14
 for grub-devel@gnu.org; Thu, 18 Dec 2025 12:25:35 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWHkq-0001s4-5H
 for grub-devel@gnu.org; Thu, 18 Dec 2025 12:25:33 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43898 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2283283AblLRRZ3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 18 Dec 2025 18:25:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 18 Dec 2025 18:25:28 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Radoslav Kolev <radoslav.kolev@suse.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, pjones@redhat.com,
 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com
Subject: Re: [PATCH v2 5/5] blsuki: error out if unexpected arguments are
 supplied
Message-ID: <20251218172528.tk2bpmohkqxfhdb3@tomti.i.net-space.pl>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
 <20251124093947.4040532-6-radoslav.kolev@suse.com>
 <20251124114906.of75fv5r33s4usz6@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251124114906.of75fv5r33s4usz6@tomti.i.net-space.pl>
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

T24gTW9uLCBOb3YgMjQsIDIwMjUgYXQgMTI6NDk6MDZQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IEFkZGluZyBBbGVjLCBQZXRlciwgU3RldmUsIE1hcnRhLCBMZW8sIEx1Y2EsIE1hdGUg
YW5kIEp1bGlhbi4gUGxlYXNlCj4ga2VlcCB0aGVzZSBmb2xrcyBpbiB0aGUgbG9vcCBmb3IgdGhp
cyBwYXRjaCBzZXQuCj4KPiBPbiBNb24sIE5vdiAyNCwgMjAyNSBhdCAxMTozOTo0N0FNICswMjAw
LCBSYWRvc2xhdiBLb2xldiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+IFRoaXMgY2FuIGJlIGVz
cGVjaWFsbHkgaGVscGZ1bCwgYXMgdGhlIEZlZG9yYSB2ZXJzaW9uIG9mIHRoZSBibHNjZmcKPiA+
IGFjdHVhbGx5IG1hZGUgdXNlIG9mIGFyZ3VtZW50cy4gSW4gY2FzZSBvZiBvbGQgY29uZmlncy9z
Y3JpcHRzIHRoZQo+ID4gbmV3IGltcGxlbWVudGF0aW9uIHdpbGwgbm93IGVycm9yIG91dCBpbnN0
ZWFkIG9mIGZhbGxpbmcgYmFjayB0bwo+ID4gZGVmYXVsdHMgc2lsZW50bHkuCj4gPgo+ID4gU2ln
bmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgo+ID4g
LS0tCj4gPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jIHwgOCArKysrKystLQo+ID4gIDEg
ZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gPgo+ID4gZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5k
cy9ibHN1a2kuYwo+ID4gaW5kZXggMGZkNDQ1OGU2Li4wOWY2YmI0ZWYgMTAwNjQ0Cj4gPiAtLS0g
YS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKPiA+ICsrKyBiL2dydWItY29yZS9jb21tYW5k
cy9ibHN1a2kuYwo+ID4gQEAgLTE0NTQsOSArMTQ1NCwxMSBAQCBibHN1a2lfY21kIChncnViX2V4
dGNtZF9jb250ZXh0X3QgY3R4dCwgZW51bSBibHN1a2lfY21kX3R5cGUgY21kX3R5cGUpCj4gPiAg
fQo+ID4KPiA+ICBzdGF0aWMgZ3J1Yl9lcnJfdAo+ID4gLWdydWJfY21kX2Jsc2NmZyAoZ3J1Yl9l
eHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwK
PiA+ICtncnViX2NtZF9ibHNjZmcgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJn
YywKPiA+ICAJCSBjaGFyICoqYXJncyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCj4gPiAgewo+
ID4gKyAgaWYgKGFyZ2MgIT0gMCkKPiA+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJS
X0JBRF9BUkdVTUVOVCwgTl8oIm5vIGFyZ3VtZW50cyBleHBlY3RlZCwgc2VlIC0taGVscCIpKTsK
PiA+ICAgIHJldHVybiBibHN1a2lfY21kIChjdHh0LCBCTFNVS0lfQkxTX0NNRCk7Cj4gPiAgfQo+
ID4KPiA+IEBAIC0xNDY0LDkgKzE0NjYsMTEgQEAgc3RhdGljIGdydWJfZXh0Y21kX3QgYmxzX2Nt
ZDsKPiA+Cj4gPiAgI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKPiA+ICBzdGF0aWMgZ3J1Yl9lcnJf
dAo+ID4gLWdydWJfY21kX3VraSAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdj
IF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiA+ICtncnViX2NtZF91a2kgKGdydWJfZXh0Y21k
X2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywKPiA+ICAJCSBjaGFyICoqYXJncyBfX2F0dHJpYnV0
ZV9fICgodW51c2VkKSkpCj4gPiAgewo+ID4gKyAgaWYgKGFyZ2MgIT0gMCkKPiA+ICsgICAgcmV0
dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oIm5vIGFyZ3VtZW50cyBl
eHBlY3RlZCwgc2VlIC0taGVscCIpKTsKPiA+ICAgIHJldHVybiBibHN1a2lfY21kIChjdHh0LCBC
TFNVS0lfVUtJX0NNRCk7Cj4gPiAgfQo+Cj4gSSBhbSBub3QgY29udmluY2VkIHdlIGhhdmUgdG8g
aGF2ZSB0aGlzLiBJIHdhbnQgdG8gaGVhciBvdGhlciBmb2xrcwo+IG9waW5pb24gaGVyZS4gSWYg
eW91IGNvbnZpbmNlIG1lIHRvIGhhdmUgdGhpcyBiZWhhdmlvciBmb3IgdGhlc2UKPiBjb21tYW5k
cyBJIHRoaW5rIHRoaXMgZXhjZXB0aW9uIGhhdmUgdG8gYmUgZG9jdW1lbnRlZCBpbiB0aGUgR1JV
Qgo+IGRvY3VtZW50YXRpb24uCgpJdCBsb29rcyBub2JvZHkgc3Ryb25nbHkgb2JqZWN0cy4gU28s
IEkgYW0gT0sgd2l0aCBiZWhhdmlvciBjaGFuZ2UuClRob3VnaCBncnViX2Vycm9yKCkgbWVzc2Fn
ZSBpcyBjb25mdXNpbmcgZm9yIG1lIGJlY2F1c2UgdGhlIGNvbW1hbmRzCmdldCBhcmd1bWVudHMu
IFNvLCBJIHRoaW5rIGl0IHNob3VsZCBiZSBiZXR0ZXIgcGhyYXNlZC4KClBsZWFzZSBkbyBub3Qg
Zm9yZ2V0IHRvIHVwZGF0ZSBwYXRjaCAjMiB0b28uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
