Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F14ACCD192
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 14:08:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v92Au-00065S-IR; Wed, 15 Oct 2025 10:08:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v92Ar-00064t-9h
 for grub-devel@gnu.org; Wed, 15 Oct 2025 10:08:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v92Ag-0001A9-SY
 for grub-devel@gnu.org; Wed, 15 Oct 2025 10:08:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46000 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2148864AblJOOIB (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 15 Oct 2025 16:08:01 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 15 Oct 2025 16:08:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] ieee1275: Use net config for boot location instead of
 firmware bootpath
Message-ID: <20251015140800.qa7xoafvzppy6anh@tomti.i.net-space.pl>
References: <20251013065224.41388-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013065224.41388-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDI6NTI6MjRQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBPbiBuZXR3b3JrIGJvb3RzLCBncnViX2llZWUxMjc1X25l
dF9jb25maWcoKSBpcyB1c2VkIHRvIGRldGVybWluZSB0aGUKPiBib290IGRldmljZSwgYnV0IHRo
ZSBwYXRoIGNvbnRpbnVlcyB0byBiZSB0YWtlbiBmcm9tIHRoZSBPcGVuIEZpcm13YXJlCj4gL2No
b3Nlbi9ib290cGF0aCBwcm9wZXJ0eS4gVGhpcyBhc3N1bWVzIHRoZSBkZXZpY2Ugbm9kZSBmb2xs
b3dzIHRoZQo+IGdlbmVyaWMgSUVFRS0xMjc1IHN5bnRheCwgd2hpY2ggaXMgbm90IGFsd2F5cyB0
aGUgY2FzZS4gRGlmZmVyZW50Cj4gZHJpdmVycyBtYXkgZXh0ZW5kIG9yIHJlZGVmaW5lIHRoZSBm
b3JtYXQsIGFuZCBHUlVCIG1heSB0aGVuCj4gbWlzaW50ZXJwcmV0IHRoZSBhcmd1bWVudCBhcyBh
IGZpbGVuYW1lIGFuZCBzZXQgJHByZWZpeCBpbmNvcnJlY3RseS4KPgo+IFRoZSBnZW5lcmljIE9w
ZW4gRmlybXdhcmUgZGV2aWNlIHBhdGggZm9ybWF0IGlzOgo+Cj4gICBkZXZpY2UtbmFtZVs6ZGV2
aWNlLWFyZ3VtZW50XQo+ICAgZGV2aWNlLWFyZ3VtZW50IDo9IFtwYXJ0aXRpb25dWyxbZmlsZW5h
bWVdXQo+Cj4gRm9yIGV4YW1wbGUsIGEgYm9vdHBhdGggc3VjaCBhczoKPgo+ICAgL3ZkZXZpY2Uv
bC1sYW5AMzAwMDAwMDI6c3BlZWQ9YXV0byxkdXBsZXg9YXV0bywxLjIuMjQzLjM0NSwsOS44Ljc2
LjU0MywxLjIuMzQuNSw1LDUsMjU1LjI1NS4yNTUuMCw1MTIKPgo+IGRvZXMgbm90IGZvbGxvdyB0
aGlzIGZvcm0uIFRoZSBzZWN0aW9uIGFmdGVyIHRoZSBjb2xvbiAodGhlCj4gZGV2aWNlLWFyZ3Vt
ZW50KSBjb250YWlucyBkcml2ZXItc3BlY2lmaWMgb3B0aW9ucyBhbmQgbmV0d29yawo+IHBhcmFt
ZXRlcnMsIG5vdCBhIHZhbGlkIGZpbGVuYW1lLiBHUlVCIGludGVycHJldHMgdGhpcyBzdHJpbmcg
YXMgYQo+IGZpbGVuYW1lLCB3aGljaCByZXN1bHRzIGluICRwcmVmaXggYmVpbmcgc2V0IHRvICIv
IiwgZWZmZWN0aXZlbHkgbG9zaW5nCj4gdGhlIGludGVuZGVkIGJvb3QgZGlyZWN0b3J5Lgo+Cj4g
VGhlIGZpcm13YXJlIGlzIG5vdCBhdCBmYXVsdCBoZXJlLCBzaW5jZSBpbnRlcnByZXRhdGlvbiBv
ZiBkZXZpY2Ugbm9kZXMKPiBpcyBkcml2ZXItc3BlY2lmaWMuIEluc3RlYWQsIEdSVUIgc2hvdWxk
IHVzZSB0aGUgZmlsZW5hbWUgcHJvdmlkZWQgaW4KPiB0aGUgY2FjaGVkIERIQ1AgcGFja2V0LCB3
aGljaCBpcyBjb25zaXN0ZW50IGFuZCByZWxpYWJsZS4gVGhpcyBpcyBhbHNvCj4gdGhlIHNhbWUg
bWVjaGFuaXNtIGFscmVhZHkgdXNlZCBvbiBVRUZJIGFuZCBsZWdhY3kgQklPUyBwbGF0Zm9ybXMu
Cj4KPiBUaGlzIHBhdGNoIHVwZGF0ZXMgZ3J1Yl9tYWNoaW5lX2dldF9ib290bG9jYXRpb24oKSB0
byBwcmVmZXIgdGhlIHJlc3VsdAo+IGZyb20gZ3J1Yl9pZWVlMTI3NV9uZXRfY29uZmlnKCkgd2hl
biBjb21wbGV0ZSwgYW5kIG9ubHkgZmFsbCBiYWNrIHRvIHRoZQo+IGZpcm13YXJlIGJvb3RwYXRo
IG90aGVyd2lzZS4KPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNl
LmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIHwgMjggKysrKysr
KysrKysrKysrKysrKysrLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMjEgaW5zZXJ0aW9ucygr
KSwgNyBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3
NS9pbml0LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPiBpbmRleCBhNTU4NmY4
NWIuLjg4OTNhODgxZCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0
LmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPiBAQCAtMTQ5LDkgKzE0
OSwxMSBAQCB2b2lkICgqZ3J1Yl9pZWVlMTI3NV9uZXRfY29uZmlnKSAoY29uc3QgY2hhciAqZGV2
LCBjaGFyICoqZGV2aWNlLCBjaGFyICoqcGF0aCwKPiAgdm9pZAo+ICBncnViX21hY2hpbmVfZ2V0
X2Jvb3Rsb2NhdGlvbiAoY2hhciAqKmRldmljZSwgY2hhciAqKnBhdGgpCj4gIHsKPiAtICBjaGFy
ICpib290cGF0aDsKPiArICBjaGFyICpib290cGF0aCA9IE5VTEw7CgpUaGlzLi4uCgo+ICAgIGNo
YXIgKmZpbGVuYW1lOwo+IC0gIGNoYXIgKnR5cGU7Cj4gKyAgY2hhciAqdHlwZSA9IE5VTEw7Cgou
Li4gYW5kIHRoaXMgY2hhbmdlIGRvIG5vdCBzZWVtIHRvIGJlIG5lZWRlZC4KCk90aGVyd2lzZSBw
YXRjaCBMR1RNLCBzbywgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Li4uCgpJIGNhbiBmaXggdGhlc2VzIHR3byBtaW5vciBpc3N1ZXMgZm9yIHlvdS4K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
