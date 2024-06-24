Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B5D5C2D0D1
	for <grub-devel@archiver.kernel.org>; Mon, 24 Jun 2024 15:56:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sLm2U-0004UD-Ci; Mon, 24 Jun 2024 11:55:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sLm2S-0004Ty-A0
 for grub-devel@gnu.org; Mon, 24 Jun 2024 11:55:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sLm2Q-0005HC-SB
 for grub-devel@gnu.org; Mon, 24 Jun 2024 11:55:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42490 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2232005AbkFXPzT (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Jun 2024 17:55:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Jun 2024 17:55:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: Re: [PATCH v4 01/10] modules: make .module_license read-only
Message-ID: <20240624155517.53pmnlvyql6g25yg@tomti.i.net-space.pl>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
 <20240612155713.2195958-2-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612155713.2195958-2-mate.kukri@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDQ6NTc6MDRQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBGcm9tOiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Cj4KPiBDdXJyZW50bHkg
Lm1vZHVsZV9saWNlbnNlIGlzIHNldCB3cml0YWJsZSAodGhhdCBpcywgdGhlIHNlY3Rpb24gaGFz
IHRoZQo+IFNIRl9XUklURSBmbGFnIHNldCkgaW4gdGhlIG1vZHVsZSdzIEVMRiBoZWFkZXJzLiAg
VGhpcyBwcm9iYWJseSBuZXZlcgo+IGFjdHVhbGx5IG1hdHRlcnMsIGJ1dCBpdCBjYW4ndCBwb3Nz
aWJseSBiZSBjb3JyZWN0Lgo+Cj4gVGhpcyBwYXRjaCBzZXRzIHRoYXQgZGF0YSBhcyAiY29uc3Qi
LCB3aGljaCBjYXVzZXMgdGhhdCBmbGFnIG5vdCB0byBiZQo+IHNldC4KPgo+IFNpZ25lZC1vZmYt
Ynk6IFBldGVyIEpvbmVzIDxwam9uZXNAcmVkaGF0LmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBKYW4g
U2V0amUtRWlsZXJzIDxqYW4uc2V0amVlaWxlcnNAb3JhY2xlLmNvbT4KPiBTaWduZWQtb2ZmLWJ5
OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Cj4gUmV2aWV3ZWQtQnk6IFZs
YWRpbWlyIFNlcmJpbmVua28KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBl
ckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
