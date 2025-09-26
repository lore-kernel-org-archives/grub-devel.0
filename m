Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD16CCAC5AE
	for <grub-devel@archiver.kernel.org>; Fri, 26 Sep 2025 05:31:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v212N-0006J4-7W; Fri, 26 Sep 2025 01:30:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1v1w9F-0000wr-8y; Thu, 25 Sep 2025 20:17:18 -0400
Received: from sender4-pp-o94.zoho.com ([136.143.188.94])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1v1w91-0005zS-9H; Thu, 25 Sep 2025 20:17:15 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1758845807; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=l27tRd3f9A5YM06/Spe9w1sxihqrDgsEc0zyZUbfLhNS95Z6ENMJKQy6dccwsWT1EeKMzuRtsAGOK41hj0yy31l/lBa5Ijag96jJNPOJL2NSYdyA53U/NvjjLRHE0lnZvA665z6pvvT11AC6Fv3/icp0jl2K5Fffa7Y1Qws0lvI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1758845807;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=1WyUsrk2MDM2HTpMeolyvAWEViwscLOgj6d1EG/tVXQ=; 
 b=nsKwgzyMqMQhj4n2A11UUVQHPgteVWbqJAngAJ/YP5QlXa5/cit9lZID3iXXLIQIPxeWM6g5426WJ7RSQfNQ5tpB6FMUQEzKuqghlO0+F8z7+AOQpuiE9LA0WHAWNR9lxBmD7V7ktdS6FqlvYXcBIoeCmEZ6+lJxjNUtpfo9q3M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1758845807; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=1WyUsrk2MDM2HTpMeolyvAWEViwscLOgj6d1EG/tVXQ=;
 b=PWtrTti2uNF96lylW/q0h+NJXS/s/IGwIH3K5E4FYFPNgRnQ+Ws2HYm9qLltWlZM
 SzE4Dk8cTvEbtWlMJja2hkL2klaOHAW08IRdo0jGiZetkp/M5VgDGxtZDChKBNJ/1p4
 v5juc8w1vRTl4x/XJX3BtzjbzMeH+tU7KIsmutKc=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1758845804733760.8138260971367;
 Thu, 25 Sep 2025 17:16:44 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Thu, 25 Sep 2025 17:16:44 -0700 (PDT)
Date: Fri, 26 Sep 2025 04:16:44 +0400
To: "grub-devel" <grub-devel@gnu.org>, "bug-grub" <bug-grub@gnu.org>,
 "debian-kernel" <debian-kernel@lists.debian.org>
Message-ID: <199836120a6.b1d3450915249.7581598761505860708@zohomail.com>
In-Reply-To: 
Subject: Bug: "insmod all_video" should be equivalent to "insmod efi_gop" on
 UEFI
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr080112274cddba18543d5cdbf12f372c0000220d0640c6fb0a4db041bde2851e02c004a52884f2d90d2c8e:zu08011227c0fe7e8bbaa35e0589fabc070000b7599d2550ae9da51f699f8adae39d647ac3a2638d0ed9d476:rf0801122cb2abc3319df5bf2b99a9a70c0000d7d5ca3d89d1355eb8af6fac9d11268d91890b6c7626045d3528ff3fbe0d:ZohoMail
Received-SPF: pass client-ip=136.143.188.94;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o94.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 26 Sep 2025 01:30:24 -0400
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>, Ben Hutchings <benh@debian.org>,
 bluca <bluca@debian.org>, Cyril Brulebois <kibi@debian.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksIEdSVUIgcGVvcGxlLgoKKGRlYmlhbi1rZXJuZWwgaXMgaW4gIlRvIiBmb3IgcmVhc29ucyBl
