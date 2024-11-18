Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 32D4ED43FE3
	for <grub-devel@archiver.kernel.org>; Mon, 18 Nov 2024 07:32:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tCwFB-0000Uc-A7; Mon, 18 Nov 2024 02:32:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1tCwF8-0000Tk-HI
 for grub-devel@gnu.org; Mon, 18 Nov 2024 02:32:18 -0500
Received: from relay3.mymailcheap.com ([217.182.119.155])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1tCwF5-0004Q5-QC
 for grub-devel@gnu.org; Mon, 18 Nov 2024 02:32:17 -0500
Received: from nf1.mymailcheap.com (nf1.mymailcheap.com [51.75.14.91])
 by relay3.mymailcheap.com (Postfix) with ESMTPS id 792D93E8D2;
 Mon, 18 Nov 2024 08:32:11 +0100 (CET)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 by nf1.mymailcheap.com (Postfix) with ESMTPSA id 176DB40085;
 Mon, 18 Nov 2024 07:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=aosc.io; s=default;
 t=1731915129; bh=3GoaW7EKiqNlOiQ3quORY3KeB/UXQ3zV/8ROhcbgTK0=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=HAR9LOC8tQedy9nPnTACqx7DHN/YsMv+DE1ubH9CuIs2dAyME8iTnDP/FUIAIjdZB
 XW3DgPVuvzi+mF+XUrP8pqeBH+E4ZG1Brx1lmLiLnq2eYpImTvVCiTDnhjXBdx5TLR
 uLo29flgf/bS+utWejNiDmNkGABKiFj0rOGxsHbE=
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail20.mymailcheap.com (Postfix) with ESMTPSA id 990B64086E;
 Mon, 18 Nov 2024 07:32:08 +0000 (UTC)
MIME-Version: 1.0
Date: Mon, 18 Nov 2024 15:32:08 +0800
From: jeffbai@aosc.io
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH] menu: add GRUB_RIGHT_TO_SELECT to toggle
 select-by-right-arrow-key
In-Reply-To: <8a56e6eb5d58e5403f3f7caba7bfd1d4@linux.ibm.com>
References: <mailman.47.1731690025.13661.grub-devel@gnu.org>
 <8a56e6eb5d58e5403f3f7caba7bfd1d4@linux.ibm.com>
