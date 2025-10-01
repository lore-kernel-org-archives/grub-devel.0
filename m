Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 117F3CAC5BB
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 00:45:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v47Qp-0001zj-76; Wed, 01 Oct 2025 20:44:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <djvasi@gmail.com>) id 1v43zj-00016V-92
 for grub-devel@gnu.org; Wed, 01 Oct 2025 17:04:15 -0400
Received: from mail-qk1-f172.google.com ([209.85.222.172])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <djvasi@gmail.com>) id 1v43zY-0004Hl-P6
 for grub-devel@gnu.org; Wed, 01 Oct 2025 17:04:14 -0400
Received: by mail-qk1-f172.google.com with SMTP id
 af79cd13be357-85d02580a07so121619385a.0
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 14:03:58 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759352635; x=1759957435;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=WXzqAV4CUgTXg3LIRZW9cQK7iu+GYv2A3ceGAeKX89A=;
 b=f2ZTFeFOmptD+tztW6KWz/yr7pyESaFOxDeUUOofN/uAgv6qyW/Cr9+Mi0e1kulxQC
 ldXjYOjzR0zykj7lfDXGgm5x+d+/xP8TWuQ0rkVJAL1ui5VnV9PoAeZIaUWpsIASFNYl
 LBQLwYykt3Z7e2WBo8W2eXzQhN60R3J+va6mwvPGBcCVmDO6cggpP2KFQyjSILG1Y/bC
 zTITypRHdFFybBhsZedfO48eLQ266L5LcsWxh/pA3vx6/u7fP6bq1crBoML4zP6pdePb
 +pIPhm7qlyO3epJAb+sfRQkB/cz7WyaHDhbIqqA7SxC7+pvuElC30FxfqCdHjtM07XlO
 BfPQ==
X-Gm-Message-State: AOJu0Yz62y6Mx8JpwCCBjYGW6fZuqv50ttGcJXm97decjlLLNf321IsV
 I/pI2oz3dhwevHqFtprzMdPZz8ZX7YioejW7Qd9zQbjoS7M/q0QGt9zcvyhU9mkz
X-Gm-Gg: ASbGncszX63NVOfrMoKtQqjAOK1Hn6P4HHo4vrlD/xvyLXp3Q+oBYC4v1gWzhqNazGz
 jANkyiRZLl4pYxxxsenAvkNslhqTAzfl5j/4Vh0T4jwdvjPjjbTHxuoRENkO6BPMZmSPijKmc3H
 /qKFsxVwETTEOGScqnLxIyeILCm7uUr2GOwbhGw0+emS7bDT/n6OfXwE2YJsEBQqlvxB8+FdTkB
 3qQwcP2YZuSuAuj8LlvygNBx7cpuRjzCyvGz7MgGFjRZiYcXSAvY2GpIB0dSggDzoV45jWVMQOM
 on7MOLArV8UFBT7pdxxJlyHsSrfAqoaVhI8WwAmLkZkU0Sd5GB+yFxREf8dDVFcNh97Aaym/qfZ
 oFOHki2eziqqXcAB0XWXRpgwe6vmtum8VJgkCy//6T/fXrmXAzGnWPepQNSzi8b1v83egWhce3H
 EDB49sRUJpWXH9Yz2ZbZeuTDzj5pZXBlnXpSQIBG09/VuVU4lIF+ysspzOgB/Kkg==
X-Google-Smtp-Source: AGHT+IFyzHLnDliVPUa+zl3QnO6m1t87jFOr0yxwFCUP5h8NsrgWgI+IayEMLCjw9un6tq5GNttxiw==
X-Received: by 2002:a05:6214:20aa:b0:796:e048:ee97 with SMTP id
 6a1803df08f44-878ba68b1demr19076756d6.19.1759352634818; 
 Wed, 01 Oct 2025 14:03:54 -0700 (PDT)
