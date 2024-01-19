Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F765C4725D
	for <grub-devel@archiver.kernel.org>; Fri, 19 Jan 2024 15:02:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQqNq-0007WO-Nv; Fri, 19 Jan 2024 10:02:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rQqNk-0007WE-TM
 for grub-devel@gnu.org; Fri, 19 Jan 2024 10:02:08 -0500
Received: from bamako.nerim.net ([178.132.17.28])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rQqNi-0002a8-D5
 for grub-devel@gnu.org; Fri, 19 Jan 2024 10:02:08 -0500
Received: from localhost (localhost [127.0.0.1])
 by bamako.nerim.net (Postfix) with ESMTP id 973FB39DE75
 for <grub-devel@gnu.org>; Fri, 19 Jan 2024 16:02:23 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from bamako.nerim.net ([127.0.0.1])
 by localhost (bamako.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id XI9uEHYYwLZA for <grub-devel@gnu.org>;
 Fri, 19 Jan 2024 16:01:07 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by bamako.nerim.net (Postfix) with ESMTPS id 5575839DE58
 for <grub-devel@gnu.org>; Fri, 19 Jan 2024 16:01:07 +0100 (CET)
Message-ID: <f992c4a9-d5a7-4acf-8c28-111b7f1f9dcc@plouf.fr.eu.org>
Date: Fri, 19 Jan 2024 16:00:45 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: grub-devel@gnu.org
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Subject: [PATCH v2] util/grub.d/30_os-prober.in: Skip drivemap for Windows 8
 to 19, Server 2012 and later
Organization: Plouf !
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SWYgV2luZG93cyBWaXN0YSwgU2V2ZW4gYW5kIFNlcnZlciAyMDA4IGRvIG5vdCBuZWVkIGRyaXZl
bWFwLAp0aGVuIGxhdGVyIHZlcnNpb25zIHVzaW5nIGJvb3RtZ3Igc2hvdWxkIG5vdCBuZWVkIGl0
IGVpdGhlci4KClRoaXMgcGF0Y2ggY2hlY2tzIFdpbmRvd3MgdmVyc2lvbnMgdXAgdG8gMTkgYmVj
YXVzZSBkaXN0aW5ndWlzaGluZyAyMApmcm9tIDIwMDAgcmVxdWlyZXMgbW9yZSBjb21wbGV4IGxv
Z2ljLiBIb3BlZnVsbHkgV2luZG93cyB3aWxsIGRyb3AKbGVnYWN5IEJJT1MgYm9vdCBzdXBwb3J0
IGJlZm9yZSB2ZXJzaW9uIDIwLgoKU2lnbmVkLW9mZi1ieTogUGFzY2FsIEhhbWJvdXJnIDxwYXNj
YWxAcGxvdWYuZnIuZXUub3JnPgotLS0KdjI6Ci0gSGFyZGVuIHRoZSB2ZXJzaW9uIGNoZWNrIHRv
IGV4Y2x1ZGUgV2luZG93cyAxLiogKGV2ZW4gdGhvdWdoCiAgb3MtcHJvYmVyIGRvZXMgbm90IGRl
dGVjdCBpdCkKCiB1dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4gfCAyICstCiAxIGZpbGUgY2hh
bmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS91dGlsL2dy
dWIuZC8zMF9vcy1wcm9iZXIuaW4gYi91dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4KaW5kZXgg
NjU2MzAxZWFmLi4wNDNlNWRmZWEgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jl
ci5pbgorKysgYi91dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4KQEAgLTE2Nyw3ICsxNjcsNyBA
QCBFT0YKICAgICAgIGZpCiAKICAgICAgIGNhc2UgJHtMT05HTkFNRX0gaW4KLQlXaW5kb3dzXCBW
aXN0YSp8V2luZG93c1wgNyp8V2luZG93c1wgU2VydmVyXCAyMDA4KikKKwlXaW5kb3dzXCBWaXN0
YSp8V2luZG93c1wgWzc4XSp8V2luZG93c1wgMVswLTldKnxXaW5kb3dzXCBTZXJ2ZXJcIDIwMDgq
fFdpbmRvd3NcIFNlcnZlclwgMjBbMS05XSopCiAJOzsKIAkqKQogCSAgY2F0IDw8IEVPRgotLSAK
Mi4zMC4yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