Message-ID: <e4832cf53501ae9c5b2734bdb545a4b6@aosc.io>
X-Sender: jeffbai@aosc.io
X-Spamd-Result: default: False [-0.10 / 10.00]; MIME_GOOD(-0.10)[text/plain];
 RCVD_TLS_ALL(0.00)[]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 ASN(0.00)[asn:16276, ipnet:51.83.0.0/16, country:FR];
 MIME_TRACE(0.00)[0:+]; FROM_NO_DN(0.00)[];
 FUZZY_RATELIMITED(0.00)[rspamd.com];
 SPFBL_URIBL_EMAIL_FAIL(0.00)[sakiiily.aosc.io:server
 fail,chenx97.aosc.io:server fail,jeffbai.aosc.io:server
 fail,fsf.live.com:server fail,grub-devel.gnu.org:server
 fail,cyan.cyano.uk:server fail,20241115100403.6305-1-jeffbai.aosc.io:server
 fail]; MID_RHS_MATCH_FROM(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 MISSING_XM_UA(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCPT_COUNT_TWO(0.00)[2]; TO_DN_ALL(0.00)[];
 RCVD_COUNT_ONE(0.00)[1]
X-Rspamd-Server: nf1.mymailcheap.com
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 176DB40085
Received-SPF: pass client-ip=217.182.119.155; envelope-from=jeffbai@aosc.io;
 helo=relay3.mymailcheap.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgQXZuaXNoLAoK5ZyoIDIwMjQtMTEtMTggMTQ6NTTvvIxBdm5pc2ggQ2hvdWhhbiDlhpnpgZPv
vJoKPj4gTWVzc2FnZTogMQo+PiBEYXRlOiBGcmksIDE1IE5vdiAyMDI0IDE4OjA0OjAzICswODAw
Cj4+IEZyb206IE1pbmdjb25nIEJhaSA8amVmZmJhaUBhb3NjLmlvPgo+PiBUbzogZ3J1Yi1kZXZl
bEBnbnUub3JnCj4+IENjOiBzYWtpaWlseUBhb3NjLmlvLCBjeWFuQGN5YW5vLnVrLCBjaGVueDk3
QGFvc2MuaW8sIGplZmZiYWlAYW9zYy5pbywKPj4gCWZzZkBsaXZlLmNvbQo+PiBTdWJqZWN0OiBb
UEFUQ0hdIG1lbnU6IGFkZCBHUlVCX1JJR0hUX1RPX1NFTEVDVCB0byB0b2dnbGUKPj4gCXNlbGVj
dC1ieS1yaWdodC1hcnJvdy1rZXkKPj4gTWVzc2FnZS1JRDogPDIwMjQxMTE1MTAwNDAzLjYzMDUt
MS1qZWZmYmFpQGFvc2MuaW8+Cj4+IAo+PiBOb3JtYWxseSwgR1JVQiBhbGxvd3MgdXNpbmcgYSBj
b21iaW5hdGlvbiBvZiB0aGUgUmV0dXJuL0VudGVyIChgXG4nIAo+PiBhbmQKPj4gYFxyJyksIEN0
cmwtRiwgYW5kIHRoZSByaWdodCBhcnJvdyBrZXkgdG8gc2VsZWN0IGEgbWVudSBpdGVtLiBIb3dl
dmVyLCAKPj4gb24KPj4gc29tZSBrZXlib2FyZHMgKGVzcGVjaWFsbHkgdGhvc2UgaGFsZi1oZWln
aHQgYXJyb3cga2V5cyBmb3VuZCBvbiAKPj4gbGFwdG9wCj4+IGNvbXB1dGVycyksIGl0IGlzIHZl
cnkgZWFzeSB0byBhY2NpZGVudGFsbHkgc2VsZWN0IGEgbWVudSBpdGVtIHdoZW4gCj4+IHRoZQo+
PiB1c2VyIG1lYW50IHRvIHByZXNzIHRoZSB1cC9kb3duIGFycm93IGtleS4KPj4gCj4+IEltcGxl
bWVudCBhbiBHUlVCX1JJR0hUX1RPX1NFTEVDVCBvcHRpb24gKGJvb2xlYW4pIHRvIGVuYWJsZS9k
aXNhYmxlIAo+PiByaWdodAo+PiBhcnJvdyBrZXkgZm9yIHNlbGVjdGluZyBtZW51IGl0ZW1zLgo+
PiAKPj4gQ28tZGV2ZWxvcGVkLWJ5OiBNYWcgTWVsbCA8c2FraWlpbHlAYW9zYy5pbz4KPj4gU2ln
bmVkLW9mZi1ieTogTWluZ2NvbmcgQmFpIDxqZWZmYmFpQGFvc2MuaW8+Cj4+IC0tLQo+PiAgZG9j
cy9ncnViLnRleGkgICAgICAgICAgIHwgIDQgKysrKwo+PiAgZ3J1Yi1jb3JlL25vcm1hbC9tZW51
LmMgIHwgMjAgKysrKysrKysrKysrKysrKystLS0KPj4gIHV0aWwvZ3J1Yi1ta2NvbmZpZy5pbiAg
ICB8ICAzICsrLQo+PiAgdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIHwgIDYgKysrKysrCj4+ICA0
IGZpbGVzIGNoYW5nZWQsIDI5IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4+IAo+PiBk
aWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQo+PiBpbmRleCBhY2Y2
ZjQ0MjguLjdhZTRmNDg4NiAxMDA2NDQKPj4gLS0tIGEvZG9jcy9ncnViLnRleGkKPj4gKysrIGIv
ZG9jcy9ncnViLnRleGkKPj4gQEAgLTE1OTMsNiArMTU5MywxMCBAQCBUaGlzIG9wdGlvbiBtYXkg
YmUgc2V0IHRvIGEgbGlzdCBvZiBHUlVCIG1vZHVsZQo+PiBuYW1lcyBzZXBhcmF0ZWQgYnkgc3Bh
Y2VzLgo+PiAgRWFjaCBtb2R1bGUgd2lsbCBiZSBsb2FkZWQgYXMgZWFybHkgYXMgcG9zc2libGUs
IGF0IHRoZSBzdGFydCBvZgo+PiAgQGZpbGV7Z3J1Yi5jZmd9Lgo+PiAKPj4gK0BpdGVtIEdSVUJf
UklHSFRfVE9fU0VMRUNUCj4+ICtUaGlzIG9wdGlvbiBtYXkgYmUgc2V0IHRvIHNwZWNpZnkgd2hl
dGhlciB0aGUgcmlnaHQgYXJyb3cga2V5IG1heSBiZSAKPj4gdXNlZAo+PiArdG8gbWFrZSBhIHNl
bGVjdGlvbi4gVGhpcyBvcHRpb24gZGVmYXVsdHMgdG8gQHNhbXB7dHJ1ZX0uCj4+ICsKPj4gIEBl
bmQgdGFibGUKPj4gCj4+ICBUaGUgZm9sbG93aW5nIG9wdGlvbnMgYXJlIHN0aWxsIGFjY2VwdGVk
IGZvciBjb21wYXRpYmlsaXR5IHdpdGggCj4+IGV4aXN0aW5nCj4+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbm9ybWFsL21lbnUuYyBiL2dydWItY29yZS9ub3JtYWwvbWVudS5jCj4+IGluZGV4IDZh
OTBlMDkxZi4uNzg1NjZiMjY0IDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUvbm9ybWFsL21lbnUu
Ywo+PiArKysgYi9ncnViLWNvcmUvbm9ybWFsL21lbnUuYwo+PiBAQCAtMzIsNiArMzIsNyBAQAo+
PiAgI2luY2x1ZGUgPGdydWIvc2NyaXB0X3NoLmg+Cj4+ICAjaW5jbHVkZSA8Z3J1Yi9nZnh0ZXJt
Lmg+Cj4+ICAjaW5jbHVkZSA8Z3J1Yi9kbC5oPgo+PiArI2luY2x1ZGUgPGdydWIvZW52Lmg+Cj4+
IAo+PiAgLyogVGltZSB0byBkZWxheSBhZnRlciBkaXNwbGF5aW5nIGFuIGVycm9yIG1lc3NhZ2Ug
YWJvdXQgYSAKPj4gZGVmYXVsdC9mYWxsYmFjawo+PiAgICAgZW50cnkgZmFpbGluZyB0byBib290
LiAgKi8KPj4gQEAgLTU3OSwxMSArNTgwLDE2IEBAIHJ1bl9tZW51IChncnViX21lbnVfdCBtZW51
LCBpbnQgbmVzdGVkLCBpbnQKPj4gKmF1dG9fYm9vdCwgaW50ICpub3RpZnlfYm9vdCkKPj4gICAg
aW50IGRlZmF1bHRfZW50cnksIGN1cnJlbnRfZW50cnk7Cj4+ICAgIGludCB0aW1lb3V0Owo+PiAg
ICBlbnVtIHRpbWVvdXRfc3R5bGUgdGltZW91dF9zdHlsZTsKPj4gKyAgYm9vbCByaWdodF90b19z
ZWxlY3Q7Cj4+IAo+PiAgICAqbm90aWZ5X2Jvb3QgPSAxOwo+PiAKPj4gICAgZGVmYXVsdF9lbnRy
eSA9IGdldF9lbnRyeV9udW1iZXIgKG1lbnUsICJkZWZhdWx0Iik7Cj4+IAo+PiArICAvKiBSZWFk
IGlmIHRoZSByaWdodCBhcnJvdyBrZXkgaXMgZW5hYmxlZCBmb3Igc2VsZWN0aW9uLiBEZWZhdWx0
IHRvIAo+PiBgdHJ1ZScKPj4gKyAgICAgaWYgdW5zZXQuICovCj4gCj4gSGkgTWluZ2NvbmcsCj4g
Cj4gUGxlYXNlIG1ha2UgdGhpcyBtdWx0aWxpbmUgY29tbWVudCBhcyBwZXIgR05VIEdSVUIgY29k
aW5nIHN0YW5kYXJkcy4gCj4gU29tZXRoaW5nIGxpa2UKPiAKPiAvKgo+ICAqIHh4eHh4eHh4Cj4g
ICogeHh4eHh4eHgKPiAgKi8KPiAKPiAKCk5vdGVkLgoKPj4gKyAgcmlnaHRfdG9fc2VsZWN0ID0g
Z3J1Yl9lbnZfZ2V0X2Jvb2wgKCJyaWdodF90b19zZWxlY3QiLCB0cnVlKTsKPj4gKwo+PiAgICAv
KiBJZiBERUZBVUxUX0VOVFJZIGlzIG5vdCB3aXRoaW4gdGhlIG1lbnUgZW50cmllcywgZmFsbCBi
YWNrIHRvCj4+ICAgICAgIHRoZSBmaXJzdCBlbnRyeS4gICovCj4+ICAgIGlmIChkZWZhdWx0X2Vu
dHJ5IDwgMCB8fCBkZWZhdWx0X2VudHJ5ID49IG1lbnUtPnNpemUpCj4+IEBAIC03NjIsOSArNzY4
LDE3IEBAIHJ1bl9tZW51IChncnViX21lbnVfdCBtZW51LCBpbnQgbmVzdGVkLCBpbnQKPj4gKmF1
dG9fYm9vdCwgaW50ICpub3RpZnlfYm9vdCkKPj4gIAkgICAgY2FzZSAnXHInOgo+PiAgCSAgICBj
YXNlIEdSVUJfVEVSTV9LRVlfUklHSFQ6Cj4+ICAJICAgIGNhc2UgR1JVQl9URVJNX0NUUkwgfCAn
Zic6Cj4+IC0JICAgICAgbWVudV9maW5pICgpOwo+PiAtICAgICAgICAgICAgICAqYXV0b19ib290
ID0gMDsKPj4gLQkgICAgICByZXR1cm4gY3VycmVudF9lbnRyeTsKPj4gKwkgICAgICAvKiBSaWdo
dCBhcnJvdyBrZXkgdG8gc2VsZWN0IG9ubHkgd2hlbiBib29sZWFuIHZhbHVlCj4+ICsJCSBgcmln
aHRfdG9fc2VsZWN0JyBpcyBzZXQgdG8gYHRydWUnIG9yIG5vdCBzcGVjaWZpZWQKPj4gKwkJIChk
ZWZhdWx0cyB0byBgdHJ1ZScpLiAqLwo+IAo+IFNhbWUgYXMgY29tbWVudGVkIGVhcmxpZXIhCj4g
Cj4+ICsJICAgICAgaWYgKChjICE9IEdSVUJfVEVSTV9LRVlfUklHSFQpIHx8Cj4+ICsJCSAgcmln
aHRfdG9fc2VsZWN0KQo+PiArCQl7Cj4+ICsJCSAgbWVudV9maW5pICgpOwo+PiArCQkgICphdXRv
X2Jvb3QgPSAwOwo+PiArCQkgIHJldHVybiBjdXJyZW50X2VudHJ5Owo+PiArCQl9Cj4+ICsJICAg
ICAgYnJlYWs7Cj4gCj4gVGhpcyBhbHNvIHNlZW1zIGxpdHRsZSBvZmYgb24gY29kaW5nIHN0eWxl
Lgo+IFRoYW5rIHlvdSEKCkdvdCBpdC4gSSB3aWxsIHNlbmQgYSB2MiBwYXRjaCBpbiBhIGJpdCwg
dGhhbmtzIGZvciB5b3VyIHJldmlldyEKCkJlc3QgUmVnYXJkcywKTWluZ2NvbmcgQmFpCj4gCj4g
UmVnYXJkcywKPiBBdm5pc2ggQ2hvdWhhbgo+IAo+IAo+PiAKPj4gIAkgICAgY2FzZSBHUlVCX1RF
Uk1fRVNDOgo+PiAgCSAgICAgIGlmIChuZXN0ZWQpCj4+IGRpZmYgLS1naXQgYS91dGlsL2dydWIt
bWtjb25maWcuaW4gYi91dGlsL2dydWItbWtjb25maWcuaW4KPj4gaW5kZXggNzNhOTczYjI1Li5i
MTViZmMxM2EgMTAwNjQ0Cj4+IC0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgo+PiArKysgYi91
dGlsL2dydWItbWtjb25maWcuaW4KPj4gQEAgLTI1NCw3ICsyNTQsOCBAQCBleHBvcnQgR1JVQl9E
RUZBVUxUIFwKPj4gICAgR1JVQl9FTkFCTEVfQ1JZUFRPRElTSyBcCj4+ICAgIEdSVUJfQkFEUkFN
IFwKPj4gICAgR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNUIFwKPj4gLSAgR1JVQl9ESVNBQkxFX1NV
Qk1FTlUKPj4gKyAgR1JVQl9ESVNBQkxFX1NVQk1FTlUgXAo+PiArICBHUlVCX1JJR0hUX1RPX1NF
TEVDVAo+PiAKPj4gIGlmIHRlc3QgIngke2dydWJfY2ZnfSIgIT0gIngiOyB0aGVuCj4+ICAgIHJt
IC1mICIke2dydWJfY2ZnfS5uZXciCj4+IGRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8wMF9oZWFk
ZXIuaW4gYi91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KPj4gaW5kZXggNWUxN2E5ZGI0Li4wYWRm
ODQwMTkgMTAwNjQ0Cj4+IC0tLSBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgo+PiArKysgYi91
dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KPj4gQEAgLTM3LDYgKzM3LDcgQEAgaWYgWyAieCR7R1JV
Ql9ERUZBVUxUfSIgPSAieCIgXSA7IHRoZW4gCj4+IEdSVUJfREVGQVVMVD0wIDsgZmkKPj4gIGlm
IFsgIngke0dSVUJfREVGQVVMVH0iID0gInhzYXZlZCIgXSA7IHRoZW4gCj4+IEdSVUJfREVGQVVM
VD0nJHtzYXZlZF9lbnRyeX0nIDsgZmkKPj4gIGlmIFsgIngke0dSVUJfVElNRU9VVH0iID0gIngi
IF0gOyB0aGVuIEdSVUJfVElNRU9VVD01IDsgZmkKPj4gIGlmIFsgIngke0dSVUJfR0ZYTU9ERX0i
ID0gIngiIF0gOyB0aGVuIEdSVUJfR0ZYTU9ERT1hdXRvIDsgZmkKPj4gK2lmIFsgIngke0dSVUJf
UklHSFRfVE9fU0VMRUNUfSIgPSAieCIgXSA7IHRoZW4gCj4+IEdSVUJfUklHSFRfVE9fU0VMRUNU
PXRydWUgOyBmaQo+PiAKPj4gIGlmIFsgIngke0dSVUJfREVGQVVMVF9CVVRUT059IiA9ICJ4IiBd
IDsgdGhlbgo+PiBHUlVCX0RFRkFVTFRfQlVUVE9OPSIkR1JVQl9ERUZBVUxUIiA7IGZpCj4+ICBp
ZiBbICJ4JHtHUlVCX0RFRkFVTFRfQlVUVE9OfSIgPSAieHNhdmVkIiBdIDsgdGhlbgo+PiBHUlVC
X0RFRkFVTFRfQlVUVE9OPScke3NhdmVkX2VudHJ5fScgOyBmaQo+PiBAQCAtMzczLDMgKzM3NCw4
IEBAIGZpCj4+ICBpZiBbICJ4JHtHUlVCX0JBRFJBTX0iICE9ICJ4IiBdIDsgdGhlbgo+PiAgICBl
Y2hvICJiYWRyYW0gJHtHUlVCX0JBRFJBTX0iCj4+ICBmaQo+PiArCj4+ICsjIFdoZXRoZXIgdG8g
YWxsb3cgc2VsZWN0aW5nIHdpdGggdGhlIHJpZ2h0IGFycm93IGtleS4KPj4gK2NhdCA8PCBFT0YK
Pj4gK3NldCByaWdodF90b19zZWxlY3Q9JHtHUlVCX1JJR0hUX1RPX1NFTEVDVH0KPj4gK0VPRgo+
PiAtLQo+PiAyLjQ3LjAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3Jn
Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
