Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37F70C021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 15:09:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tma4u-0000qy-LG; Mon, 24 Feb 2025 10:09:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tma4s-0000qR-Qy
 for grub-devel@gnu.org; Mon, 24 Feb 2025 10:09:02 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tma4r-00036c-6u
 for grub-devel@gnu.org; Mon, 24 Feb 2025 10:09:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57846 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205551AblBXPI7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 16:08:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 16:08:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: grub-devel@gnu.org
Subject: Re: [SECURITY PATCH 00/73] GRUB2 vulnerabilities - 2025/02/18
Message-ID: <20250224150857.vl44lzm7n7oytj2z@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <e365f7c1-c5b3-4114-ae66-2e1661954285@googlemail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <e365f7c1-c5b3-4114-ae66-2e1661954285@googlemail.com>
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

T24gVHVlLCBGZWIgMTgsIDIwMjUgYXQgMDc6MjY6NTdQTSArMDEwMCwgVG9iaWFzIFBvd2Fsb3dz
a2kgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gQW0gMTguMDIuMjUgdW0gMTk6MDAgc2NocmllYiBE
YW5pZWwgS2lwZXIgdmlhIEdydWItZGV2ZWw6Cj4gICAgICBJIGFtIHBvc3RpbmcgYWxsIHRoZSBH
UlVCMiB1cHN0cmVhbSBwYXRjaGVzIHdoaWNoIGZpeCBhbGwgc2VjdXJpdHkgYnVncyBmb3VuZAo+
ICAgICAgYW5kIHJlcG9ydGVkIHVwIHVudGlsIG5vdy4gTWFqb3IgTGludXggZGlzdHJvcyBjYXJy
eSBvciB3aWxsIGNhcnJ5IHNvb24gb25lCj4gICAgICBmb3JtIG9yIGFub3RoZXIgb2YgdGhlc2Ug
cGF0Y2hlcy4gTm93IGFsbCB0aGUgR1JVQjIgdXBzdHJlYW0gcGF0Y2hlcyBhcmUgaW4KPiAgICAg
IHRoZSBHUlVCMiBnaXQgcmVwb3NpdG9yeSBbMl0gdG9vLgo+Cj4gSGksCj4gd2lsbCB0aGVyZSBi
ZSBhIG5ldyByZWxlYXNlIHRhcmJhbGwgdGhhdCB3aWxsIGhhdmUgdGhlIGZpeGVzIGluY2x1ZGVk
IG9yIGEKPiBwYXRjaCB0aGF0IGFwcGxpZXMgdG8gbGF0ZXN0IHN0YWJsZSB0YXJiYWxsP8KgCj4g
QXJlIHdlIGF0IEFyY2ggTGludXggYWdhaW4gZm9yY2VkIHRvIHN3aXRjaCB0byBsYXRlc3QgZ3J1
YiBjb21taXRzL3NuYXBzaG90cz8KCkhlcmUgWzFdIGlzIG15IHJlcGx5IHRvIHNpbWlsYXIgcXVl
c3Rpb24uLi4KCkRhbmllbAoKWzFdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwv
Z3J1Yi1kZXZlbC8yMDI1LTAyL21zZzAwMTI5Lmh0bWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
