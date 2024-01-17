Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 640FFC47DA2
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 12:46:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQ5Ik-0007OP-K0; Wed, 17 Jan 2024 07:45:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rQ5Ih-0007OB-Eb
 for grub-devel@gnu.org; Wed, 17 Jan 2024 07:45:47 -0500
Received: from bamako.nerim.net ([178.132.17.28])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rQ5Ie-0002tM-TG
 for grub-devel@gnu.org; Wed, 17 Jan 2024 07:45:46 -0500
Received: from localhost (localhost [127.0.0.1])
 by bamako.nerim.net (Postfix) with ESMTP id 50B3639DE58
 for <grub-devel@gnu.org>; Wed, 17 Jan 2024 13:46:00 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from bamako.nerim.net ([127.0.0.1])
 by localhost (bamako.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id asLD+mgdMS0a for <grub-devel@gnu.org>;
 Wed, 17 Jan 2024 13:44:44 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by bamako.nerim.net (Postfix) with ESMTPS id E01AA39DC5F
 for <grub-devel@gnu.org>; Wed, 17 Jan 2024 13:44:43 +0100 (CET)
Message-ID: <dc71e56c-37ab-459d-a8d2-5e08200860a0@plouf.fr.eu.org>
Date: Wed, 17 Jan 2024 13:44:20 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] util/grub.d/30_os-prober.in: Skip drivemap for Windows 8
 to 19, Server 2012 and later
To: grub-devel@gnu.org
References: <71af3e39-1770-4ee6-a3ae-15334191e42a@plouf.fr.eu.org>
 <CAEaD8JPHa=+ghTJBpuZoc0mu8u1EuXSXM_c247Aw1n_T0r7crQ@mail.gmail.com>
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <CAEaD8JPHa=+ghTJBpuZoc0mu8u1EuXSXM_c247Aw1n_T0r7crQ@mail.gmail.com>
Received-SPF: pass client-ip=178.132.17.28;
 envelope-from=pascal@plouf.fr.eu.org; helo=bamako.nerim.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTcvMDEvMjAyNCDDoCAwNDoxNywgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3Jv
dGU6Cj4gT24gU2F0LCBKYW4gNiwgMjAyNCBhdCA2OjM44oCvUE0gUGFzY2FsIEhhbWJvdXJnIDxw
YXNjYWxAcGxvdWYuZnIuZXUub3JnPiB3cm90ZToKPj4KPj4gSWYgV2luZG93cyBWaXN0YSwgU2V2
ZW4gYW5kIFNlcnZlciAyMDA4IGRvIG5vdCBuZWVkIGRyaXZlbWFwLAo+PiB0aGVuIGxhdGVyIHZl
cnNpb25zIHVzaW5nIGJvb3RtZ3IgdG9vIHNob3VsZCBub3QgbmVlZCBpdCBlaXRoZXIuCiguLi4p
Cj4+ICAgICAgICAgIGNhc2UgJHtMT05HTkFNRX0gaW4KPj4gLSAgICAgICBXaW5kb3dzXCBWaXN0
YSp8V2luZG93c1wgNyp8V2luZG93c1wgU2VydmVyXCAyMDA4KikKPj4gKyAgICAgICBXaW5kb3dz
XCBWaXN0YSp8V2luZG93c1wgWzc4MV0qfFdpbmRvd3NcIFNlcnZlclwgMjAwOCp8V2luZG93c1wg
U2VydmVyXCAyMFsxLTldKikKPiAKPiBXaGF0IGhhcHBlbnMgdG8gV2luZG93cyAxLjAxID8gT3Ig
aXMgaXQgZGV0ZWN0ZWQgYXMgTVMtRE9TPwoKVGhlIGNvbmRpdGlvbiBjYW4gYmUgc3BsaXQgaW4g
dHdvIGZvciA3Li44IGFuZCAxMC4uMTkgOgoKV2luZG93c1wgWzc4XSp8V2luZG93c1wgMVswLTld
KgoKQnV0IG9zLXByb2JlciByZXR1cm5zIG9ubHkgdGhlIGZvbGxvd2luZyBuYW1lcyBmb3IgcHJl
LWJvb3RtZ3IgdmVyc2lvbnM6CgpXaW5kb3dzIE5ULzIwMDAvWFAKTVMtRE9TIDUueC82LngvV2lu
My4xCldpbmRvd3MgOTUvOTgvTWUKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
