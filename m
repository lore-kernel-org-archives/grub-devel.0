Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E6248C83F03
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 13:45:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZV5y-0005qB-03; Wed, 09 Jul 2025 09:44:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uZV33-00050p-Ff
 for grub-devel@gnu.org; Wed, 09 Jul 2025 09:41:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uZV30-0004lq-IU
 for grub-devel@gnu.org; Wed, 09 Jul 2025 09:41:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46890 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1941112AblGINlN (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 9 Jul 2025 15:41:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 9 Jul 2025 15:41:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: km@mkukri.xyz
Cc: grub-devel@gnu.org, Julian Andres Klode <julian.klode@canonical.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: Re: [PATCH v5 1/5] efi: Provide wrappers for load_image,
 start_image, unload_image
Message-ID: <20250709134112.vwg5b73c5ukm3eni@tomti.i.net-space.pl>
References: <20250708202117.348044-1-km@mkukri.xyz>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250708202117.348044-1-km@mkukri.xyz>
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

T24gVHVlLCBKdWwgMDgsIDIwMjUgYXQgMDk6MjE6MTNQTSArMDEwMCwga21AbWt1a3JpLnh5eiB3
cm90ZToKPiBGcm9tOiBKdWxpYW4gQW5kcmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fub25pY2Fs
LmNvbT4KPgo+IFRoZXNlIGNhbiBiZSB1c2VkIHRvIHJlZ2lzdGVyIGEgZGlmZmVyZW50IGltcGxl
bWVudGF0aW9uIGxhdGVyLAo+IGZvciBleGFtcGxlLCB3aGVuIHNoaW0gcHJvdmlkZXMgYSBwcm90
b2NvbCB3aXRoIHRob3NlIGZ1bmN0aW9ucy4KPgo+IFNpZ25lZC1vZmYtYnk6IE1hdGUgS3Vrcmkg
PG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
