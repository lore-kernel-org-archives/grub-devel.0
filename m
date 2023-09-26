Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03217E7E638
	for <grub-devel@archiver.kernel.org>; Tue, 26 Sep 2023 14:12:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ql8ne-00071X-Mw; Tue, 26 Sep 2023 10:12:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ql8nY-00070z-RJ
 for grub-devel@gnu.org; Tue, 26 Sep 2023 10:12:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ql8nV-0006zJ-1U
 for grub-devel@gnu.org; Tue, 26 Sep 2023 10:12:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34714 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203547AbjIZNxf (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Sep 2023 15:53:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Sep 2023 15:53:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] acpi: skip NULL entries in RSDT and XSDT
Message-ID: <20230926135334.scjmhpnshrqpensr@tomti.i.net-space.pl>
References: <20230925055818.29376-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230925055818.29376-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gTW9uLCBTZXAgMjUsIDIwMjMgYXQgMDE6NTg6MThQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBEdXJpbmcgYXR0ZW1wdHMgdG8gY29uZmlndXJlIGEgc2Vy
aWFsIGNvbnNvbGUsIGEgUGFnZSBGYXVsdCBFeGNlcHRpb24KPiBhbmQgc3lzdGVtIHJlc2V0IHdl
cmUgZW5jb3VudGVyZWQsIHNwZWNpZmljYWxseSBvbiByZWxlYXNlIDIuMTItcmMxLgo+IFRoaXMg
aXNzdWUgd2FzIG5vdCBwcmVzZW50IGluIHByaW9yIHZlcnNpb25zIGFuZCBzZWVtZWQgdG8gYWZm
ZWN0IG9ubHkgYQo+IHNwZWNpZmljIG1hY2hpbmUsIHBvdGVudGlhbGx5IHBvaW50aW5nIHRvIGhh
cmR3YXJlIG9yIGZpcm13YXJlIGZsYXcuCj4KPiBBZnRlciBpbnZlc3RpZ2F0aW9uLCBpdCB3YXMg
ZGlzY292ZXJlZCB0aGF0IHRoZSBpbnZhbGlkIHBhZ2UgYWNjZXNzCj4gb2NjdXJyZWQgZHVyaW5n
IHRoZSBkaXNjb3Zlcnkgb2Ygc2VyaWFsIE1NSU8gcG9ydHMgYXMgc3BlY2lmaWVkIGJ5Cj4gQUNQ
SSdzIFNQQ1IgdGFibGUgWzFdLiBUaGUgcmVjZW50IGNoYW5nZSB1bmNvdmVyZWQgYW4gaXNzdWUg
aW4gR3J1YidzCj4gQUNQSSBkcml2ZXIuCj4KPiBJbiBjZXJ0YWluIGNhc2VzLCB0aGUgWFNEVC9S
U0RUIHJvb3QgdGFibGUgbWlnaHQgY29udGFpbiBhIG51bGwgZW50cnkgYXMKPiBhIHRlcm1pbmF0
b3IsIGRlcGVuZGluZyBvbiBob3cgdGhlIHRhYmxlcyBhcmUgYXNzZW1ibGVkLiBHcnViIGNhbm5v
dAo+IGJsaW5kbHkgdHJ1c3QgdGhlIGFkZHJlc3MgaW4gdGhlIHJvb3QgdGFibGUgdG8gYmUgdmFs
aWQgYW5kIHNob3VsZAo+IHBlcmZvcm0gYSBzYW5pdHkgY2hlY2sgZm9yIG51bGwgZW50cmllcy4g
VGhpcyBwYXRjaCBpbnRyb2R1Y2VzIHRoaXMKPiBzaW1wbGUgY2hlY2suCj4KPiBUaGlzIGZpeCBp
cyBhbHNvIGluc3BpcmVkIGJ5IGEgcmVsYXRlZCBMaW51eCBrZXJuZWwgZml4IFsyXToKPgo+IFsx
XSA3YjE5MmVjNGMgdGVybS9uczgyNTA6IFVzZSBBQ1BJIFNQQ1IgdGFibGUgd2hlbiBhdmFpbGFi
bGUgdG8gY29uZmlndXJlIHNlcmlhbAo+IFsyXSAwZjkyOWZiZjAgQUNQSUNBOiBUYWJsZXM6IEFk
ZCBuZXcgbWVjaGFuaXNtIHRvIHNraXAgTlVMTCBlbnRyaWVzIGluIFJTRFQgYW5kIFhTRFQuCj4K
PiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+CgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