eHBsYWluZWQgYmVsb3cuKQoKQ3VycmVudGx5IEdSVUIgaGFzIGEgYnVnOiBvbiBVRUZJICJpbnNt
b2QgYWxsX3ZpZGVvIiBzZWVtcyB0byBlbmFibGUgd3JvbmcgdmlkZW8gZHJpdmVyIGFuZC9vcgpt
dWx0aXBsZSB2aWRlbyBkcml2ZXJzIGF0IG9uY2UgaW5zdGVhZCBvZiBlbmFibGluZyAiZWZpX2dv
cCIgYW5kIG5vdGhpbmcgZWxzZS4KClRoaXMgY2F1c2VzIHZpZGVvIGFydGlmYWN0cyB3aGVuIHdl
IHJ1biBHUlVCIGluc2lkZSBvZiBRZW11IGFuZCBjaGFpbmxvYWQgRUZJIHNoZWxsLgpFRkkgc2hl
bGwgYmVjb21lcyB1bnVzYWJsZS4KCkFsc28gdGhpcyBzb21ldGltZXMgYWZmZWN0cyBMaW51eCBr
ZXJuZWw6IG1ha2VzIGl0IHVudXNhYmxlIGluIGVhcmx5IGJvb3Qgc3RhZ2VzIChtb3JlIGRldGFp
bHMgYmVsb3cpLgoKVGhpcyBwcm9ibGVtIGlzIHVyZ2VudCBmb3IgcmVhc29ucyBleHBsYWluZWQg
YmVsb3cuCgpTZWUgZnVsbCBidWcgcmVwb3J0LCBpbmNsdWRpbmcgZnVsbCByZXByb2R1Y3Rpb24g
c3RlcHMsIGhlcmU6IGh0dHBzOi8vZ2l0bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL2lzc3Vl
cy8yNTYyIC4KSW4gdGhpcyByZXBvcnQgUWVtdSBwZW9wbGUgZ2F2ZSBkZXRhaWxlZCBhbnN3ZXJz
IHdoeSB0aGlzIGJ1ZyBoYXBwZW5zLgoKUWVtdSBwZW9wbGUgcmVqZWN0ZWQgbXkgcmVwb3J0LiBU
aGV5IHNhaWQgdGhlIHByb2JsZW0gaXMgaW4gR1JVQiBhbmQvb3IgaXRzIGNvbmZpZ3VyYXRpb24u
CgpJIHJlcG9ydGVkIHRoaXMgdG8gR1JVQjogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3Mv
aW5kZXgucGhwPzY2MjAwICwKYnV0IEkgZ290IG5vIGFuc3dlciBmb3IgYSB5ZWFyLgpEb2VzIGFu
eWJvZHkgcmVhZCBidWcgdHJhY2tlciBhdCBhbGw/CgpTbywgSSBraW5kbHkgYXNrIEdSVUIgcGVv
cGxlIHRvIG1ha2UgImluc21vZCBhbGxfdmlkZW8iIGVxdWl2YWxlbnQKdG8gImluc21vZCBlZmlf
Z29wIiBpbiBVRUZJIG1vZGUuIEkuIGUuIGluIFVFRkkgbW9kZSBubyBkcml2ZXJzIHNob3VsZCBi
ZQplbmFibGVkIGV4Y2VwdCBmb3IgZWZpX2dvcC4gKFRoZSBzYW1lIGFwcGxpZXMgdG8gdXNlIGNh
c2UsIHdoZW4gd2UKYnVpbGQgR1JVQiBpbWFnZSB1c2luZyAiZ3J1Yi1ta2ltYWdlIC4uLiBhbGxf
dmlkZW8iLikKCkl0IGlzIHBvc3NpYmxlIHRvIHdvcmthcm91bmQgYXQgY29uZmlndXJhdGlvbiBz
aWRlLCBpLiBlLiBub3QgdG8gaW52b2tlCiJpbnNtb2QgYWxsX3ZpZGVvIiBpbiBncnViLmNmZyBp
biBVRUZJIG1vZGUgYW5kIG5vdCB0byBwYXNzICJhbGxfdmlkZW8iCnRvICJncnViLW1raW1hZ2Ug
LU8geDg2XzY0LWVmaSAuLi4iLgoKSSB0ZXN0ZWQgdGhhdCB0aGlzIHdvcmthcm91bmQgaW5kZWVk
IHdvcmtzLgoKQnV0IEkgc3RpbGwgYmVsaWV2ZSB0aGF0IHRoaXMgcHJvYmxlbSBzaG91bGQgYmUg
Zml4ZWQgYXQgY29yZSBHUlVCIHNpZGUsIGkuIGUuCkkgdGhpbmsgdGhhdCBjYWxsaW5nICJpbnNt
b2QgYWxsX3ZpZGVvIiBzaG91bGQgbm90IGNhdXNlIHByb2JsZW1zIG9uIGl0cyBvd24uCgpJdCBz
ZWVtcyB0aGF0ICJpbnNtb2QgYWxsX3ZpZGVvIiBlbmFibGVzICJ2aWRlb19ib2NocyIsIHdoaWNo
IGNhdXNlcyB0aGUgcHJvYmxlbS4KKEkgdGVzdGVkIHRoYXQgImluc21vZCB2aWRlb19ib2Noczsg
aW5zbW9kIGVmaV9nb3AiIGlzIGJ1Z2d5IGFuZCBqdXN0ICJpbnNtb2QgZWZpX2dvcCIKd29ya3Mu
IEJvY2hzIGlzIG91dHB1dCB1c2VkIGJ5IFFlbXUgYnkgZGVmYXVsdC4pCgpTbyBJIGFzayBHUlVC
IGRldnM6IGRvIHlvdSBhZ3JlZSB0aGF0IHRoaXMgc2hvdWxkIGJlIGZpeGVkIGluIEdSVUIgaXRz
ZWxmPwoKSWYgbm90LCB0aGVuIEkgd2lsbCBzdWJtaXQgaW5zdGVhZCBQUiB0byBEZWJpYW4gdG8g
Zml4IHRoZSBidWcgYXQgY29uZmlndXJhdGlvbiBzaWRlLgooRGViaWFuIGlzIGRpc3RybyBJIHVz
ZS4pCgpBbHNvOiBpZiBJIHJ1biBjdXJyZW50IERlYmlhbiBzaWQgaW5zaWRlIG9mIFFlbXUsIHRo
ZW4gdGhpcyBidWcgYWZmZWN0cyBub3Qgb25seSBFRkkgc2hlbGwsCmJ1dCBhbHNvIExpbnV4IGtl
cm5lbC4gV2hlbiBHUlVCIHRyYW5zaXRpb25zIHRvIExpbnV4LCBpbWFnZSBpcyBkYW1hZ2VkIGF0
IGZpcnN0CihpLiBlLiBMaW51eCBpcyB1bnVzYWJsZSksIGJ1dCB0aGVuIGltYWdlIGJlY29tZXMg
bm9ybWFsIHdoZW4gTGludXggc3dpdGNoZXMgdG8KbmF0aXZlIGRyaXZlci4gVGhpcyBwcm9ibGVt
IGNhbiBiZSBmaXhlZCBieSByZXBsYWNpbmcgImFsbF92aWRlbyIgd2l0aCAiZWZpX2dvcCIsIHRv
by4KCk5vdyBsZXQgbWUgZXhwbGFpbiB3aHkgdGhpcyBpcyB1cmdlbnQuIERlYmlhbiB0cmllcyB0
byBlbmFibGUgQ09ORklHX0RSTV9TSU1QTEVEUk09eQpmb3IgaXRzIGtlcm5lbHM6IGh0dHBzOi8v
c2Fsc2EuZGViaWFuLm9yZy9rZXJuZWwtdGVhbS9saW51eC8tL21lcmdlX3JlcXVlc3RzLzE0NTMg
LgpVbmZvcnR1bmF0ZWx5LCBCZW4gSHV0Y2hpbmdzIChDQydkKSBzYXlzIHRoYXQgTGludXggb3V0
cHV0IGlzIGJyb2tlbjoKaHR0cHM6Ly9zYWxzYS5kZWJpYW4ub3JnL2tlcm5lbC10ZWFtL2xpbnV4
Ly0vbWVyZ2VfcmVxdWVzdHMvMTQ1MyNub3RlXzYwNTMzNCAuCkFzc3VtaW5nIHRoYXQgaGUgc2Vl
cyB0aGlzIGluIFFlbXUgKGluIFVFRkkgbW9kZSksIHRoaXMgc2VlbXMgdG8gYmUgZXhhY3RseSB0
aGF0IGJ1ZyBJJ20gc3BlYWtpbmcgYWJvdXQuCgpTbywgdGhpcyBwcm9ibGVtIHByZXZlbnRzIERl
YmlhbiBmcm9tIGVuYWJsaW5nIENPTkZJR19EUk1fU0lNUExFRFJNPXkKKGl0IGlzIGFscmVhZHkg
ZW5hYmxlZCBieSBGZWRvcmEpLgoKRmluYWxseSwgaGVyZSBpcyBwYXRjaDogaHR0cHM6Ly9wYXN0
ZS5kZWJpYW4ubmV0LzEzOTgxNjEvICwKd2hpY2ggZml4ZXMgdGhpcyBidWcgYXQgY29uZmlndXJh
dGlvbiBzaWRlIGZvciBEZWJpYW4ncyBHUlVCLgpJdCBpcyBub3QgZGVzaWduZWQgdG8gYmUgYXBw
bGllZCByaWdodCBub3csIEkgc2VuZCBpdCBqdXN0IHRvCmFsbG93IERlYmlhbiBwZW9wbGUgdG8g
cHJvY2VlZCByaWdodCBub3cgd2l0aG91dCB3YWl0aW5nCmZvciBHUlVCIHBlb3BsZSBmaXJzdC4K
Ci0tIApBc2thciBTYWZpbgpodHRwczovL3R5cGVzLnBsL0BzYWZpbmFza2FyCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
