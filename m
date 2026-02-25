Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2C1A6FD374E
	for <grub-devel@archiver.kernel.org>; Wed, 25 Feb 2026 13:47:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvFEX-0007x5-El; Wed, 25 Feb 2026 08:47:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <miklelappo@gmail.com>)
 id 1vvEbb-0002lj-NX
 for grub-devel@gnu.org; Wed, 25 Feb 2026 08:07:07 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <miklelappo@gmail.com>)
 id 1vvEba-0005Tb-7B
 for grub-devel@gnu.org; Wed, 25 Feb 2026 08:07:07 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-48370174e18so36784525e9.2
 for <grub-devel@gnu.org>; Wed, 25 Feb 2026 05:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772024821; x=1772629621; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=v5f9pnt6DJLeE0Ib/8OVktQaz3Q0L2+sdl/W3oDphKk=;
 b=b5k7pYEGfuem7pXBu3TCX7jZUgOm/5Y1AUySUGrZraeSB1JBSZVF8UigpzFYWa12M0
 QOQzgUpnmUcz2hWpfs+elhjKpEYaNXTMw4mJhD4lr4OYGGcyva/o+gbOVqTT+5Io+RDj
 yhaRc4HCdO6FiKugrKDyWZAQIzIZvnkNNkZ4J1rBIsWnhkcrNeoAcVtQNN0oJ+a8+2U7
 1cQr30wJws25qRz69/CmnjBYuBUzYNrKUkyWbLkDd+1hJPYEsKQfJIHkGO8FPf/Xk4ef
 yLoB7hxpXjcy0nYiyyjfMl4kyXB3aMEBMGKQC6CZP6ot0yF0X3TbgHaY9sZpjsOZkpsW
 Tnxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772024821; x=1772629621;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=v5f9pnt6DJLeE0Ib/8OVktQaz3Q0L2+sdl/W3oDphKk=;
 b=G/H8HWi4QZLLQ71CjFtORPVzt0AhxBekKmhNFkKqwyoXHdE6O0iKP4+JggVH1BBVwP
 7eJXattCk/wXu5U/qqiLH5ymB5TDC0qoePRnaB/1CKpMCDd0YP65UPCnplDkzAEQNrO4
 rpoksg0+apRJvKwr6VmE7Z1R1lApaqmXOzbrdAES1rDwZu2495+beE/0oRTddefRI5Pp
 EKTgcm8RKz76m1ZS6UNSZu/gG7XPR7c4WnzdcVYfHyEcCKJzKToBddv3kn/19S7FdAwX
 I1EA99GsST+mMZSRg2tUhu/bwmYuxF/TM2lEss+TEHSDmp2QvqFnWvqP49crwlJJyF6B
 e2iw==
X-Gm-Message-State: AOJu0Yx3vylmv+zJtxQXGdladi+e1O6XmLw/Mkj2WBedKLLpbpZr6BwE
 WmnLvjZudgeBlSE1TFKjOsu85QYK5baHuc0H7Aw+h5EpC7B0s5+MN+BioxoCzgKU
X-Gm-Gg: ATEYQzy0zGsUNWCUpUmiBtYz/IPBrgtvvKDULpmRfkm31iH0e4ZLN27nDH82tS4iLof
 dXvIMGV9kI2+l7+lsafvegUbl5ApJ3oPLQ2q8MC2Bg9cuOChhiBco4TMs9Lbi0gu051Ft1+oH/x
 a5DO4G/NlQhzOeaGhWYUjf+qailrnwY1HHD+1JXPsARWwh1BDxV+BKVI6UwtIHhtHeN+UGJBzzy
 lAw7TM05coL+cbejS5QDs6Q7qHTvSvjbEHwhD7Ul7z6nxQ9LK4a16IaRSc+wQ5BhKfXqO+mx/y/
 eME93SbHmCvLuoTv/xKSuFffgG45BMHD+1aMnJJU7UaVBoaCrx7+z+IhRjPi2WQ6lD8jPZmhm5S
 eyDqIbQ2uOVTWt96CsTgoMn6qaMR4KYQltG5f4KERWCOnTVupnthrLULBiYEnNR8cyKQO6CWjhx
 0WvOOI2jkOvPks0JHCyTO+4Nouy01052ecDGyW1+FJ7jM8oJxg/5xK+kfTOUPNeX4KUOifmyw=
