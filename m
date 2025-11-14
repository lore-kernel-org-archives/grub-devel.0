Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56C0FCD98D1
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 01:09:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJiJ6-0002ch-Lo; Thu, 13 Nov 2025 20:08:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJiIq-0002N3-Bu
 for grub-devel@gnu.org; Thu, 13 Nov 2025 20:08:44 -0500
Received: from mail-io1-xd30.google.com ([2607:f8b0:4864:20::d30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJiIm-0007IY-HQ
 for grub-devel@gnu.org; Thu, 13 Nov 2025 20:08:39 -0500
Received: by mail-io1-xd30.google.com with SMTP id
 ca18e2360f4ac-94822ad1baeso122250639f.2
 for <grub-devel@gnu.org>; Thu, 13 Nov 2025 17:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763082509; x=1763687309; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=014dE4494svMKo3E6MdYobHK3N6u3fmq02JGBgV4onw=;
 b=nKdAMb6m0suYx8waAziAPe3AvrtdIGN9cqCgpOBDIk0xFMA2wcBuuXrFCBKgM4YOHC
 69YOS5sjnZAXmv4zXeMB0tWeaBl/Yx5rpTaJqIwJKiawgbEZsMc0J5/brCDBCG3+X0Qq
 De2KybcpdaLinbpH+o8BR6jM7WXpmxtE8sY8ZMf1c/33WY4RoW88bg1p7s9xwVLo7VLO
 Ly5t+w1Tnw/xYX2GYAV9J+HUrQoCC1qN/VUOtUXHEEDM493Ist0U6IMQCpjd4nJ0p93u
 V30za568tM/eR3BQWRqnhsakD+jUBpEdB+6RsudZ71hWJ02OQ/TXk2pa+8joaReS70qZ
 PIAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763082509; x=1763687309;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=014dE4494svMKo3E6MdYobHK3N6u3fmq02JGBgV4onw=;
 b=l7+oPygYyMhgLvmzNN+GLgTbB0ur4nmF8Ssn5zSu02xbnex64D6BAEQuhHUGGiYhhw
 S782+vADLzGJkJXth7BeTqL+7YuOhvD7zk+AHt5Jmw/bhmeyCXRXADEJZudZ4AdP5EPr
 Sf1rKzhNGN+sCV+gBFBxJwoFRCkE4WK8Vvaz28pZXsHEAB0tXnHREEakolZmp1up2Zp/
 TyokV7bPDFXA2/WvXeQWekG5P7WTmcbJ683vH3z2dHxn97t9TYEm0qQglz4LWKQox3T6
 Pu1OKLXTwVyndLX47QXG13uweWgFr6SfRWm9cr0BmRXz7JmLRrkNSoqm9dKRvtuYBcy/
 N5ew==
X-Gm-Message-State: AOJu0YzO9GYah5SeVcxJmXlwX6GgiBssobd70v2CEGSwh5tSwzJTrk/S
 DwZpwkMeOf6bmLl+8M6fm6Rgjh/PSWg5VlmZHNxQgb/7yKTJTaADSSKvcEWJmxLI
X-Gm-Gg: ASbGnculAH4PBPTq6qQwAr1ZpRXfiwmNqVVsrfnot4xuHcr0pnOYvk4uEZkXvvtICw0
 DB7eexOeJCjlJtcs0JkIplMF5W33TYxrkpCvxYASOsFNaNiFbgOystA+VGWkORlK2fDN4YPFEyp
 NmRWzDWOt6PcwdBvlI4/u7YXBXo1L7EoVS0ZfF33Pve75P+IqlPiYoEodtU+ERHn2tHTHdC2heN
 DZVA0KorP4os+ezVUXGHaz3hvyV0Sm3JCRRYzqWz6N30PTTttOf3sdX8oYrthWUKa5s9YJaXgXs
 Ke1Vbztu/TXQ7ZJIt5Sw7VBo0lq3EGzKR6fG7LzaiQzOB2K+APiO32RH0G3FHZGjXCnInmwdDkY
 fggqpWKXt8ofk0tZE3PbzDsTuvf/t+iojL5pu7bsenL/SP0VLm+4A16bjOGFgkWr5Kmndytc2KU
 hf5iJwO/7a2QvzJ3xqrSJ57SqcQ8XWoa8KFjkSf9XfivzLM3ay7dOVkYxLtap1IgEqW6TsGbNa
X-Google-Smtp-Source: AGHT+IETRBItEVYLQIFeccn1+wVLDEQ4C4BhhhLu1YWJc7mOZozEz2uJHbD5gg4/jsIXRCsNBW5vmg==
X-Received: by 2002:a02:cf81:0:b0:5b7:c46d:f82f with SMTP id
 8926c6da1cb9f-5b7c9e2460dmr83490173.17.1763082509189; 
 Thu, 13 Nov 2025 17:08:29 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-5b7bd364f83sm1302535173.64.2025.11.13.17.08.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Nov 2025 17:08:28 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v6 0/3] Fix Several Test Failures 
Date: Thu, 13 Nov 2025 19:08:03 -0600
Message-ID: <20251114010808.105002-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d30;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd30.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Q29ycmVjdCBzZXZlcmFsIHRlc3QgZmFpbHVyZXMgb2JzZXJ2ZWQgd2hpbGUgcnVubmluZyBHUlVC
ICdtYWtlIGNoZWNrJwpvbiBEZWJpYW4gMTMuIFRoZSB0ZXN0IGZhaWx1cmVzIGZpeGVkIGhlcmUg
YXJlOgoKMS4gWkZTIFpTVEQgLSBUZXN0IHdhcyBmYWlsaW5nIHpmc190ZXN0IGR1ZSB0byBsYWNr
IG9mIHN1cHBvcnQgaW4KemZzLWZ1c2UgZm9yIHpzdGQgY29tcHJlc3Npb24uIFRoaXMgc3BlY2lm
aWMgdGVzdCBjYXNlIHdhcyBzcGxpdAppbnRvIGEgbmV3IHRlc3QgZmlsZSBhbGxvd2luZyBmYWls
aW5nIGVhcmx5IGlmIHpzdGQgaXMKbm90IHN1cHBvcnRlZCB0byBhdm9pZCBtYXNraW5nIG90aGVy
IHBvc3NpYmxlIChmdXR1cmUpIHpmcyB0ZXN0IGZhaWx1cmVzLgoyLiBDb3JyZWN0IHRlc3QgZmFp
bHVyZSBpbiBlcm9mc190ZXN0IGluIG5ld2VyIExpbnV4IGRpc3Ryb3MgY2F1c2VkCmJ5IGEgY2hh
bmdlIGluIG1rZnMuZXJvZnMgdG8gbGltaXQgdGhlIG1heGltdW0gZmlsZSBzeXN0ZW0gbGFiZWwK
bGVuZ3RoIHRvIDE1IGNoYXJhY3RlcnMuIFJlZHVjZSB0aGUgbGFiZWwgdXNlZCBmb3IgdGVzdGlu
ZyB0byB3b3JrCndpdGhpbiB0aGlzIGxpbWl0LgozLiBDb3JyZWN0IHRlc3QgZmFpbHVyZSBpbiBl
eHQyMzRfdGVzdCBpbiBuZXdlciBMaW51eCBkaXN0cm9zIGNhdXNlZApieSBhIGNoYW5nZSBpbiBl
MmZzcHJvZ3MgdGhhdCByZW1vdmVkIHRoZSBhYmlsaXR5IHRvIHNldCAidmVyc2lvbiAwIgpleHQy
IGZpbGUgc3lzdGVtcyB1c2luZyB0aGUgIi1yIiBmbGFnLiBJbnN0ZWFkIGEgbmV3IGZsYWcgaXMg
YWRkZWQKdG8gc3VwcG9ydCB0aGlzLiBVcGRhdGUgdGhlIHRlc3QgdG8gc3VwcG9ydCB0aGUgb2xk
IG1ldGhvZCBpbiBvbGRlcgpkaXN0cm9zIGFuZCB0aGUgbmV3IG1ldGhvZCBpbiBuZXdlciBkaXN0
cm9zLgoKQ2hhbmdlcyBzaW5jZSB2NToKLSBDaGFuZ2UgcmV0dXJuIGNvZGUgZnJvbSA3NyB0byA5
OSBpbiB6c3RkIHRlc3QKCkNoYW5nZXMgc2luY2UgdjQ6Ci0gQ2hhbmdlIHJldHVybiBjb2RlIGZy
b20gOTkgdG8gNzcgaW4genN0ZCB0ZXN0CgpDaGFuZ2VzIHNpbmNlIHYzOgotIFJlYmFzZSBjaGFu
Z2VzIGFnYWluc3QgY3VycmVudCBtYXN0ZXIgYnJhbmNoLgoKQ2hhbmdlcyBzaW5jZSB2MjoKLSBD
aGFuZ2UgcmV0dXJuIGNvZGUgZnJvbSA3NyB0byA5OSBpbiB6c3RkIHRlc3QKCkNoYW5nZXMgc2lu
Y2UgdjE6Ci0gUmVtb3ZlIHVucmVsYXRlZCBjaGFuZ2VzIHRvIC5naXRpZ25vcmUKCkFuZHJldyBI
YW1pbHRvbiAoMyk6CiAgdGVzdHM6IFNwbGl0IFpGUyBaU1REIFRlc3QgSW50byBOZXcgRmlsZQog
IHRlc3RzOiBBdm9pZCBUZXN0IEZhaWx1cmUgaW4gZXJvZnMgZm9yIGxhYmVsIGxlbmd0aAogIHRl
c3RzOiBTdXBwb3J0IENoYW5nZWQgbWtmcy5leHQyIEJlaGF2aW9yIGZvciAtciBGbGFnCgogLmdp
dGlnbm9yZSAgICAgICAgICAgICAgICAgICB8ICAxICsKIE1ha2VmaWxlLnV0aWwuZGVmICAgICAg
ICAgICAgfCAgNiArKysrKysKIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCAxMyArKysr
KysrKysrLS0tCiB0ZXN0cy96ZnNfdGVzdC5pbiAgICAgICAgICAgIHwgIDEgLQogdGVzdHMvemZz
X3pzdGRfdGVzdC5pbiAgICAgICB8IDMwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwog
NSBmaWxlcyBjaGFuZ2VkLCA0NyBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQogY3JlYXRl
IG1vZGUgMTAwNjQ0IHRlc3RzL3pmc196c3RkX3Rlc3QuaW4KCi0tIAoyLjQzLjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
