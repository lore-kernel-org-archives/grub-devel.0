Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EBF5CCA0FFE
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 13:04:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utQgV-0003Je-RD; Tue, 02 Sep 2025 09:04:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1utPeT-00071G-0c
 for grub-devel@gnu.org; Tue, 02 Sep 2025 07:58:17 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1utPeM-0003oD-Qg
 for grub-devel@gnu.org; Tue, 02 Sep 2025 07:58:16 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1756814287;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=dn/99zaezvj4K4ZV2NMTFNbONJjzRFCDbBlQkEprTMU=;
 b=iR7MUQBQ9GimH7qksyVLlKC3QHObpkFvLSPG8FM5S+jlNMv0/A4ZoKDULzdFSV9GeOWsZU
 UCKWP9RIUh8ZH5ps5hQdotlPGY0gRr4wLh5W5mY1kzVc+0iTOq790xKpGHhHcD2ZQeE3uC
 2ZXc9l3PmDyZBQgS2VHbTnaltdd3H2Q=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-396-MGUcdP6SOxegHdO5PqyhEg-1; Tue, 02 Sep 2025 07:56:01 -0400
X-MC-Unique: MGUcdP6SOxegHdO5PqyhEg-1
X-Mimecast-MFC-AGG-ID: MGUcdP6SOxegHdO5PqyhEg_1756814160
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-45b8af0b986so15135065e9.1
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 04:56:01 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756814160; x=1757418960;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=dn/99zaezvj4K4ZV2NMTFNbONJjzRFCDbBlQkEprTMU=;
 b=aLQ3eUpn/r1QvyrM9Y6JV6iH4iOpYIWXb/9xYvi31aigJPRNeW8Q+4BGYFpmyrL3Xq
 TQAWH0M5fyeYHjhTaEwzJFlReS9ix7n7S/VJsWR26XdUynHMX5v4MAT6k5wmNySCiiC/
 lfykdqz5WM6AH8uE4/naIabbt+znqt+Uze4XIjbRidRIfuC6KxPgmuPN6IlrECK61c0m
 fhBvQiNs0JAz0C93+gw/JEOXbzbddfm1+k6sydzi3bGcCeaFpUnNunNJyw5JK1LTvIzO
 ndVs+wCsNl0io7lMGnmripkj4b5lNIgc8BEKrrFmqaYZnxJ4Q14i2spsGTZjurZs95oM
 G4nA==
X-Gm-Message-State: AOJu0YxIXmNT/bjtXqzU9c1k6V2fj663StWrXO6CIm7YFV0pTZyruTsL
 D8SydI6mLqxlnPG209M8qTN4vbsDvx8pVCLuYJkmAfTfeh9HQm3ZTRSfFPXvIBt1oWBvVTSBCoT
 FjPWGwqWR+p0MvMswMyIx3c4CiPdThh0JWgz4OPRbDtAdYzsAHLH9mRpzocImtG+ur+gYNfGhJ5
 Y8FPJUzAcdAfA1dH07QbmpvaxOr6mjKz06hjpk
X-Gm-Gg: ASbGncva+ibu9mNzNTbTtqEkuVUILxP93zBaIiYxKNToMz6/JUQyt70jmHHXWnpDbIu
 nhweTf/SHWqBtG2qhfoFXXnsp1KJkFQxwPCXrSzrRGWyl6ZTqPYt51peMd3lXLWIss/QkQSXKAM
 jtQ3CAtqD3alHXHWx3WmppGOAGQHCr+ZmAZgiTYVr+lWxEH9LgsKIM3dut/e7I1yCUhUBsWGINR
 wmaUeB9RC2JaYEJxnLn9zarXDR+MVhxKxJihhTdrEeBA2YeF81Q9vq12svU3GH9wWLmKjdb4Re2
 YWISX2lM9WuD+QYItQmqQ3ioU+rHDCYT+V0=
X-Received: by 2002:a05:600d:11a:b0:45b:86bb:af5f with SMTP id
 5b1f17b1804b1-45b86bbb151mr59333855e9.6.1756814159564; 
 Tue, 02 Sep 2025 04:55:59 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGy9vJQMjffxRLkCUPgSdPAgV1MdsEYftZgSdC1qcyGSDgg2WTB+Ux0RVyLRwimuxCDhqOMNQ==
X-Received: by 2002:a05:600d:11a:b0:45b:86bb:af5f with SMTP id
 5b1f17b1804b1-45b86bbb151mr59333675e9.6.1756814159044; 
 Tue, 02 Sep 2025 04:55:59 -0700 (PDT)
