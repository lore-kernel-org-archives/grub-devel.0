Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AE8C7C83F09
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 14:17:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXhER-0002qL-Mn; Fri, 04 Jul 2025 10:17:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uXhEP-0002pR-7w
 for grub-devel@gnu.org; Fri, 04 Jul 2025 10:17:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uXhEM-0001Dl-Pg
 for grub-devel@gnu.org; Fri, 04 Jul 2025 10:17:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48056 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S26410AblGDORb (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 4 Jul 2025 16:17:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 4 Jul 2025 16:17:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: km@mkukri.xyz
Cc: grub-devel@gnu.org, Julian Andres Klode <julian.klode@canonical.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: Re: [PATCH v4 1/5] efi: Provide wrappers for load_image,
 start_image, unload_image
Message-ID: <20250704141730.pu7kpq6epz3rrdws@tomti.i.net-space.pl>
References: <20250619083403.457284-1-km@mkukri.xyz>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250619083403.457284-1-km@mkukri.xyz>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.218, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gVGh1LCBKdW4gMTksIDIwMjUgYXQgMDk6MzM6NTlBTSArMDEwMCwga21AbWt1a3JpLnh5eiB3
cm90ZToKPiBGcm9tOiBKdWxpYW4gQW5kcmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fub25pY2Fs
LmNvbT4KPgo+IFRoZXNlIGNhbiBiZSB1c2VkIHRvIHJlZ2lzdGVyIGEgZGlmZmVyZW50IGltcGxl
bWVudGF0aW9uIGxhdGVyLAo+IGZvciBleGFtcGxlLCB3aGVuIHNoaW0gcHJvdmlkZXMgYSBwcm90
b2NvbCB3aXRoIHRob3NlIGZ1bmN0aW9ucy4KPgo+IFNpZ25lZC1vZmYtYnk6IE1hdGUgS3Vrcmkg
PG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
