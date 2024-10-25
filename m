Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4830ED10399
	for <grub-devel@archiver.kernel.org>; Fri, 25 Oct 2024 01:38:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t49HZ-0004Yl-2r; Thu, 24 Oct 2024 21:38:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49HX-0004YE-Jv
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:38:27 -0400
Received: from mail-io1-xd2d.google.com ([2607:f8b0:4864:20::d2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t49HW-0000zw-8z
 for grub-devel@gnu.org; Thu, 24 Oct 2024 21:38:27 -0400
Received: by mail-io1-xd2d.google.com with SMTP id
 ca18e2360f4ac-83ab5b4b048so65145739f.2
 for <grub-devel@gnu.org>; Thu, 24 Oct 2024 18:38:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729820305; x=1730425105; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=9QJaXJGwsoKV5JUpRLWKrVlj207XlStlzxxv/SNfSZQ=;
 b=WTMq1d7BsavJ8YhPAuOXmc5Ld8eWPxCQcH+5f1O+UUbri3Xaj9UeVHKK1ryYEd6AMZ
 ai9GnpoqVgg5UAQ1SCwITrqKXwXsrgp91V5UiVu4PsFTXXfw7ivUZx5KctXY+l1nvF9R
 ZFWimPUPlEvblL3c8HUMi2o60wEsNmgzUMtGUYCi84rFhXWfRO1V+7teSwMLE14AL455
 89wDFeb7g8VXSFuJ0p4eZVYgu2wxJzHUCPz7mFYRoewvc0yeOIwfDUoQMFVEAM2bxNzH
 sxR2caKkVfBFh3CvJptr46nwaSh8wZfC7zl/TqPVpzr7iIn5s6aY9Z91rviKQNfFyC+P
 KO1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729820305; x=1730425105;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9QJaXJGwsoKV5JUpRLWKrVlj207XlStlzxxv/SNfSZQ=;
 b=Mu+h6kVGS9XQz4q7ucLRIjFiFxxy0EkggwV99ot8f+LoE5sigcUB7LbznfzWUP2iAV
 a9cHdmG17GXS6f956hoVTXdNYZaME5WTM7ZCMruDYgnINX9OAEQzqgiSyU5n5H4SEMkw
 niEyjP5bgJGlWe9NUM2UpQkJ84iy1MkZBJ7JYZgyyayxGTFBFzKXykwdcYonKugEWoPP
 pybPkwrv2tAexmkLsEFyezSxCEOoYXWnNxMYt+9EqRUoJsAhvCnUHUGmL35N+MM/PicW
 RtIar6/JUurMqzL/BZVTRS3Okne7HRBoaO0XwBtsCA63U7lR+2NN1RTAe+3j0Yg+kmVe
 rACQ==
X-Gm-Message-State: AOJu0Yxp30cYPLA0tUqgLaWzgj5Rp3lUdOKkb1dE4TFbNsQCWjKfsMoG
 Qehst8sHu5tef1EjCodvoeVHhDL++6noHf7SN4chPpsMcvDCDfRi40etKVAe
X-Google-Smtp-Source: AGHT+IFW5LnUhXxY10BM1BNUV+OyVkU2dXal6WBJ1eMt2kwqp3R4J2BTUHIQq/NJhpAIey/FPjySYg==
X-Received: by 2002:a05:6602:2c09:b0:831:e9a8:ce2a with SMTP id
 ca18e2360f4ac-83b0401edc2mr448432539f.3.1729820304736; 
 Thu, 24 Oct 2024 18:38:24 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4dc727b06c2sm23700173.163.2024.10.24.18.38.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Oct 2024 18:38:24 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 0/3] docs: Small Fixes for Network, Secure Boot, PXE
Date: Thu, 24 Oct 2024 20:37:51 -0500
Message-Id: <20241025013754.10532-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2d;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Q3VycmVudGx5IHRoZSBHUlVCIE1hbnVhbCBoYXMgYSBmZXcgc21hbGwgaXNzdWVzIGNhcHR1cmVk
IGluIGJ1ZwpyZXBvcnRzICg1NDQ4MCwgNjIwMDQsIGFuZCA2NTE1MikuIFRoZXNlIGFyZSByZWxh
dGVkIHRvIGlzc3VlcyBpbgpkb2N1bWVudGF0aW9uIGZvciBlbnZpcm9ubWVudCB2YXJpYWJsZXMg
InB4ZV9kZWZhdWx0X3NlcnZlciIsCiJweGVfZGVmYXVsdF9nYXRld2F5IjsgaW5jb3JyZWN0IHN0
YXRlbWVudCB0aGF0ICJjaGFpbmxvYWRlciIgZG9lcwpub3Qgc3VwcG9ydCBzZWN1cmUgYm9vdDsg
YW5kIGFuIGlzc3VlIGluIG5ldHdvcmsgYm9vdCBkb2N1bWVudGF0aW9uCmZvciB0aGUgc2VhcmNo
ZWQgZ3J1Yi5jZmcgbmFtZS4KClRoZXNlIGlzc3VlcyBoYXZlIGJlZW4gdXBkYXRlZCBpbiB0aGUg
Z3J1YiBtYW51YWwsIGdydWIudGV4aS4KCkZyb20gdXNlciBwZXJzcGVjdGl2ZSwgdGhpcyBwYXRj
aCBpbXByb3ZlcyAvICBjb3JyZWN0cyAvIGNsYXJpZmllcwpkb2N1bWVudGF0aW9uIGFyb3VuZCBQ
WEUsIFNlY3VyZSBCb290LCBhbmQgTmV0d29yayBib290aW5nLgoKQ2hhbmdlcyBpbiB2MzoKCS0g
U3BsaXQgcGF0Y2hlcyBieSBidWcgcmVwb3J0IGZpeGVkLgoJLSBDb3JyZWN0ZWQgIkNsb3NlcyIg
dG8gIkZpeGVzIiBpbiBjb21taXRzLgpDaGFuZ2VzIGluIHYyOgoJLSBSZWdlbmVyYXRlIHBhdGNo
IGFnYWluc3QgY3VycmVudCBtYXN0ZXIgYnJhbmNoLgoKQW5kcmV3IEhhbWlsdG9uICgzKToKICBD
b3JyZWN0IGRvY3VtZW50YXRpb24gZm9yIHB4ZV9kZWZhdWx0X3NlcnZlciwgcHhlX2RlZmF1bHRf
Z2F0d2F5LCBhbmQKICAgIHB4ZV9ibGtzaXplLiBPbmx5IHB4ZV9kZWZhdWx0X3NlcnZlciBpcyBh
Y3R1YWxseSB1c2VkIChhbGlhcyBmb3IKICAgIG5ldF9kZWZhdWx0X3NlcnZlcikgc28gY2FwdHVy
ZSB0aGlzLCBhbmQgcmVtb3ZlIHRoZSBvdGhlciB0d28uCiAgQ29ycmVjdCBkb2N1bWVudGF0aW9u
IGZvciBzZWN1cmUgYm9vdCB3aXRoIFVFRkkgdG8gcmVtb3ZlIHN0YXRlbWVudAogICAgdGhhdCBj
aGFpbmxvYWRlciBkb2VzIG5vdCB3b3JrIHdpdGggc2VjdXJlIGJvb3QsIGFzIHRoaXMgd2FzIGFk
ZGVkCiAgICBieSBhIHByZXZpb3VzIEdSVUIgdXBkYXRlLgogIENvcnJlY3QgdGhlIGRvY3VtZW50
YXRpb24gZm9yIHRoZSBncnViLmNmZyBzZWFyY2hpbmcgdmlhIG5ldHdvcmsgdGhhdAogICAgd2ls
bCBiZSBkb25lIGJhc2VkIG9uIGEgZ2l2ZW4gTUFDIGFkZHJlc3MgKHdhcyBtaXNzaW5nIHRoZSBF
dGhlcm5ldAogICAgVHlwZSAtIDAxKS4KCiBkb2NzL2dydWIudGV4aSB8IDM1ICsrKysrKysrKysr
Ky0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygr
KSwgMjMgZGVsZXRpb25zKC0pCgotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
