Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A957CCD4F4C
	for <grub-devel@archiver.kernel.org>; Sun,  8 Sep 2024 16:13:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1snKXE-0003Ky-Kf; Sun, 08 Sep 2024 12:13:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1snKXD-0003Kq-E5
 for grub-devel@gnu.org; Sun, 08 Sep 2024 12:13:07 -0400
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1]
 helo=zenith.plouf.fr.eu.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1snKXB-0007yS-Hw
 for grub-devel@gnu.org; Sun, 08 Sep 2024 12:13:07 -0400
Received: from [192.168.0.252] by zenith.plouf.fr.eu.org with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>)
 id 1snKX6-0000BQ-AR; Sun, 08 Sep 2024 18:13:00 +0200
Message-ID: <bcd9e556-9fe7-46ac-bc6f-68225b0fe444@plouf.fr.eu.org>
Date: Sun, 8 Sep 2024 18:12:53 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, safinaskar@zohomail.com,
 pete@akeo.ie, adrian15sgd@gmail.com, adrian.gibanel@btactic.com
References: <85fba0d5-de51-4736-9252-13576664cbc2@plouf.fr.eu.org>
 <29963309928969934189@scdbackup.webframe.org>
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <29963309928969934189@scdbackup.webframe.org>
Received-SPF: pass client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith.plouf.fr.eu.org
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMDcvMDkvMjAyNCBhdCAxMDozMCwgVGhvbWFzIFNjaG1pdHQgdmlhIEdydWItZGV2ZWwgd3Jv
dGU6Cj4gUGFzY2FsIEhhbWJvdXJnIHdyb3RlOgo+PiBXaGVuCj4+IGJvb3RpbmcgZnJvbSBhIEVG
SSBwYXJ0aXRpb24gb24gYSByZWd1bGFyIGRpc2ssIHRoZW4gJHJvb3QgaXMgc2V0IHRvIHRoZQo+
PiBFRkkgcGFydGl0aW9uIChoZFgsWSkuIFdoZW4gYm9vdGluZyBmcm9tIGEgRUZJIEVsIFRvcml0
byBpbWFnZSBvbiBhIENELAo+PiB0aGVuICRyb290IGlzIHNldCB0byB0aGUgd2hvbGUgQ0QgKGNk
WCksIGFuZCB0aGUgRWwgVG9yaXRvIGltYWdlIGlzIG5vdAo+PiB2aXNpYmxlLgooLi4uKQo+IFRo
ZXJlIHJlbWFpbnMgbXkgY3VyaW9zaXR5IHdoeSB0aGlzIGRpZmZlcmVuY2UgYmV0d2VlbiBib290
aW5nIHZpYQo+IEVsIFRvcml0byBhbmQgdmlhIHBhcnRpdGlvbiB0YWJsZSBmcm9tIHRoZSBzYW1l
IEZBVCBmaWxlc3lzdGVtIGV4aXN0cwo+IGFuZCB3aGV0aGVyIHRoaXMgaXMgYSBidWcuCgogRnJv
bSB3aGF0IEkgY2FuIHNlZSBpbiBFRkkgc2hlbGwsIFVFRkkgbWFwcyBFbCBUb3JpdG8gaW1hZ2Vz
IGFzIGJsb2NrIApkZXZpY2VzLCBsaWtlIHBhcnRpdGlvbnMsIGJ1dCBJIHN1cHBvc2UgdGhhdCBH
UlVCIHVzZXMgb25seSBibG9jayAKZGV2aWNlcyB3aGljaCBtYXAgdG8gZW50aXJlIGRyaXZlcyBh
bmQgbWFwcyBwYXJ0aXRpb25zIHdpdGggaXRzIG93biAKcGFydGl0aW9uIHRhYmxlIGRyaXZlcnMg
KGFuZCBoYXMgbm8gRWwgVG9yaXRvIGRyaXZlcikuCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
