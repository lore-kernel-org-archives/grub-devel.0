Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E37CC021B1
	for <grub-devel@archiver.kernel.org>; Thu, 20 Feb 2025 19:22:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlC7A-0005qO-67; Thu, 20 Feb 2025 14:21:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1tlC78-0005pz-2o
 for grub-devel@gnu.org; Thu, 20 Feb 2025 14:21:38 -0500
Received: from d.mail.sonic.net ([64.142.111.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1tlC75-0001xA-TY
 for grub-devel@gnu.org; Thu, 20 Feb 2025 14:21:37 -0500
Received: from 192-184-191-2.static.sonic.net (192-184-191-2.static.sonic.net
 [192.184.191.2]) (authenticated bits=0)
 by d.mail.sonic.net (8.16.1/8.16.1) with ESMTPA id 51KJLUac000463;
 Thu, 20 Feb 2025 11:21:30 -0800
From: Forest <forestix@nom.one>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: Is a 2.13 release planned in the next few months?
Date: Thu, 20 Feb 2025 11:21:30 -0800
Message-ID: <230frjldptkep1cp07fl9bt8qbfgtb2pdk@sonic.net>
References: <8e73pjlorgcr0mn444qo6qmfadtp2ntsko@sonic.net>
 <20250220163320.unaww3fawls5kpjt@tomti.i.net-space.pl>
In-Reply-To: <20250220163320.unaww3fawls5kpjt@tomti.i.net-space.pl>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVY9TAYeRHrZpsRuvBxjdBlueAjks72ehUjVE/g7hlC5yVl9yP9GviYuELxhgl3FfjAqmZTNLhQI5x0mfjdwfKl/
X-Sonic-ID: C;ened47/v7xGDO+rD0jzfTg== M;eEWz47/v7xGDO+rD0jzfTg==
X-Sonic-Spam-Details: 0.0/5.0 by cerberusd
Received-SPF: pass client-ip=64.142.111.50; envelope-from=forestix@nom.one;
 helo=d.mail.sonic.net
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

T24gVGh1LCAyMCBGZWIgMjAyNSAxNzozMzoyMCArMDEwMCwgRGFuaWVsIEtpcGVyIHdyb3RlOgoK
Plcgd2lsbCBiZSB3b3JraW5nIG9uIHRoZSBHUlVCIDIuMTQgcmVsZWFzZSBpbiB0aGUgZm9sbG93
aW5nIG1vbnRocy4KPldlIGhhdmUgdG8gY2xlYXIgc29tZSBiYWNrbG9nIGFuZCBtZXJnZSBrZXkg
ZmVhdHVyZXMgYmVmb3JlIGRvaW5nIHRoYXQuCgpUaGFua3MsIERhbmllbCEKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
