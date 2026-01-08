Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 91CE5D1D47C
	for <grub-devel@archiver.kernel.org>; Thu,  8 Jan 2026 15:29:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vdrwK-0008FE-Ie; Thu, 08 Jan 2026 10:28:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vdrwI-0008Cr-VQ
 for grub-devel@gnu.org; Thu, 08 Jan 2026 10:28:42 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vdrwH-0005WL-Bm
 for grub-devel@gnu.org; Thu, 08 Jan 2026 10:28:42 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43396 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279895AbmAHP2k (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Jan 2026 16:28:40 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Jan 2026 16:28:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH v2] grub-mkimage: Fix empty SBAT metadata file issue
Message-ID: <20260108152837.wj74mpamn7d6ufqj@tomti.i.net-space.pl>
References: <20251224122859.27963-1-sudhakar@linux.ibm.com>
 <20251229152524.drglyienuy6aumwk@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251229152524.drglyienuy6aumwk@tomti.i.net-space.pl>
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

T24gTW9uLCBEZWMgMjksIDIwMjUgYXQgMDQ6MjU6MjRQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgRGVjIDI0LCAyMDI1IGF0IDA1OjU4OjU5UE0gKzA1MzAsIFN1ZGhha2Fy
IEt1cHB1c2FteSB3cm90ZToKPiA+IFRoZSBncnViLW1raW1hZ2UgZG9lcyBub3QgY2hlY2sgaWYg
dGhlIFNCQVQgbWV0YWRhdGEgZmlsZSBpcyBjb250YWlucyBhdCBsZWFzdAo+ID4gdGhlIFNCQVQg
aGVhZGVyIG9yIG5vdCB3aGVuIGNyZWF0aW5nIGNvcmUuZWxmIHdpdGggdGhlIFNCQVQgbWV0YWRh
dGEgZmlsZS4gSXQKPiA+IGxlYWRzIHRvIGFkZGluZyB0aGUgZW1wdHkgU0JBVCBFTEYgbm90ZSBm
b3IgUG93ZXJQQyBhbmQgdGhlIC5zYmF0IHNlY3Rpb24gZm9yIEVGSS4KPiA+IEZpeGluZyB0aGlz
IGJ5IGNoZWNraW5nIHRoZSBTQkFUIG1ldGFkYXRhIGZpbGUgc2l6ZSBhZ2FpbnN0IHRoZSBTQkFU
IGhlYWRlciBzaXplCj4gPiBiZWZvcmUgYWRkaW5nIGl0IHRvIHRoZSBFTEYgbm90ZSBvciAuc2Jh
dCBzZWN0aW9uLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3Vk
aGFrYXJAbGludXguaWJtLmNvbT4KPiA+IC0tLQo+ID4gIHV0aWwvbWtpbWFnZS5jIHwgMTIgKysr
KysrKysrKy0tCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL3V0aWwvbWtpbWFnZS5jIGIvdXRpbC9ta2ltYWdl
LmMKPiA+IGluZGV4IGYzNjRhNTcxOC4uYjNhODE1YmU1IDEwMDY0NAo+ID4gLS0tIGEvdXRpbC9t
a2ltYWdlLmMKPiA+ICsrKyBiL3V0aWwvbWtpbWFnZS5jCj4gPiBAQCAtNTYsNiArNTYsOSBAQAo+
ID4KPiA+ICAjcHJhZ21hIEdDQyBkaWFnbm9zdGljIGlnbm9yZWQgIi1XY2FzdC1hbGlnbiIKPiA+
Cj4gPiArI2RlZmluZSBTQkFUX0hFQURFUiAgICAgICJzYmF0LDEsU0JBVCBWZXJzaW9uLHNiYXQs
MSxodHRwczovL2dpdGh1Yi5jb20vcmhib290L3NoaW0vYmxvYi9tYWluL1NCQVQubWQiCj4KPiBZ
b3UgY29weSBhbiBleGFtcGxlIHdoaWNoIGlzIGRpZmZlcmVudCBmcm9tIHJlYWwgU0JBVC4gUGxl
YXNlIHRha2UKPiBhIGxvb2sgYXQgcmVhbCBmaWxlIGFuZCB1cGRhdGUgdGhlIGxpbmUgYWNjb3Jk
aW5nbHkuCgpVZ2ghIEl0IGxvb2tzIHRoYXQgSSBoYXZlIHdyb25nbHkgcmVtZW1iZXJlZCByZWFs
IHVzYWdlIG9yIG1peGVkIHVwCmRpZmZlcmVudCB0aGluZ3Mgc29tZWhvdy4gU29ycnkgZm9yIHRo
ZSBub2lzZS4uLgoKPiA+ICsjZGVmaW5lIFNCQVRfSEVBREVSX1NJWkUgKHNpemVvZihTQkFUX0hF
QURFUikpCj4KPiBNaXNzaW5nIHNwYWNlIGFmdGVyICJzaXplb2YiLgoKSSB3aWxsIGZpeCB0aGlz
IGZvciB5b3UuCgo+IE90aGVyd2lzZSBwYXRjaCBMR1RNLi4uCgpSZXZpZXdlZC1ieTogRGFuaWVs
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