X-Received: by 2002:a05:600c:6091:b0:483:badb:618b with SMTP id
 5b1f17b1804b1-483c219fbb1mr5873595e9.24.1772024820854; 
 Wed, 25 Feb 2026 05:07:00 -0800 (PST)
Received: from localhost (179.177.89.34.bc.googleusercontent.com.
 [34.89.177.179]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-43970d3ff27sm35648096f8f.22.2026.02.25.05.07.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Feb 2026 05:07:00 -0800 (PST)
From: miklelappo@gmail.com
To: grub-devel@gnu.org
Cc: Mikhail Lappo <miklelappo@gmail.com>
Subject: [PATCH] loader/efi/fdt: Ensure FDT blob is 8-byte aligned
Date: Wed, 25 Feb 2026 14:06:57 +0100
Message-ID: <20260225130657.397722-1-miklelappo@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=miklelappo@gmail.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 25 Feb 2026 08:47:19 -0500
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

RnJvbTogTWlraGFpbCBMYXBwbyA8bWlrbGVsYXBwb0BnbWFpbC5jb20+CgpsaWJmZHQgcmVxdWly
ZXMgdGhlIEZEVCBibG9iIHRvIGJlIDgtYnl0ZSBhbGlnbmVkLiBUaGUgYWxpZ25tZW50IGlzCnZh
bGlkYXRlZCBpbiBmZHRfY2hlY2tfaGVhZGVyKCksIGFuZCBtaXNhbGlnbmVkIGJsb2JzIG1heSBi
ZSByZWplY3RlZApvciBjYXVzZSBmYWlsdXJlcyBvbiBhcmNoaXRlY3R1cmVzIHRoYXQgZW5mb3Jj
ZSBzdHJpY3QgYWxpZ25tZW50LgoKQ3VycmVudGx5IHRoZSBibG9iIGlzIGFsbG9jYXRlZCB3aXRo
IGdydWJfbWFsbG9jKCksIHdoaWNoIGRvZXMgbm90Cmd1YXJhbnRlZSA4LWJ5dGUgYWxpZ25tZW50
LiBSZXBsYWNlIGl0IHdpdGggZ3J1Yl9tZW1hbGlnbig4LCBzaXplKQp0byBlbnN1cmUgdGhlIHJl
cXVpcmVkIGFsaWdubWVudC4KClNpZ25lZC1vZmYtYnk6IE1pa2hhaWwgTGFwcG8gPG1pa2xlbGFw
cG9AZ21haWwuY29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jIHwgMyArKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5j
CmluZGV4IGU1MTBiMzQ5MS4uZjI1ZDM2MmQzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVy
L2VmaS9mZHQuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYwpAQCAtMzgsNiArMzgs
NyBAQCBzdGF0aWMgdm9pZCAqZmR0OwogI2RlZmluZSBGRFRfQUREUl9TSVpFX0VYVFJBICgoMiAq
IGdydWJfZmR0X3Byb3BfZW50cnlfc2l6ZSAoc2l6ZW9mKGdydWJfdWludDMyX3QpKSkgKyBcCiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVvZiAoRkRUX0FERFJfQ0VMTFNfU1RSSU5H
KSArIFwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mIChGRFRfU0laRV9DRUxM
U19TVFJJTkcpKQorI2RlZmluZSBGRFRfQkxPQl9BTElHTk1FTlQgOAogCiBzdGF0aWMgY29uc3Qg
c3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRpb25zX2ZkdGR1bXBbXSA9IHsKICAgeyJwcm9wIiwJ
J3AnLCAwLCBOXygiR2V0IHByb3BlcnR5LiIpLCBOXygicHJvcCIpLCBBUkdfVFlQRV9TVFJJTkd9
LApAQCAtMTQ1LDcgKzE0Niw3IEBAIGdydWJfY21kX2RldmljZXRyZWUgKGdydWJfY29tbWFuZF90
IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgZ290byBvdXQ7CiAKICAgc2l6ZSA9
IGdydWJfZmlsZV9zaXplIChkdGIpOwotICBibG9iID0gZ3J1Yl9tYWxsb2MgKHNpemUpOworICBi
bG9iID0gZ3J1Yl9tZW1hbGlnbiAoRkRUX0JMT0JfQUxJR05NRU5ULCBzaXplKTsKICAgaWYgKCFi
bG9iKQogICAgIGdvdG8gb3V0OwogCi0tIAoyLjQ0LjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