Received: from p1.libvirt ([87.89.125.1]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3d690f2ebb9sm9116117f8f.20.2025.09.02.04.55.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 04:55:58 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2] lsefi: fixed memory leaks
Date: Tue,  2 Sep 2025 13:55:15 +0200
Message-ID: <20250902115514.415430-2-rmetrich@redhat.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2MyXun-HVniZaNJt33jsDqg2lCsEHaRm69jnAnQHQ5I_1756814160
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 02 Sep 2025 09:04:25 -0400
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
From: =?utf-8?q?Renaud_M=C3=A9trich_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>,
 dkiper@net-space.pl
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmVuYXVkIE3DqXRyaWNoIDxybWV0cmljaEByZWRoYXQuY29tPgotLS0K
IGdydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYyB8ICA0ICsrKysKIGluY2x1ZGUvZ3J1Yi9l
ZmkvZWZpLmggICAgICAgICB8IDI3ICsrKysrKysrKysrKysrKysrKysrKysrKysrKwogMiBmaWxl
cyBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2VmaS9sc2VmaS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCmluZGV4IDdi
ODMxNmQ0MS4uYmRhMjVhM2E5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xz
ZWZpLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCkBAIC0xMjcsOCArMTI3
LDEyIEBAIGdydWJfY21kX2xzZWZpIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAo
KHVudXNlZCkpLAogCSAgICBncnViX3ByaW50ZiAoIiAgJXBHXG4iLCBwcm90b2NvbHNbal0pOwog
CX0KIAorICAgICAgaWYgKHByb3RvY29scykKKwlncnViX2VmaV9mcmVlX3Bvb2wgKHByb3RvY29s
cyk7CiAgICAgfQogCisgIGdydWJfZnJlZSAoaGFuZGxlcyk7CisKICAgcmV0dXJuIDA7CiB9CiAK
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggYi9pbmNsdWRlL2dydWIvZWZpL2Vm
aS5oCmluZGV4IGI0ZDJmMmQ0Ni4uNTM4YmRjZGE4IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIv
ZWZpL2VmaS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvZWZpLmgKQEAgLTcxLDYgKzcxLDcgQEAg
RVhQT1JUX0ZVTkMoZ3J1Yl9lZmlfZ2V0X21lbW9yeV9tYXApIChncnViX2VmaV91aW50bl90ICpt
ZW1vcnlfbWFwX3NpemUsCiAJCQkJICAgICAgZ3J1Yl9lZmlfdWludG5fdCAqZGVzY3JpcHRvcl9z
aXplLAogCQkJCSAgICAgIGdydWJfZWZpX3VpbnQzMl90ICpkZXNjcmlwdG9yX3ZlcnNpb24pOwog
dm9pZCBncnViX2VmaV9tZW1vcnlfZmluaSAodm9pZCk7CisKIGdydWJfZWZpX2xvYWRlZF9pbWFn
ZV90ICpFWFBPUlRfRlVOQyhncnViX2VmaV9nZXRfbG9hZGVkX2ltYWdlKSAoZ3J1Yl9lZmlfaGFu
ZGxlX3QgaW1hZ2VfaGFuZGxlKTsKIHZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9lZmlfcHJpbnRfZGV2
aWNlX3BhdGgpIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcCk7CiBjaGFyICpFWFBPUlRfRlVO
QyhncnViX2VmaV9nZXRfZmlsZW5hbWUpIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcCk7CkBA
IC0xOTMsNCArMTk0LDMwIEBAIHN0cnVjdCBncnViX25ldF9jYXJkOwogZ3J1Yl9lZmlfaGFuZGxl
X3QKIGdydWJfZWZpbmV0X2dldF9kZXZpY2VfaGFuZGxlIChzdHJ1Y3QgZ3J1Yl9uZXRfY2FyZCAq
Y2FyZCk7CiAKK3N0YXRpYyBpbmxpbmUgZ3J1Yl9lZmlfc3RhdHVzX3QKK19fYXR0cmlidXRlX18o
KF9fdW51c2VkX18pKQorZ3J1Yl9lZmlfYWxsb2NhdGVfcG9vbCAoZ3J1Yl9lZmlfbWVtb3J5X3R5
cGVfdCBwb29sX3R5cGUsCisJCQlncnViX2VmaV91aW50bl90IGJ1ZmZlcl9zaXplLAorCQkJdm9p
ZCAqKmJ1ZmZlcikKK3sKKyAgZ3J1Yl9lZmlfYm9vdF9zZXJ2aWNlc190ICpiOworICBncnViX2Vm
aV9zdGF0dXNfdCBzdGF0dXM7CisKKyAgYiA9IGdydWJfZWZpX3N5c3RlbV90YWJsZS0+Ym9vdF9z
ZXJ2aWNlczsKKyAgc3RhdHVzID0gYi0+YWxsb2NhdGVfcG9vbChwb29sX3R5cGUsIGJ1ZmZlcl9z
aXplLCBidWZmZXIpOworICByZXR1cm4gc3RhdHVzOworfQorCitzdGF0aWMgaW5saW5lIGdydWJf
ZWZpX3N0YXR1c190CitfX2F0dHJpYnV0ZV9fKChfX3VudXNlZF9fKSkKK2dydWJfZWZpX2ZyZWVf
cG9vbCAodm9pZCAqYnVmZmVyKQoreworICBncnViX2VmaV9ib290X3NlcnZpY2VzX3QgKmI7Cisg
IGdydWJfZWZpX3N0YXR1c190IHN0YXR1czsKKworICBiID0gZ3J1Yl9lZmlfc3lzdGVtX3RhYmxl
LT5ib290X3NlcnZpY2VzOworICBzdGF0dXMgPSBiLT5mcmVlX3Bvb2woYnVmZmVyKTsKKyAgcmV0
dXJuIHN0YXR1czsKK30KKwogI2VuZGlmIC8qICEgR1JVQl9FRklfRUZJX0hFQURFUiAqLwotLSAK
Mi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
