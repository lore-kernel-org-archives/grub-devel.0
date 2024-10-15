Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F2E4D216B8
	for <grub-devel@archiver.kernel.org>; Tue, 15 Oct 2024 14:35:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0idz-0005oC-S3; Tue, 15 Oct 2024 10:35:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t0idw-0005j0-QU
 for grub-devel@gnu.org; Tue, 15 Oct 2024 10:35:25 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t0idv-0005bf-0K
 for grub-devel@gnu.org; Tue, 15 Oct 2024 10:35:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46816 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2171713AbkJOOfT (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Oct 2024 16:35:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Oct 2024 16:35:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] lockdown: Defer authorization for anything not in
 allowlist
Message-ID: <20241015143517.xz4l7ohgj3jgafx5@tomti.i.net-space.pl>
References: <20241011152304.453547-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241011152304.453547-1-julian.klode@canonical.com>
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

T24gRnJpLCBPY3QgMTEsIDIwMjQgYXQgMDU6MjM6MDRQTSArMDIwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBDb3B5IHRoZSBsaXN0IG9mIHRoaW5ncyB0aGF0IGRvIG5vdCBhZmZlY3Qg
c2VjdXJlIGJvb3Qgc3RhdGUgZnJvbQo+IHRoZSBzaGltX2xvY2sgdmVyaWZpZXIgdG8gdGhlIGxv
Y2tkb3duIHZlcmlmaWVyLCBhbmQgY2hhbmdlIHRoZSBjb2RlCj4gdGhlcmUgdG8gZGVmZXIgZm9y
IGFueXRoaW5nIG5vdCBpbiB0aGF0IGxpc3QsIHJhdGhlciB0aGFuIGtub3duCj4gaW1hZ2VzLgo+
Cj4gVGhpcyBwcmV2ZW50cyBub24tc2hpbS1sb2NrIHN5c3RlbXMgZnJvbSBnZXR0aW5nIHZ1bG5l
cmFiaWxpdGllcyBpbgo+IG5ld2x5IGFkZGVkIG9yIG1pc3NlZCAiaW5zZWN1cmUiIGZpbGUgdHlw
ZXMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBKdWxpYW4gQW5kcmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVA
Y2Fub25pY2FsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vbG9ja2Rvd24uYyB8IDUwICsr
KysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwg
MzAgaW5zZXJ0aW9ucygrKSwgMjAgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2tlcm4vbG9ja2Rvd24uYyBiL2dydWItY29yZS9rZXJuL2xvY2tkb3duLmMKPiBpbmRleCBh
ZjZkNDkzY2QuLjQ0YWM2ZmQ2YyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9sb2NrZG93
bi5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbG9ja2Rvd24uYwo+IEBAIC0zNSwyOCArMzUsMzgg
QEAgbG9ja2Rvd25fdmVyaWZpZXJfaW5pdCAoZ3J1Yl9maWxlX3QgaW8gX19hdHRyaWJ1dGVfXyAo
KHVudXNlZCkpLAo+Cj4gICAgc3dpdGNoICh0eXBlICYgR1JVQl9GSUxFX1RZUEVfTUFTSykKPiAg
ICAgIHsKPiAtICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfR1JVQl9NT0RVTEU6Cj4gLSAgICBjYXNl
IEdSVUJfRklMRV9UWVBFX0xJTlVYX0tFUk5FTDoKPiAtICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVf
TVVMVElCT09UX0tFUk5FTDoKPiAtICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfWEVOX0hZUEVSVklT
T1I6Cj4gLSAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0JTRF9LRVJORUw6Cj4gLSAgICBjYXNlIEdS
VUJfRklMRV9UWVBFX1hOVV9LRVJORUw6Cj4gLSAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1BMQU45
X0tFUk5FTDoKPiAtICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfTlRMRFI6Cj4gLSAgICBjYXNlIEdS
VUJfRklMRV9UWVBFX1RSVUVDUllQVDoKPiAtICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfRlJFRURP
UzoKPiAtICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfUFhFQ0hBSU5MT0FERVI6Cj4gLSAgICBjYXNl
IEdSVUJfRklMRV9UWVBFX1BDQ0hBSU5MT0FERVI6Cj4gLSAgICBjYXNlIEdSVUJfRklMRV9UWVBF
X0NPUkVCT09UX0NIQUlOTE9BREVSOgo+IC0gICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9FRklfQ0hB
SU5MT0FERURfSU1BR0U6Cj4gLSAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0FDUElfVEFCTEU6Cj4g
LSAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0RFVklDRV9UUkVFX0lNQUdFOgo+IC0gICAgY2FzZSBH
UlVCX0ZJTEVfVFlQRV9GT05UOgo+IC0gICAgICAqZmxhZ3MgPSBHUlVCX1ZFUklGWV9GTEFHU19E
RUZFUl9BVVRIOwo+IC0KPiAtICAgICAgLyogRmFsbCB0aHJvdWdoLiAqLwo+ICsgICAgLyogRmls
ZXMgdGhhdCBkbyBub3QgYWZmZWN0IHNlY3VyZWJvb3Qgc3RhdGUuICovCj4gKyAgICBjYXNlIEdS
VUJfRklMRV9UWVBFX05PTkU6Cj4gKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0xPT1BCQUNLOgo+
ICsgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9MSU5VWF9JTklUUkQ6Cj4gKyAgICBjYXNlIEdSVUJf
RklMRV9UWVBFX09QRU5CU0RfUkFNRElTSzoKPiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfWE5V
X1JBTURJU0s6Cj4gKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1NJR05BVFVSRToKPiArICAgIGNh
c2UgR1JVQl9GSUxFX1RZUEVfUFVCTElDX0tFWToKPiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVf
UFVCTElDX0tFWV9UUlVTVDoKPiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfUFJJTlRfQkxPQ0tM
SVNUOgo+ICsgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9URVNUTE9BRDoKPiArICAgIGNhc2UgR1JV
Ql9GSUxFX1RZUEVfR0VUX1NJWkU6Cj4gKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1pGU19FTkNS
WVBUSU9OX0tFWToKPiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfQ0FUOgo+ICsgICAgY2FzZSBH
UlVCX0ZJTEVfVFlQRV9IRVhDQVQ6Cj4gKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0NNUDoKPiAr
ICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfSEFTSExJU1Q6Cj4gKyAgICBjYXNlIEdSVUJfRklMRV9U
WVBFX1RPX0hBU0g6Cj4gKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0tFWUJPQVJEX0xBWU9VVDoK
PiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfUElYTUFQOgo+ICsgICAgY2FzZSBHUlVCX0ZJTEVf
VFlQRV9HUlVCX01PRFVMRV9MSVNUOgo+ICsgICAgY2FzZSBHUlVCX0ZJTEVfVFlQRV9DT05GSUc6
Cj4gKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX1RIRU1FOgo+ICsgICAgY2FzZSBHUlVCX0ZJTEVf
VFlQRV9HRVRURVhUX0NBVEFMT0c6Cj4gKyAgICBjYXNlIEdSVUJfRklMRV9UWVBFX0ZTX1NFQVJD
SDoKPiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfTE9BREVOVjoKPiArICAgIGNhc2UgR1JVQl9G
SUxFX1RZUEVfU0FWRUVOVjoKPiArICAgIGNhc2UgR1JVQl9GSUxFX1RZUEVfVkVSSUZZX1NJR05B
VFVSRToKPiArICAgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CgpJbnN0ZWFkIG9mIGtlZXBpbmcg
dGhlIHNhbWUgbGlzdCBpbiBib3RoIHBsYWNlcyB3b3VsZCBub3QgaXQgYmUgZWFzaWVyCnRvIGhh
dmUgYSBmdW5jIGluIGdydWItY29yZS9rZXJuL2xvY2tkb3duLmMgd2hpY2ggcmV0dXJucyBhIGJv
b2wgYW5kIGlzCmNhbGxlZCBmcm9tIGJvdGggZ3J1Yi1jb3JlL2tlcm4vbG9ja2Rvd24uYyBhbmQg
Z3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmM/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
