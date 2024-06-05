Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 887EBC25B76
	for <grub-devel@archiver.kernel.org>; Wed,  5 Jun 2024 12:40:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sEpw9-0006pi-TW; Wed, 05 Jun 2024 08:40:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sEpw7-0006p7-Ka
 for grub-devel@gnu.org; Wed, 05 Jun 2024 08:40:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sEpw6-0005oM-32
 for grub-devel@gnu.org; Wed, 05 Jun 2024 08:40:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35882 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S87111AbkFEMkD (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Jun 2024 14:40:03 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Jun 2024 14:40:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hector Cao <hector.cao@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1 1/1] Fix missing measurements on confidential
 computing enabled platform
Message-ID: <20240605124002.5no6enhsdc3zh57d@tomti.i.net-space.pl>
References: <20240603213622.1281778-1-hector.cao@canonical.com>
 <20240603213622.1281778-2-hector.cao@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240603213622.1281778-2-hector.cao@canonical.com>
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

T24gTW9uLCBKdW4gMDMsIDIwMjQgYXQgMTE6MzY6MjVQTSArMDIwMCwgSGVjdG9yIENhbyB3cm90
ZToKPiBUaGUgbWVhc3VyZW1lbnRzIGZvciBjb25maWRlbnRpYWwgY29tcHV0aW5nIGhhcyBiZWVu
IGludHJvZHVjZWQgaW4gdGhlIGNvbW1pdAo+IDRjNzY1NjViNiAoZWZpL3RwbTogQWRkIEVGSV9D
Q19NRUFTVVJFTUVOVF9QUk9UT0NPTCBzdXBwb3J0KS4gUmVjZW50bHkKPiB0aGlzIHBhdGNoIDMw
NzA4ZGZlMyAodHBtOiBEaXNhYmxlIHRoZSB0cG0gdmVyaWZpZXIgaWYgdGhlIFRQTSBkZXZpY2UK
PiBpcyBub3QgcHJlc2VudCkgaGFzIGJlZW4gaW50cm9kdWNlZCB0byBvcHRpbWl6ZSB0aGUgbWVt
b3J5IHVzYWdlIHdoZW4KPiBUUE0gZGV2aWNlIGlzIG5vdCBhdmFpbGFibGUgb24gdGhlIHBsYXRm
b3JtLiBUaGlzIHBhdGNoIHdpbGwgcHJldmVudCB0aGUKPiB0cG0gbW9kdWxlIHRvIGJlIGxvYWRl
ZCBvbiBjb25maWRlbnRpYWwgY29tcHV0aW5nIHBsYXRmb3JtIChmb3IgZXhhbXBsZQo+IEludGVs
IFREWCkgd2hlcmUgbm8gVFBNIGRldmljZSBpcyBhdmFpbGFibGUuCj4KPiBJbiB0aGlzIHBhdGNo
LCB3ZSBwcm9wb3NlIHRvIGxvYWQgdGhlIHRwbSBtb2R1bGUgZm9yIHRoaXMgdXNlIGNhc2UKPiBi
eSBnZW5lcmFsaXppbmcgdGhlIHRwbSBmZWF0dXJlIGRldGVjdGlvbiBpbiBvcmRlciB0byBjb3Zl
ciBDQyBwbGF0Zm9ybXMuCj4gQmFzaWNhbGx5LCBkbyB3ZSBpdCBieSBkZXRlY3RpbmcgdGhlIGF2
YWlsYWJpbGl0eSBvZiB0aGUgRUZJIHByb3RvY29sCj4gRUZJX0NDX01FQVNVUkVNRU5UX1BST1RP
Q09MLgo+Cj4gRml4ZXMgYnVnIDogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzY1ODIx
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBIZWN0b3IgQ2FvIDxoZWN0b3IuY2FvQGNhbm9uaWNhbC5jb20+
CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4gYnV0
IGEgbml0IGJlbG93Li4uCgo+IC0tLQo+ICBncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jIHwg
NyArKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Vm
aS90cG0uYwo+IGluZGV4IGYyNTBjMzBkYi4uNDA4NDVhZjdhIDEwMDY0NAo+IC0tLSBhL2dydWIt
Y29yZS9jb21tYW5kcy9lZmkvdHBtLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3Rw
bS5jCj4gQEAgLTI5Miw2ICsyOTIsMTMgQEAgZ3J1Yl90cG1fcHJlc2VudCAodm9pZCkKPiAgewo+
ICAgIGdydWJfZWZpX2hhbmRsZV90IHRwbV9oYW5kbGU7Cj4gICAgZ3J1Yl9lZmlfdWludDhfdCBw
cm90b2NvbF92ZXJzaW9uOwo+ICsgIGdydWJfZWZpX2NjX3Byb3RvY29sX3QgKmNjOwo+ICsKPiAr
ICAvKiBpZiBjb25maWRlbnRpYWwgY29tcHV0aW5nIG1lYXN1cmVtZW50IHByb3RvY29sIGlzIGVu
YWJsZWQKPiArICAgICB3ZSBjb25zaWRlciBUUE0gaXMgcHJlc2VudCAqLwoKVGhpcyBpcyBzdGls
bCBub3QgaW4gbGluZSB3aXRoIHRoZSBHUlVCIGNvZGluZyBzdHlsZS4gVGhvdWdoIEkgd2lsbCBm
aXgKaXQgZm9yIHlvdSB0aGlzIHRpbWUuCgo+ICsgIGNjID0gZ3J1Yl9lZmlfbG9jYXRlX3Byb3Rv
Y29sICgmY2NfbWVhc3VyZW1lbnRfZ3VpZCwgTlVMTCk7Cj4gKyAgaWYgKGNjICE9IE5VTEwpCj4g
KyAgICByZXR1cm4gMTsKPgo+ICAgIGlmICghZ3J1Yl90cG1faGFuZGxlX2ZpbmQgKCZ0cG1faGFu
ZGxlLCAmcHJvdG9jb2xfdmVyc2lvbikpCj4gICAgICByZXR1cm4gMDsKCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
