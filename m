Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8167CC54E58
	for <grub-devel@archiver.kernel.org>; Mon, 18 Mar 2024 14:42:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rmEBM-0008MO-Mr; Mon, 18 Mar 2024 10:41:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rmEBK-0008Lw-NZ
 for grub-devel@gnu.org; Mon, 18 Mar 2024 10:41:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rmEBI-0004q7-E0
 for grub-devel@gnu.org; Mon, 18 Mar 2024 10:41:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41634 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2222163AbkCROlh (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 18 Mar 2024 15:41:37 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 18 Mar 2024 15:41:36 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] fs/xfs: Handle non-continuous data blocks in directory
 extents
Message-ID: <20240318144136.arnn6lwrvphntepf@tomti.i.net-space.pl>
References: <20240211153457.31786-2-nuxi@vault24.org>
 <CAEaD8JMYiXaPMHvpArVszf8+1=-ckDBQGk2ZqUiKJ+NXsULHyQ@mail.gmail.com>
 <Zc_WHpsWnBaEZERt@feynman.vault24.org>
 <CAEaD8JOKbQyeDQdmr9EosJv3Dk-qVjkd2fAs5vrgRVAxTUQtDA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JOKbQyeDQdmr9EosJv3Dk-qVjkd2fAs5vrgRVAxTUQtDA@mail.gmail.com>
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

T24gU2F0LCBNYXIgMTYsIDIwMjQgYXQgMDI6MjY6NTVBTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gT24gU2F0LCBGZWIgMTcsIDIwMjQgYXQgMTI6MznigK9B
TSBKb24gRGVWcmVlIDxudXhpQHZhdWx0MjQub3JnPiB3cm90ZToKPiA+Cj4gPiBPbiBUaHUsIEZl
YiAxNSwgMjAyNCBhdCAyMDozMzoxMyArMDMwMCwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVu
a28gd3JvdGU6Cj4gPiA+IElzIHRoZSBwb2ludGVyIGd1YXJhbnRlZWQgdG8gYmUgYWxpZ25lZD8g
SWYgbm90IHlvdSBoYXZlIHRvIHVzZSB1bmFsaWduZWQKPiA+ID4gYWNjZXNzLgo+ID4KPiA+IEkg
ZG9uJ3Qga25vdyB3aGF0IGFsaWdubWVudCBndWFyYW50ZWVzIGdydWJfbWFsbG9jKCkgbWFrZXMu
IEFzIGxvbmcgYXMKPiA+IHRoZXkgYXJlIGNsb3NlIHRvIHdoYXQgdGhlIHJlZ3VsYXIgQyBtYWxs
b2MoKSBndWFyYW50ZWVzIHRoZW4gaXQgc2hvdWxkCj4gPiBiZSBmaW5lLgo+Cj4gZ3J1Yl9tYWxs
b2MgZGVzaWduIGd1YXJhbnRlZXMgdGhlIGxhcmdlc3QgbmF0dXJhbCBhbGlnbm1lbnQgb2YgYWxs
IHR5cGVzLgo+IGdydWJfbWFsbG9jIGltcGxlbWVudGF0aW9uIGd1YXJhbnRlZXMgYWxpZ25tZW50
IG9mIDQgKiBzaXplb2Yodm9pZCopLgo+Cj4gTXkgY29uY2VybiB3YXMgdGhhdCB0aGUgcG9pbnRl
ciBpcyBtb3ZlZCBhZnRlciBhbGxvYyBidXQgaXQgdHVybnMgb3duCj4gaXQgd2FzIG5vdCB0aGUg
Y2FzZS4KPiBTbyB0aGVyZSBhcmUgbm8gdW5hbGlnbmVkIGFjY2VzcyBjb25jZXJucwo+Cj4gVGhl
IGNvZGUgc3RpbGwgdmlvbGF0ZXMgY2FzdC1hbGlnbiBhbmQgc3RyaWN0IGFsaWFzaW5nIGludmFy
aWFudHMgYnV0Cj4gc28gaXMgdGhlIHJlc3Qgb2YgWEZTIGNvZGUuCj4gU28gSSdtIGhhcHB5IHRv
IG1lcmdlIHRoaXMgcGF0Y2gKPgo+IFJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxw
aGNvZGVyQGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgoKSSB3aWxsIHB1c2ggdGhpcyBwYXRjaCB0b2dldGhlciB3aXRoIG90aGVy
IHBhdGNoZXMgdGhpcyB3ZWVrLgpTb3JyeSBmb3IgZGVsYXkuLi4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
