Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57F9DC021B3
	for <grub-devel@archiver.kernel.org>; Fri, 21 Feb 2025 11:21:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlR5P-00050n-M0; Fri, 21 Feb 2025 06:20:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1tlR5K-00050Y-CF
 for grub-devel@gnu.org; Fri, 21 Feb 2025 06:20:47 -0500
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1]
 helo=zenith.plouf.fr.eu.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1tlR5I-0006yY-Jf
 for grub-devel@gnu.org; Fri, 21 Feb 2025 06:20:46 -0500
Received: from [192.168.0.252] by zenith.plouf.fr.eu.org with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>)
 id 1tlR5G-0005ng-CB; Fri, 21 Feb 2025 12:20:42 +0100
Message-ID: <dc833bd8-8739-4989-b4d5-9a3a1c30be22@plouf.fr.eu.org>
Date: Fri, 21 Feb 2025 12:20:39 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, =?UTF-8?B?UGV0ciDFmGVow6Fr?=
 <rehak@adaptech.cz>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-49-daniel.kiper@oracle.com>
 <893cf5b1-f6fa-441a-938b-7d0a191b2a66@adaptech.cz>
 <20250220164326.pih3ybjkatn57eud@tomti.i.net-space.pl>
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <20250220164326.pih3ybjkatn57eud@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith.plouf.fr.eu.org
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, KHOP_HELO_FCRDNS=0.4,
 SPF_HELO_NONE=0.001, T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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

T24gMjAvMDIvMjAyNSBhdCAxNzo0MywgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IE9uIFdlZCwgRmVi
IDE5LCAyMDI1IGF0IDA5OjE1OjUwQU0gKzAxMDAsIFBldHIgxZhlaMOhayB3cm90ZToKPj4KPj4g
d2h5IGlzIHRoZXJlIGEgbG9ja2Rvd24gZm9yIHRoZSBOVEZTIGZpbGUgc3lzdGVtLCBwbGVhc2U/
IElzIGl0IHZ1bG5lcmFibGUKPj4gYXMgd2VsbCB3aGVuIG5vIENWRSBleGlzdHMgZm9yIGl0PyBX
ZSBhcmUgZGV2ZWxvcGVycyBvZiBjb21wdXRlci1haWRlZAo+PiBhc3Npc3RpdmUgdGVjaG5vbG9n
eSBmb3IgYmxpbmQgYW5kIHZpc3VhbGx5IGltcGFpcmVkIFdpbmRvd3MgdXNlcnMgYW5kIHRoaXMK
Pj4gd2lsbCBwcmV2ZW50IG91ciBHUlVCIHRvIGNvbW11bmljYXRlIHdpdGggV2luZG93cywgc3Vw
cGx5aW5nIG5lY2Vzc2FyeQo+PiBpbmZvcm1hdGlvbiB0aHJvdWdoIHRoZSBFbnZpcm9ubWVudCBC
bG9jayBvbiBhIE5URlMgdm9sdW1lIHdoaWNoIGNhbiBiZSByZWFkCj4+IGJ5IGEgV2luZG93cyBh
cHBsaWNhdGlvbi4KPiAKPiBXaHkgY291bGQgbm90IHlvdSBzdG9yZSBlbnZpcm9ubWVudCBibG9j
ayBvbiBFU1A/CgpBcyBmYXIgYXMgSSBrbm93LCBub3JtYWwgV2luZG93cyBhcHBsaWNhdGlvbnMg
Y2Fubm90IHNlZSB0aGUgRVNQLgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
