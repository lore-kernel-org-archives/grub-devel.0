Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03051C8302D
	for <grub-devel@archiver.kernel.org>; Mon, 30 Jun 2025 14:27:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uWFTI-0001Zv-6Z; Mon, 30 Jun 2025 10:27:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uWFTB-0001Yd-Hv
 for grub-devel@gnu.org; Mon, 30 Jun 2025 10:26:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uWFT6-0000fn-00
 for grub-devel@gnu.org; Mon, 30 Jun 2025 10:26:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44892 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1024319AblF3O0n (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 30 Jun 2025 16:26:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 30 Jun 2025 16:26:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 msuchanek@suse.com, mlewando@redhat.com, glin@suse.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com
Subject: Re: [PATCH v3 14/25] appended signatures: verification tests
Message-ID: <20250630142642.cvcg6ddjmpjbmgaf@tomti.i.net-space.pl>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
 <20250610155100.440044-15-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250610155100.440044-15-sudhakar@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.237, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMDk6MjA6NDhQTSArMDUzMCwgU3VkaGFrYXIgd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiBUaGVzZSB0ZXN0cyBh
cmUgcnVuIHRocm91Z2ggYWxsX2Z1bmN0aW9uYWxfdGVzdCBhbmQgdGVzdCBhIHJhbmdlCj4gb2Yg
Y29tbWFuZHMgYW5kIGJlaGF2aW91cnMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5z
IDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZh
bmJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBs
aW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+CgpUaG91Z2ggb25lIG5pdCBiZWxvdy4uLgoKPiAtLS0KPiAgZ3J1Yi1jb3JlL01h
a2VmaWxlLmNvcmUuZGVmICAgICAgICAgICAgICAgfCAgIDYgKwo+ICBncnViLWNvcmUvdGVzdHMv
YXBwZW5kZWRfc2lnbmF0dXJlX3Rlc3QuYyB8IDI1MCArKysrKysKPiAgZ3J1Yi1jb3JlL3Rlc3Rz
L2FwcGVuZGVkX3NpZ25hdHVyZXMuaCAgICAgfCA5NzUgKysrKysrKysrKysrKysrKysrKysrKwo+
ICBncnViLWNvcmUvdGVzdHMvbGliL2Z1bmN0aW9uYWxfdGVzdC5jICAgICB8ICAgMSArCj4gIDQg
ZmlsZXMgY2hhbmdlZCwgMTIzMiBpbnNlcnRpb25zKCspCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvdGVzdHMvYXBwZW5kZWRfc2lnbmF0dXJlX3Rlc3QuYwo+ICBjcmVhdGUgbW9kZSAx
MDA2NDQgZ3J1Yi1jb3JlL3Rlc3RzL2FwcGVuZGVkX3NpZ25hdHVyZXMuaAo+Cj4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZgo+IGluZGV4IDIzMmU5N2EzNy4uY2ExMWIzMzc5IDEwMDY0NAo+IC0tLSBhL2dydWItY29y
ZS9NYWtlZmlsZS5jb3JlLmRlZgo+ICsrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+
IEBAIC0yMTk0LDYgKzIxOTQsMTIgQEAgbW9kdWxlID0gewo+ICAgIGNvbW1vbiA9IHRlc3RzL3Nl
dGptcF90ZXN0LmM7Cj4gIH07Cj4KPiArbW9kdWxlID0gewo+ICsgIG5hbWUgPSBhcHBlbmRlZF9z
aWduYXR1cmVfdGVzdDsKPiArICBjb21tb24gPSB0ZXN0cy9hcHBlbmRlZF9zaWduYXR1cmVfdGVz
dC5jOwo+ICsgIGNvbW1vbiA9IHRlc3RzL2FwcGVuZGVkX3NpZ25hdHVyZXMuaDsKPiArfTsKPiAr
Cj4gIG1vZHVsZSA9IHsKPiAgICBuYW1lID0gc2lnbmF0dXJlX3Rlc3Q7Cj4gICAgY29tbW9uID0g
dGVzdHMvc2lnbmF0dXJlX3Rlc3QuYzsKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3Rlc3RzL2Fw
cGVuZGVkX3NpZ25hdHVyZV90ZXN0LmMgYi9ncnViLWNvcmUvdGVzdHMvYXBwZW5kZWRfc2lnbmF0
dXJlX3Rlc3QuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi5kNDM3
NTFiZWUKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL3Rlc3RzL2FwcGVuZGVkX3Np
Z25hdHVyZV90ZXN0LmMKPiBAQCAtMCwwICsxLDI1MCBAQAo+ICsvKgo+ICsgKiAgR1JVQiAgLS0g
IEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgo+ICsgKiAgQ29weXJpZ2h0IChDKSAyMDIwLCAyMDIy
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgo+ICsgKiAgQ29weXJpZ2h0IChDKSAyMDIw
LCAyMDIyLCAyMDI1IElCTSBDb3Jwb3JhdGlvbgo+ICsgKgo+ICsgKiAgR1JVQiBpcyBmcmVlIHNv
ZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cj4gKyAqICBpdCB1
bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxp
c2hlZCBieQo+ICsgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNp
b24gMyBvZiB0aGUgTGljZW5zZSwgb3IKPiArICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVy
IHZlcnNpb24uCj4gKyAqCj4gKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRo
YXQgaXQgd2lsbCBiZSB1c2VmdWwsCj4gKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdp
dGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgo+ICsgKiAgTUVSQ0hBTlRBQklMSVRZ
IG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQo+ICsgKiAgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KPiArICoKPiArICogIFlv
dSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlCj4gKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5n
bnUub3JnL2xpY2Vuc2VzLz4uCj4gKyAqLwo+ICsKPiArI2luY2x1ZGUgPGdydWIvdGltZS5oPgo+
ICsjaW5jbHVkZSA8Z3J1Yi9taXNjLmg+Cj4gKyNpbmNsdWRlIDxncnViL2RsLmg+Cj4gKyNpbmNs
dWRlIDxncnViL2NvbW1hbmQuaD4KPiArI2luY2x1ZGUgPGdydWIvZW52Lmg+Cj4gKyNpbmNsdWRl
IDxncnViL3Rlc3QuaD4KPiArI2luY2x1ZGUgPGdydWIvbW0uaD4KPiArI2luY2x1ZGUgPGdydWIv
cHJvY2ZzLmg+Cj4gKyNpbmNsdWRlIDxncnViL2ZpbGUuaD4KPiArCj4gKyNpbmNsdWRlICJhcHBl
bmRlZF9zaWduYXR1cmVzLmgiCj4gKwo+ICtHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7Cj4g
Kwo+ICsjZGVmaW5lIFBST0NfRklMRShpZGVudGlmaWVyLCBmaWxlX25hbWUpICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgXAo+ICsgIHN0YXRpYyBjaGFyICpnZXRfIyNpZGVudGlm
aWVyIChncnViX3NpemVfdCAqc3opICAgICAgICAgICAgICAgICAgICAgICAgICAgXAo+ICsgIHsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgXAo+ICsgICAgY2hhciAqcmV0OyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAo+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAo+ICsgICAgKnN6ID0gaWRlbnRpZmllciMjX2xlbjsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAo+ICsgICAgcmV0ID0gZ3J1Yl9tYWxsb2Mg
KCpzeik7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAo+
ICsgICAgaWYgKHJldCkgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgXAoKaWYgKHJldCAhPSBOVUxMKQoKPiArICAgICAgZ3J1Yl9t
ZW1jcHkgKHJldCwgaWRlbnRpZmllciwgKnN6KTsgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIFwKPiArICAgIHJldHVybiByZXQ7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKPiArICB9ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwK
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIFwKPiArICBzdGF0aWMgc3RydWN0IGdydWJfcHJvY2ZzX2Vu
dHJ5IGlkZW50aWZpZXIjI19lbnRyeSA9IHsgLm5hbWUgPSBmaWxlX25hbWUsIFwKPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLmdldF9j
b250ZW50cyA9IGdldF8jI2lkZW50aWZpZXIgfTsKCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
