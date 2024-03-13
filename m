Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50F82C54791
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 15:33:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkQbB-0001Ni-MR; Wed, 13 Mar 2024 11:32:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rkQb4-0001Hs-NV
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:32:52 -0400
Received: from bamako.nerim.net ([178.132.17.28])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rkQb1-000470-JS
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:32:50 -0400
Received: from localhost (localhost [127.0.0.1])
 by bamako.nerim.net (Postfix) with ESMTP id 5C1D539DE86
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 16:32:41 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from bamako.nerim.net ([127.0.0.1])
 by localhost (bamako.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id AYipRXZIyLyQ for <grub-devel@gnu.org>;
 Wed, 13 Mar 2024 16:31:25 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by bamako.nerim.net (Postfix) with ESMTPSA id 5B2A039DCE2
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 16:31:25 +0100 (CET)
Message-ID: <3de15fea-8ff2-4585-844e-0353d38094fb@plouf.fr.eu.org>
Date: Wed, 13 Mar 2024 16:31:27 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Idea: Improve ext2 to allow for embedding
Content-Language: en-US
To: grub-devel@gnu.org
References: <2a08b8f7e4fb763953d789e2836977d9@bubecks.de>
 <e76802ccadc7f1a01a2a1550bf7f4980@bubecks.de>
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <e76802ccadc7f1a01a2a1550bf7f4980@bubecks.de>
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

T24gMTMvMDMvMjAyNCBhdCAxNjoxOCwgRHIuIFRpbG1hbm4gQnViZWNrIHdyb3RlOgo+IFllcywg
dGhhdHMgZXhhY3RseSB0aGUgdXNlIGNhc2U6IEkgYWx3YXlzIGhhdmUgbXVsdGlwbGUgbGludXgg
Cj4gaW5zdGFsbGF0aW9ucyAodWJ1bnR1IGFuZCBmZWRvcmEpIGluIHR3byBzZXBlcmF0ZSBwYXJ0
aXRpb25zLiBUbyBzdGF5IAo+IGNvbXBhdGlibGUgd2l0aCB0aGVpciBpbmRpdmlkdWFsIGtlcm5l
bCBhbmQgZ3J1YiB1cGRhdGVzLCBJIGFsd2F5cyAKPiBpbnN0YWxsIGEgc2Vjb25kIEdSVUIgaW50
byB0aGUgcm9vdCBwYXJpdGlvbiBvZiB0aGUgc3BlY2lmaWMgbGludXggCj4gaW5zdGFsbGF0aW9u
LiBJbiBNQlIgSSBoYXZlIGEgbWFzdGVyIEdSVUIgdG8gc2VsZWN0IHRoZSBsaW51eCBzeXN0ZW0g
Cj4gKHBhcnRpdGlvbikgdG8gY2hhaW5sb2FkIHRoZSBzZWNvbmQgR1JVQiBvZiB0aGF0IGRpc3Ry
aWJ1dGlvbi4gRm9yIHRoaXMgCj4gdXNlIGNhc2UgSSBuZWVkIEdSVUIgdG8gYmUgaW5zdGFsbGVk
IGludG8gZXh0NCBvZiB0aGUgcm9vdCBwYXJ0aXRpb24gb2YgCj4gdGhhdCBsaW51eCBzeXN0ZW0u
CgpBbHRlcm5hdGl2ZWx5LCB0aGUgcHJpbWFyeSBHUlVCIGNhbiBsb2FkIGEgc2Vjb25kYXJ5IEdS
VUIgY29yZSBpbWFnZSAKZmlsZSAvYm9vdC9ncnViL2kzODYtcGMvY29yZS5pbWcgd2l0aCB0aGUg
Im11bHRpYm9vdCIgY29tbWFuZCB0byBhdm9pZCAKcmVseWluZyBvbiBibG9jayBsaXN0cy4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
