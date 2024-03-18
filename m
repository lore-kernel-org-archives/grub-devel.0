Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 019E6C54E5D
	for <grub-devel@archiver.kernel.org>; Mon, 18 Mar 2024 11:35:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rmBGX-0003Ur-Ux; Mon, 18 Mar 2024 07:34:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rmBGR-0003U7-Vj
 for grub-devel@gnu.org; Mon, 18 Mar 2024 07:34:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rmBGQ-0007hE-Cz
 for grub-devel@gnu.org; Mon, 18 Mar 2024 07:34:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39508 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1118569AbkCRLei (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 18 Mar 2024 12:34:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 18 Mar 2024 12:34:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: Re: [PATCH] disk: Prioritize OS disk devices over memdisk and
 procfs
Message-ID: <20240318113437.2wayjxsfesiddj25@tomti.i.net-space.pl>
References: <20240315090028.32516-1-mchang@suse.com>
 <20240315150902.4i3oo5mlumzjmwse@tomti.i.net-space.pl>
 <n3mzse4jklickkeampobeys5zjcbdj4f3bhskl7n2c4hopkbpu@fdbhemywabpl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <n3mzse4jklickkeampobeys5zjcbdj4f3bhskl7n2c4hopkbpu@fdbhemywabpl>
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

T24gTW9uLCBNYXIgMTgsIDIwMjQgYXQgMDI6MjE6MzZQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB3
cm90ZToKPiBPbiBGcmksIE1hciAxNSwgMjAyNCBhdCAwNDowOTowMlBNICswMTAwLCBEYW5pZWwg
S2lwZXIgd3JvdGU6Cj4gPiBPbiBGcmksIE1hciAxNSwgMjAyNCBhdCAwNTowMDoyOFBNICswODAw
LCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gPiBSZWZpbmUgaXRlcmF0
aW9uIHRvIHByaW9yaXRpemUgcmV0dXJuaW5nIHN5c3RlbSBkaXNrIGRldmljZXMgb3Zlcgo+ID4g
PiBtZW1kaXNrIGFuZCBwcm9jZnMuIFRoaXMgYWRqdXN0bWVudCBicmluZ3MgYWJvdXQgYSBtb2Rl
c3QgaW1wcm92ZW1lbnQgaW4KPiA+ID4gc2VhcmNoIGVmZmljaWVuY3ksIHBhcnRpY3VsYXJseSBk
dXJpbmcgZmlsZSBvciBVVUlELWJhc2VkCj4gPiA+IHNlYXJjaGVzIGZvciBhIHJvb3QgZmlsZSBz
eXN0ZW0uIEFkZGl0aW9uYWxseSwgaXQgaGVscHMgbWl0aWdhdGUKPiA+ID4gcG90ZW50aWFsIGNv
bGxpc2lvbnMgaW4gZmlsZS1iYXNlZCBzZWFyY2hlcyB3aGVyZSBtZW1kaXNrIG1heSBtaXN0YWtl
bmx5Cj4gPiA+IHRha2UgcHJlY2VkZW5jZSBvdmVyIHN5c3RlbSBkaXNrcy4KPiA+Cj4gPiBJdCBz
ZWVtcyB0byBtZSB5b3UgY291bGQgZG8gdGhpcyB3aXRob3V0IGFkZGluZyBhZGRpdGlvbmFsIGxv
b3BzLiBJZiBpdAo+ID4gaXMgbm90IHBvc3NpYmxlIHRoZSBjaGFuZ2UgYmVncyBmb3IgY29tbWVu
dC4KPgo+IFRoYW5rcyBmb3IgcmV2aWV3LiBUaGUgYWRkZWQgbG9vcCBmb3IgcHJvYyBhbmQgbWVt
ZGlzayBpbiB0aGUgZmluYWwKPiBvdXRwdXQgaXMgcmVxdWlyZWQgZm9yIHRoZSBgbHMnIHRvIG91
dHB1dCBsaXN0IG9mIGFsbCBkZXZpY2VzLiBJJ2xsIGFkZAo+IHRoaXMgdG8gdGhlIGNvbW1lbnQg
YW5kIHNlbmQgdjIgcGF0Y2guCgpJIHVuZGVyc3RhbmQgdGhhdC4gSG93ZXZlciwgYnkgYWRkaW5n
IHR3byBpZnMgYW5kIHR3byB2YXJpYWJsZXMgb3Igc28KeW91IHdvdWxkIGJlIGFibGUgdG8gYXZv
aWQgdHdvIGFkZGl0aW9uYWwgbG9vcHMuIEFuZCBJIHdvdWxkIHJlYWxseQpwcmVmZXIgdGhhdC4u
LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
