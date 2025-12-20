Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F85DD78797
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 13:15:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWwnF-0001xX-Sn; Sat, 20 Dec 2025 08:14:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWwnD-0001xK-4O
 for grub-devel@gnu.org; Sat, 20 Dec 2025 08:14:43 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWwnB-0002HI-58
 for grub-devel@gnu.org; Sat, 20 Dec 2025 08:14:42 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47592 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S997990AblLTNOk (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Dec 2025 14:14:40 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Dec 2025 14:14:39 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: sridharm@linux.ibm.com, grub-devel@gnu.org, phcoder@gmail.com,
 sudhakar@linux.ibm.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, alec.r.brown@oracle.com
Subject: Re: [PATCH v2] normal/menu_entry: Add grub_calloc failure check
Message-ID: <20251220131439.trdg4ssoc6j4ruxw@tomti.i.net-space.pl>
References: <mailman.4226.1764658927.1191.grub-devel@gnu.org>
 <cfa67f5874480badb9833ec318234316@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cfa67f5874480badb9833ec318234316@linux.ibm.com>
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

T24gVHVlLCBEZWMgMDIsIDIwMjUgYXQgMTE6MDM6MTJQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gT24gMjAyNS0xMi0wMiAxMjozMiwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcg
d3JvdGU6Cj4gPiBNZXNzYWdlOiAzCj4gPiBEYXRlOiBUdWUsICAyIERlYyAyMDI1IDEyOjMxOjQ4
ICswNTMwCj4gPiBGcm9tOiBTcmlkaGFyIE1hcmtvbmRhIDxzcmlkaGFybUBsaW51eC5pYm0uY29t
Pgo+ID4gVG86IGdydWItZGV2ZWxAZ251Lm9yZwo+ID4gQ2M6IGRhbmllbC5raXBlckBvcmFjbGUu
Y29tLCBwaGNvZGVyQGdtYWlsLmNvbSwKPiA+IAlzdWRoYWthckBsaW51eC5pYm0uY29tLCBzdGVm
YW5iQGxpbnV4LmlibS5jb20sIG5heW5hQGxpbnV4LmlibS5jb20sCj4gPiAJc3JpZGhhcm1AbGlu
dXguaWJtLmNvbSwgc3NyaXNoQGxpbnV4LmlibS5jb20KPiA+IFN1YmplY3Q6IFtQQVRDSCB2Ml0g
bm9ybWFsL21lbnVfZW50cnk6IEFkZCBncnViX2NhbGxvYyBmYWlsdXJlIGNoZWNrCj4gPiBNZXNz
YWdlLUlEOiA8MjAyNTEyMDIwNzAxNDguMzUyMDItMS1zcmlkaGFybUBsaW51eC5pYm0uY29tPgo+
ID4KPiA+IEFkZCBhIE5VTEwgY2hlY2sgdG8gcHJldmVudCBmYWlsdXJlIGZyb20gZ3J1Yl9jYWxs
b2MgaW4gdXBkYXRlX3NjcmVlbi4KPiA+IFRoaXMgc3RvcHMgcG9zc2libGUgTlVMTCBwb2ludGVy
IGRlcmVmZXJlbmNlIGFuZCBhdm9pZHMgdW5leHBlY3RlZAo+ID4gYmVoYXZpb3IuCj4gPgo+ID4g
U2lnbmVkLW9mZi1ieTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1AbGludXguaWJtLmNvbT4K
PiA+IC0tLQo+ID4gIGdydWItY29yZS9ub3JtYWwvbWVudV9lbnRyeS5jIHwgOCArKysrKystLQo+
ID4gIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gPgo+
ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9ub3JtYWwvbWVudV9lbnRyeS5jCj4gPiBiL2dydWIt
Y29yZS9ub3JtYWwvbWVudV9lbnRyeS5jCj4gPiBpbmRleCA4YjBkMTdlM2YuLjQxMWIwYWQ1MyAx
MDA2NDQKPiA+IC0tLSBhL2dydWItY29yZS9ub3JtYWwvbWVudV9lbnRyeS5jCj4gPiArKysgYi9n
cnViLWNvcmUvbm9ybWFsL21lbnVfZW50cnkuYwo+ID4gQEAgLTI5NSw4ICsyOTUsMTIgQEAgdXBk
YXRlX3NjcmVlbiAoc3RydWN0IHNjcmVlbiAqc2NyZWVuLCBzdHJ1Y3QKPiA+IHBlcl90ZXJtX3Nj
cmVlbiAqdGVybV9zY3JlZW4sCj4gPgo+ID4gIAkgIHBvcyA9IGxpbmVwLT5wb3MgKyAodGVybV9z
Y3JlZW4gLSBzY3JlZW4tPnRlcm1zKTsKPiA+Cj4gPiAtCSAgaWYgKCEqcG9zKQo+ID4gLQkgICAg
KnBvcyA9IGdydWJfY2FsbG9jIChsaW5lcC0+bGVuICsgMSwgc2l6ZW9mICgqKnBvcykpOwo+ID4g
KwkgIGlmICgqcG9zID09IE5VTEwpCj4gPiArCSAgICB7Cj4gPiArCSAgICAgICpwb3MgPSBncnVi
X2NhbGxvYyAobGluZXAtPmxlbiArIDEsIHNpemVvZiAoKipwb3MpKTsKPiA+ICsJICAgICAgaWYg
KCpwb3MgPT0gTlVMTCkKPiA+ICsJCXJldHVybjsKPgo+IEhpIFNyaWRoYXIsCj4gVGhhbmsgeW91
IHNvIG11Y2ggZm9yIHRoZSBwYXRjaCEKPgo+IEluIG15IG9waW5pb24sIHJldHVybmluZyBkdWUg
dG8gZ3J1Yl9jYWxsb2MgZmFpbHVyZSBtaWdodCBub3QgYmUgYSBnb29kIGlkZWEKPiBoZXJlIQo+
Cj4gVG8gbWUsIGl0IHNlZW1zIGdydWJfcHJpbnRfdWNzNF9tZW51KCkgYW5kIGl0cyBjb3JyZXNw
b25kaW5nIGZ1bmN0aW9ucyB3aGljaAo+IHVzZXMgJ3BvcycgYXMgYSBsYXN0IGFyZ3VtZW50IGhh
bmRsZXMgTlVMTCBwcm9wZXJseS4gU28gcmV0dXJuaW5nIGJhc2VkIG9uCj4gdGhpcyBhcmd1bWVu
dCBiZWluZyBOVUxMIG1pZ2h0IG5vdCBiZSBhIGdvb2QgaWRlYS4gVGhlcmUgYXJlIG90aGVyIHBh
cnRzIG9mCj4gdGhlIGNvZGUgaW4gR1JVQiB3aGVyZSBncnViX3ByaW50X3VjczRfbWVudSgpIGhh
cyBiZWVuIGNhbGxlZCB3aXRoIHRoaXMgbGFzdAo+IGFyZ3VtZW50IGFzIDAuCgpZZWFoLCBJIHRo
aW5rIEF2bmlzaCBpcyByaWdodC4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
