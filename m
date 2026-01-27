Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97B49D2FED2
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 19:29:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkoja-0004mo-Hz; Tue, 27 Jan 2026 14:28:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <castilma@uni-bremen.de>)
 id 1vkmrY-0002mu-LS
 for grub-devel@gnu.org; Tue, 27 Jan 2026 12:28:26 -0500
Received: from smtp.zfn.uni-bremen.de ([134.102.50.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <castilma@uni-bremen.de>)
 id 1vkmrW-0000A0-6n
 for grub-devel@gnu.org; Tue, 27 Jan 2026 12:28:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=uni-bremen.de; s=2019;
 t=1769534899; bh=zXB6eTs+laCZp75sh1TYYwGI9V/7dCCS27bFL0Izubw=;
 h=Date:To:From:Subject;
 b=g4O2hazhfgGwociphWoqFCaXcAxPV9h8JU4uuL7+gTIJBsPf2R8QidrtRFypjhJy2
 imf8kNgS+WGB+WPUXte8TaswsM3qI9QHuPqf8CJWRr3FDqMlizqs0inbcfNhZYae+r
 rHymFkRmCpp/+TrQVE+9snCfjfU1R7JAyffqSoFEin8QLf5bSqoIC6762eONGrx23T
 t4/6uS/mwPAmAjp6aN4siXFUnq1BWjiyRmxnct9dR1pkkp0rctZ4rqsH98rCgcAeL0
 ct4yx0t9wZacfbq9P+jMZSEAhUuuBIftcmCqglVKYJQOs2Scu5YZfv2aC0zFkGkYDk
 WjMPfyWVeUy5w==
Received: from [IPV6:2a11:fb80:1072:e00:3b7:c7c:4ba0:780b] (unknown
 [IPv6:2a11:fb80:1072:e00:3b7:c7c:4ba0:780b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp.zfn.uni-bremen.de (Postfix) with ESMTPSA id 4f0snH40ddzDCbG
 for <grub-devel@gnu.org>; Tue, 27 Jan 2026 18:28:19 +0100 (CET)
Message-ID: <0702413f-d464-4685-9849-77091e257509@uni-bremen.de>
Date: Tue, 27 Jan 2026 18:28:19 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: de-DE
To: grub-devel@gnu.org
From: Martin Castillo <castilma@uni-bremen.de>
Subject: [PATCH 0/1] grub.texi: Remove note about unsupported Argon2
X-FromAuthMilter: ok
Received-SPF: pass client-ip=134.102.50.21;
 envelope-from=castilma@uni-bremen.de; helo=smtp.zfn.uni-bremen.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 27 Jan 2026 14:28:12 -0500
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

SSBub3RpY2VkIGdydWIgY2FuIGRlY3J5cHQgbXkgbHVrczIgZW5jcnlwdGVkIHJvb3QgcGFydGl0
aW9ucyB3aXRoIHRoZSAKYXJnb24yaWQgc2xvdC4KVGhlIG1hbnVhbCBmb3IgZ3J1YiAyLjE0IHN0
aWxsIHNheXMgbHVrczIgaXMgdW5zdXBwb3J0ZWQsIHRob3VnaC4gVGhpcyAKcGF0Y2ggcmVtb3Zl
cyB0aGF0IHNlbnRlbmNlLgoKQWRkaXRpb25hbGx5LCBJIGJlbGlldmUgaHR0cHM6Ly9zYXZhbm5h
aC5nbnUub3JnL2J1Z3MvaW5kZXgucGhwPzU1MDkzCmNhbiBiZSBjbG9zZWQuCgpNYXJ0aW4gQ2Fz
dGlsbG8gKDEpOgogICBncnViLnRleGk6IHJlbW92ZSBvbGQgbm90aWNlIGFib3V0IHVuc3VwcG9y
dGVkIEFyZ29uMgoKICBkb2NzL2dydWIudGV4aSB8IDMgKy0tCiAgMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspLCAyIGRlbGV0aW9ucygtKQoKLS0gCjIuNTIuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
