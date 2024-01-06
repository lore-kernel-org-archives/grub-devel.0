Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53D8DC47077
	for <grub-devel@archiver.kernel.org>; Sat,  6 Jan 2024 15:38:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rM8jo-00013Q-3N; Sat, 06 Jan 2024 10:37:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rM8jk-00013B-Ch
 for grub-devel@gnu.org; Sat, 06 Jan 2024 10:37:25 -0500
Received: from poutre.nerim.net ([178.132.16.124])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rM8ji-0007i7-KW
 for grub-devel@gnu.org; Sat, 06 Jan 2024 10:37:24 -0500
Received: from localhost (localhost [127.0.0.1])
 by poutre.nerim.net (Postfix) with ESMTP id 25CE935E97A
 for <grub-devel@gnu.org>; Sat,  6 Jan 2024 16:37:18 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from poutre.nerim.net ([127.0.0.1])
 by localhost (poutre.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 3sGWumBs6kQ4 for <grub-devel@gnu.org>;
 Sat,  6 Jan 2024 16:36:01 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by poutre.nerim.net (Postfix) with ESMTPS id 9C61435E978
 for <grub-devel@gnu.org>; Sat,  6 Jan 2024 16:35:58 +0100 (CET)
Message-ID: <71af3e39-1770-4ee6-a3ae-15334191e42a@plouf.fr.eu.org>
Date: Sat, 6 Jan 2024 16:35:57 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: grub-devel@gnu.org
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Subject: [PATCH] util/grub.d/30_os-prober.in: Skip drivemap for Windows 8 to
 19, Server 2012 and later
Organization: Plouf !
Received-SPF: pass client-ip=178.132.16.124;
 envelope-from=pascal@plouf.fr.eu.org; helo=poutre.nerim.net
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

SWYgV2luZG93cyBWaXN0YSwgU2V2ZW4gYW5kIFNlcnZlciAyMDA4IGRvIG5vdCBuZWVkIGRyaXZl
bWFwLAp0aGVuIGxhdGVyIHZlcnNpb25zIHVzaW5nIGJvb3RtZ3IgdG9vIHNob3VsZCBub3QgbmVl
ZCBpdCBlaXRoZXIuCgpOb3RlOgpUaGlzIHBhdGNoIGNoZWNrcyBXaW5kb3dzIHZlcnNpb25zIHVw
IHRvIDE5IGJlY2F1c2UgZGlzdGluZ3Vpc2hpbmcgMjAKZnJvbSAyMDAwIHJlcXVpcmVzIG1vcmUg
Y29tcGxleCBsb2dpYy4gSG9wZWZ1bGx5IFdpbmRvd3Mgd2lsbCBkcm9wCkJJT1MvbGVnYWN5IGJv
b3Qgc3VwcG9ydCBiZWZvcmUgdmVyc2lvbiAyMC4KClNpZ25lZC1vZmYtYnk6IFBhc2NhbCBIYW1i
b3VyZyA8cGFzY2FsQHBsb3VmLmZyLmV1Lm9yZz4KLS0tCiAgdXRpbC9ncnViLmQvMzBfb3MtcHJv
YmVyLmluIHwgMiArLQogIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlv
bigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbiBiL3V0aWwvZ3J1
Yi5kLzMwX29zLXByb2Jlci5pbgppbmRleCA2NTYzMDFlYWYuLjhlNWNiYjUwZSAxMDA2NDQKLS0t
IGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzMwX29zLXBy
b2Jlci5pbgpAQCAtMTY3LDcgKzE2Nyw3IEBAIEVPRgogICAgICAgIGZpCgogICAgICAgIGNhc2Ug
JHtMT05HTkFNRX0gaW4KLQlXaW5kb3dzXCBWaXN0YSp8V2luZG93c1wgNyp8V2luZG93c1wgU2Vy
dmVyXCAyMDA4KikKKwlXaW5kb3dzXCBWaXN0YSp8V2luZG93c1wgWzc4MV0qfFdpbmRvd3NcIFNl
cnZlclwgMjAwOCp8V2luZG93c1wgU2VydmVyXCAyMFsxLTldKikKICAJOzsKICAJKikKICAJICBj
YXQgPDwgRU9GCi0tIAoyLjMwLjIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