Received: from inchon.home
 (bras-base-mtrlpq3141w-grc-12-65-95-15-171.dsl.bell.ca. [65.95.15.171])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-878bd87b403sm6267566d6.34.2025.10.01.14.03.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 14:03:54 -0700 (PDT)
From: Dave Vasilevsky <dave@vasilevsky.ca>
To: grub-devel@gnu.org
Cc: Dave Vasilevsky <dave@vasilevsky.ca>
Subject: [PATCH] hfsplus: Allow reading files created by Mac OS 9
Date: Wed,  1 Oct 2025 17:03:48 -0400
Message-ID: <20251001210349.802717-1-dave@vasilevsky.ca>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=209.85.222.172; envelope-from=djvasi@gmail.com;
 helo=mail-qk1-f172.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 01 Oct 2025 20:44:23 -0400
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

VGhlIGBwZXJtaXNzaW9uc2AgZmllbGQgb2YgaGZzcGx1cyBmaWxlcyBpcyBvbmx5IHVzZWQgYnkg
TWFjIE9TIFguIFRoaXMKY2F1c2VzIEdydWIgdG8gc2tpcCByZWFkaW5nIGZpbGVzIGNyZWF0ZWQg
YnkgTWFjIE9TIDksIHNpbmNlIHRoZWlyCmZpbGUgbW9kZSBpcyByZWFkIGFzIHVua25vd24uIElu
c3RlYWQsIGFzc3VtZSBmaWxlcyB3aXRoIHplcm8gbW9kZQphcmUgcmVndWxhciBmaWxlcy4KCkZy
b20gVGVjaG5vdGUgMTE1MDogIlRoZSB0cmFkaXRpb25hbCBNYWMgT1MgaW1wbGVtZW50YXRpb24g
b2YgSEZTIFBsdXMKZG9lcyBub3QgdXNlIHRoZSBwZXJtaXNzaW9ucyBmaWVsZC4gRmlsZXMgY3Jl
YXRlZCBieSB0cmFkaXRpb25hbCBNYWMgT1MKaGF2ZSB0aGUgZW50aXJlIGZpZWxkIHNldCB0byAw
LiIKLS0tCiBncnViLWNvcmUvZnMvaGZzcGx1cy5jIHwgNCArKystCiAxIGZpbGUgY2hhbmdlZCwg
MyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Zz
L2hmc3BsdXMuYyBiL2dydWItY29yZS9mcy9oZnNwbHVzLmMKaW5kZXggM2YyMDNhYmNjLi42Nzk5
YmEyNzggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9oZnNwbHVzLmMKKysrIGIvZ3J1Yi1jb3Jl
L2ZzL2hmc3BsdXMuYwpAQCAtNzM2LDcgKzczNiw5IEBAIGxpc3Rfbm9kZXMgKHZvaWQgKnJlY29y
ZCwgdm9pZCAqaG9va19hcmcpCiAJaW50IG1vZGUgPSAoZ3J1Yl9iZV90b19jcHUxNiAoZmlsZWlu
Zm8tPm1vZGUpCiAJCSAgICAmIEdSVUJfSEZTUExVU19GSUxFTU9ERV9NQVNLKTsKIAotCWlmICht
b2RlID09IEdSVUJfSEZTUExVU19GSUxFTU9ERV9SRUcpCisJaWYgKG1vZGUgPT0gMCkgLyogY3Jl
YXRlZCBieSBwcmUtTWFjIE9TIFggKi8KKyAgICAgICAgICB0eXBlID0gR1JVQl9GU0hFTFBfUkVH
OworICAgICAgICBlbHNlIGlmIChtb2RlID09IEdSVUJfSEZTUExVU19GSUxFTU9ERV9SRUcpCiAJ
ICB0eXBlID0gR1JVQl9GU0hFTFBfUkVHOwogCWVsc2UgaWYgKG1vZGUgPT0gR1JVQl9IRlNQTFVT
X0ZJTEVNT0RFX1NZTUxJTkspCiAJICB0eXBlID0gR1JVQl9GU0hFTFBfU1lNTElOSzsKLS0gCjIu
NTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
