Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A8A66C282C6
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 14:09:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to13f-0001nc-Je; Fri, 28 Feb 2025 09:09:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <TonyWWang-oc@zhaoxin.com>)
 id 1tnyAI-00076B-FG
 for grub-devel@gnu.org; Fri, 28 Feb 2025 06:04:22 -0500
Received: from zxbjcas.zhaoxin.com ([124.127.214.139])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <TonyWWang-oc@zhaoxin.com>)
 id 1tnyAF-0007q1-F7
 for grub-devel@gnu.org; Fri, 28 Feb 2025 06:04:21 -0500
Received: from zxbjmbx1.zhaoxin.com (zxbjmbx1.zhaoxin.com [10.29.252.163])
 by zxbjcas.zhaoxin.com with ESMTP id 51SB45x2021975
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 19:04:05 +0800 (GMT-8)
 (envelope-from TonyWWang-oc@zhaoxin.com)
Received: from ZXSHMBX2.zhaoxin.com (10.28.252.164) by zxbjmbx1.zhaoxin.com
 (10.29.252.163) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.44; Fri, 28 Feb
 2025 19:04:05 +0800
Received: from ZXSHMBX2.zhaoxin.com ([fe80::4dfc:4f6a:c0cf:4298]) by
 ZXSHMBX2.zhaoxin.com ([fe80::4dfc:4f6a:c0cf:4298%4]) with mapi id
 15.01.2507.044; Fri, 28 Feb 2025 19:04:05 +0800
Received: from tony.zhaoxin.com (10.32.65.152) by ZXBJMBX03.zhaoxin.com
 (10.29.252.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.44; Fri, 28 Feb
 2025 14:48:20 +0800
From: Tony W Wang-oc <TonyWWang-oc@zhaoxin.com>
To: <grub-devel@gnu.org>
CC: <CobeChen@zhaoxin.com>, <TimGuo@zhaoxin.com>, <LeoLiu-oc@zhaoxin.com>,
 <SherryZhang@zhaoxin.com>
Subject: [PATCH] i386: Check for cpuid family when flush cache only on VIA CPUs
Date: Fri, 28 Feb 2025 14:48:44 +0800
Message-ID: <20250228064844.350053-1-TonyWWang-oc@zhaoxin.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
X-Originating-IP: [10.32.65.152]
X-ClientProxiedBy: zxbjmbx1.zhaoxin.com (10.29.252.163) To
 ZXBJMBX03.zhaoxin.com (10.29.252.7)
X-Moderation-Data: 2/28/2025 7:04:04 PM
X-DNSRBL: 
X-MAIL: zxbjcas.zhaoxin.com 51SB45x2021975
Received-SPF: pass client-ip=124.127.214.139;
 envelope-from=TonyWWang-oc@zhaoxin.com; helo=zxbjcas.zhaoxin.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 28 Feb 2025 09:09:41 -0500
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

RHVlIHRvIGNvbXBhbnkgY2hhbmdlcywgWmhhb3hpbiBpcyBjdXJyZW50bHkgdXNpbmcgdGhlIENQ
VSBJRApDZW50YXVySGF1bHMuIENQVXMgZGVzaWduZWQgYW5kIGRldmVsb3BlZCBieSBaaGFveGlu
IHN0YXJ0IHdpdGgKYSBmYW1pbHkgb2YgNywgYW5kIHRoZSBtb2RlbCBtYXkgYmUgbGVzcyB0aGFu
IDEwLgoKWmhhb3hpbiBDUFVzIGRvIG5vdCBoYXZlIGNhY2hlIGNvaGVyZW5jZSBwcm9ibGVtcywg
YWRkIHRoaXMgcGF0Y2gKdG8gYXZvaWQgZXhlY3V0aW5nIHdiaW52ZCBvbiBaaGFveGluIENQVXMu
CgpTaWduZWQtb2ZmLWJ5OiBUb255IFcgV2FuZy1vYyA8VG9ueVdXYW5nLW9jQHpoYW94aW4uY29t
PgotLS0KIGdydWItY29yZS9rZXJuL2kzODYvcGMvaW5pdC5jIHwgNSArKysrKwogMSBmaWxlIGNo
YW5nZWQsIDUgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2kzODYv
cGMvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaTM4Ni9wYy9pbml0LmMKaW5kZXggMzI2ZDQ5MWM1
Li5mNDJjMTI5NWUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2kzODYvcGMvaW5pdC5jCisr
KyBiL2dydWItY29yZS9rZXJuL2kzODYvcGMvaW5pdC5jCkBAIC0yMDQsNiArMjA0LDExIEBAIGdy
dWJfdmlhX3dvcmthcm91bmRfaW5pdCAodm9pZCkKICAgICB7CiAgICAgICBncnViX2NwdWlkICgx
LCBwcm9jX2luZm8sIC8qIERvbid0IGNhcmUuICovIG1hbnVmYWN0dXJlclswXSwKICAgICAgICAg
ICAgICAgICAgIG1hbnVmYWN0dXJlclsyXSwgbWFudWZhY3R1cmVyWzFdKTsKKworICAgICAgLyog
Q2hlY2sgZmFtaWx5LCBhcHBseSBvbmx5IHRvIGZhbWlseSA2IGFuZCBsb3dlci4gKi8KKyAgICAg
IGlmICgoKHByb2NfaW5mbyAmIDB4ZjAwKSA+PiA4KSA+IDYpCisgICAgICAgIHJldHVybjsKKwog
ICAgICAgLyogQ2hlY2sgbW9kZWwsIGFwcGx5IG9ubHkgdG8gVklBIEMzIGFuZCBsb3dlci4gKi8K
ICAgICAgIGlmICgoKHByb2NfaW5mbyAmIDB4ZjApID4+IDQgfCAocHJvY19pbmZvICYgMHhmMDAw
MCkgPj4gMTIpID4gMTApCiAgICAgICAgIHJldHVybjsKLS0gCjIuMjUuMQoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
