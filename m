Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6038AC02181
	for <grub-devel@archiver.kernel.org>; Thu, 23 Jan 2025 01:46:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tamIH-0006Ud-LF; Wed, 22 Jan 2025 20:46:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1tamID-0006UN-R1
 for grub-devel@gnu.org; Wed, 22 Jan 2025 20:46:03 -0500
Received: from c.mail.sonic.net ([64.142.111.80])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1tamIB-00029F-Nk
 for grub-devel@gnu.org; Wed, 22 Jan 2025 20:46:01 -0500
Received: from 192-184-190-50.static.sonic.net
 (192-184-190-50.static.sonic.net [192.184.190.50])
 (authenticated bits=0)
 by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPA id 50N1ju2v026947
 for <grub-devel@gnu.org>; Wed, 22 Jan 2025 17:45:56 -0800
From: Forest <forestix@nom.one>
To: grub-devel@gnu.org
Subject: Is a 2.13 release planned in the next few months?
Date: Wed, 22 Jan 2025 17:45:56 -0800
Message-ID: <8e73pjlorgcr0mn444qo6qmfadtp2ntsko@sonic.net>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVZm6OLFvSBLrMyNO2bifxE5PTCV+X++bmlFqL3meQ7Op+b/N/NCs+qnVul7QKXJKO/W8q5jbx3jdxax1O1PjyzO
X-Sonic-ID: C;/AKgySvZ7xGCL6xkvwPenQ== M;1PevySvZ7xGCL6xkvwPenQ==
X-Sonic-Spam-Details: 0.0/5.0 by cerberusd
Received-SPF: pass client-ip=64.142.111.80; envelope-from=forestix@nom.one;
 helo=c.mail.sonic.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

SGksIGZvbGtzLgoKQXJlIHRoZXJlIGFueSBwbGFucyBmb3IgYSBHUlVCIDIuMTMgcmVsZWFzZSBz
b29uaXNoPyBJIGFzayBiZWNhdXNlIEknbQpjdXJpb3VzIGFib3V0IHRoZSBjaGFuY2VzIG9mIHRo
ZSBwYXNzcGhyYXNlIHJldHJ5IGZlYXR1cmUgdGhhdCBJIGNvbnRyaWJ1dGVkCmxhc3QgeWVhciBl
bmRpbmcgdXAgaW4gRGViaWFuIDEzIChUcml4aWUpLCB0aGUgdGltZWxpbmUgb2Ygd2hpY2ggd2Fz
IGp1c3QKYW5ub3VuY2VkOgoKaHR0cHM6Ly9saXN0cy5kZWJpYW4ub3JnL2RlYmlhbi1kZXZlbC1h
bm5vdW5jZS8yMDI1LzAxL21zZzAwMDA0Lmh0bWwKCgpDaGVlcnMsCgpGb3Jlc3QKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
