Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E85BC282DE
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 14:17:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsjNQ-0001hS-OV; Thu, 13 Mar 2025 10:17:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsjNO-0001e9-69
 for grub-devel@gnu.org; Thu, 13 Mar 2025 10:17:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsjNL-0007VL-1v
 for grub-devel@gnu.org; Thu, 13 Mar 2025 10:17:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57548 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2241906AblCMOR1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 15:17:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 15:17:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Subject: Re: [PATCH v3 08/10] util/grub-protect: Support NV index mode
Message-ID: <20250313141724.boszvdyzvvzdqdqw@tomti.i.net-space.pl>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-9-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250113030713.2119-9-glin@suse.com>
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

T24gTW9uLCBKYW4gMTMsIDIwMjUgYXQgMTE6MDc6MTFBTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gVGhpcyBjb21taXQgaW1wbGVtZW50cyB0aGUgbWlzc2luZyBOViBp
bmRleCBtb2RlIHN1cHBvcnQgaW4KPiAnZ3J1Yi1wcm90ZWN0Jy4gTlYgaW5kZXggbW9kZSBzdG9y
ZXMgdGhlIHNlYWxlZCBrZXkgaW4gdGhlIFRQTQo+IG5vbi12b2xhdGlsZSBtZW1vcnkgKE5WUkFN
KSBpbnN0ZWFkIG9mIGEgZmlsZS4gVGhlcmUgYXJlIHR3byBzdXBwb3J0ZWQKPiB0eXBlcyBvZiBU
UE0gaGFuZGxlcy4KPgo+IDEuIFBlcnNpc3RlbnQgaGFuZGxlICgweDgxMDAwMDAwfjB4ODFGRkZG
RkYpCj4gICAgVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQgKC0tdHBtMmtleSkgaXMgbm90IHN1cHBv
cnRlZCBkdWUgdG8gdGhlCj4gICAgbGltaXRhdGlvbiBvZiBwZXJzaXN0ZW50IGhhbmRsZXMuIFRo
aXMgJ2dydWItcHJvdGVjdCcgY29tbWFuZAo+ICAgIHNlYWxzIHRoZSBrZXkgaW50byB0aGUgcGVy
c2lzdGVudCBoYW5kbGUgMHg4MTAwMDAwMC4KCkl0IHNlZW1zIHRvIG1lIHRoZXNlIHR3byBzZW50
ZW5jZXMgYXJlIGNvbnRyYWRpY3Rpbmcgb25lIGFub3RoZXIuCkkgdGhpbmsgYXQgbGVhc3Qgb25l
IG9mIHRoZW0gc2hvdWxkIGJlIGV4cGFuZGVkIG9yIHJlcGhyYXNlZC4KCj4gICAjIGdydWItcHJv
dGVjdCBcCj4gICAgICAgLS1wcm90ZWN0b3I9dHBtMiBcCj4gICAgICAgLS1hY3Rpb249YWRkIFwK
PiAgICAgICAtLXRwbTItYmFuaz1zaGEyNTYgXAo+ICAgICAgIC0tdHBtMi1wY3JzPTcsMTEgXAo+
ICAgICAgIC0tdHBtMi1rZXlmaWxlPWx1a3Mta2V5IFwKPiAgICAgICAtLXRwbTItbnZpbmRleD0w
eDgxMDAwMDAwCj4KPiAyLiBOViBpbmRleCBoYW5kbGUgKDB4MTAwMDAwMH4weDFGRkZGRkYpCj4g
ICAgQm90aCBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCBhbmQgdGhlIHJhdyBmb3JtYXQgYXJlIHN1
cHBvcnRlZCBieSBOVgo+ICAgIGluZGV4IGhhbmRsZXMuIEhlcmUgaXMgdGhlICdncnViLXByb3Rl
Y3QnIGNvbW1hbmQgdG8gc2VhbCB0aGUga2V5IGluCj4gICAgVFBNIDIuMCBLZXkgRmlsZSBmb3Jt
YXQgaW50byB0aGUgTlYgaW5kZXggaGFuZGxlIDB4MTAwMDAwMC4KPgo+ICAgIyBncnViLXByb3Rl
Y3QgXAo+ICAgICAgIC0tcHJvdGVjdG9yPXRwbTIgXAo+ICAgICAgIC0tYWN0aW9uPWFkZCBcCj4g
ICAgICAgLS10cG0ya2V5IFwKPiAgICAgICAtLXRwbTItYmFuaz1zaGEyNTYgXAo+ICAgICAgIC0t
dHBtMi1wY3JzPTcsMTEgXAo+ICAgICAgIC0tdHBtMi1rZXlmaWxlPWx1a3Mta2V5IFwKPiAgICAg
ICAtLXRwbTItbnZpbmRleD0weDEwMDAwMDAKPgo+IEJlc2lkZXMgdGhlICdhZGQnIGFjdGlvbiwg
dGhlIGNvcnJlc3BvbmRpbmcgJ3JlbW92ZScgYWN0aW9uIGlzIGFsc28KPiBpbnRyb2R1Y2VkLiBU
byByZW1vdmUgdGhlIGRhdGEgZnJvbSBhIHBlcnNpc3RlbnQgb3IgTlYgaW5kZXggaGFuZGxlLAo+
IGp1c3QgdXNlICctLXRwbTItbnZpbmRleD1IQU5ETEUnIGNvbWJpbmluZyB3aXRoICctLXRwbTIt
ZXZpY3QnLiBUaGlzCj4gc2FtcGxlIGNvbW1hbmQgcmVtb3ZlcyB0aGUgZGF0YSBmcm9tIHRoZSBO
ViBpbmRleCBoYW5kbGUgMHgxMDAwMDAwLgo+Cj4gICAjIGdydWItcHJvdGVjdCBcCj4gICAgICAg
LS1wcm90ZWN0b3I9dHBtMiBcCj4gICAgICAgLS1hY3Rpb249cmVtb3ZlIFwKPiAgICAgICAtLXRw
bTItZXZpY3QgXAo+ICAgICAgIC0tdHBtMi1udmluZGV4PTB4MTAwMDAwMAo+Cj4gU2lnbmVkLW9m
Zi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJn
ZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgdXRpbC9ncnViLXByb3RlY3QuYyB8
IDM0MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLQo+ICAxIGZp
bGUgY2hhbmdlZCwgMjg3IGluc2VydGlvbnMoKyksIDU2IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAt
LWdpdCBhL3V0aWwvZ3J1Yi1wcm90ZWN0LmMgYi91dGlsL2dydWItcHJvdGVjdC5jCj4gaW5kZXgg
NWI3ZTk1MmY0Li40MGQ0YTNmYzUgMTAwNjQ0Cj4gLS0tIGEvdXRpbC9ncnViLXByb3RlY3QuYwo+
ICsrKyBiL3V0aWwvZ3J1Yi1wcm90ZWN0LmMKClsuLi5dCgo+ICtzdGF0aWMgZ3J1Yl9lcnJfdAo+
ICtwcm90ZWN0X3RwbTJfcmVtb3ZlIChwcm90ZWN0X2FyZ3NfdCAqYXJncykKPiArewo+ICAgIGdy
dWJfZXJyX3QgZXJyOwo+Cj4gLSAgaWYgKGFyZ3MtPnRwbTJfZXZpY3QgPT0gMCkKPiArICBpZiAo
YXJncy0+dHBtMl9ldmljdCA9PSBmYWxzZSkKCkkgYW0gT0sgd2l0aCBjaGFuZ2VzIGxpa2UgdGhp
cyBvbmUgYnV0IHRoZXkgc2hvdWxkIGJlIGRvY3VtZW50ZWQgaW4gdGhlCmNvbW1pdCBtZXNzYWdl
LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
