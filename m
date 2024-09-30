Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 325A6CCFA16
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 19:06:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svLjF-0000lG-N5; Mon, 30 Sep 2024 15:06:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scottie.shore@gmail.com>)
 id 1svLjC-0000ku-Vq
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:06:39 -0400
Received: from mail-io1-xd2a.google.com ([2607:f8b0:4864:20::d2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <scottie.shore@gmail.com>)
 id 1svLjA-0006X1-36
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:06:38 -0400
Received: by mail-io1-xd2a.google.com with SMTP id
 ca18e2360f4ac-831e62bfa98so207917439f.1
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 12:06:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727723194; x=1728327994; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=1U0nEzggiGVS/FeeZ7HevV18zWttzAHnxtjpvCTQPI4=;
 b=LgugOBO6K0rgxAC9ol7l/0G7/ikGOHnxnig6tjsD+wLodio80ss2X4XGeP3g9SNEqU
 JVwLs806NLBEZ2hyalwckPzoGn1Sg0a8SUlGEO9854ytkazxe4Va5sFaWYKXXevTApWj
 EL4PA2qUzRef9fAPEbJld3GEAQhcwz09SSMBbWx8S8YaLGVcWP4fyWiaRNvO8nz5B/ui
 AyCpz5lGaeYJgXRwTKM4U0CXOUiXn8v3X+9hzLdUNAyW22Lbm/Uzp34ABaag1wbP788L
 eL4Ek+KlToACCzG1cM25rg/SJg3hvY8o/1wn1M8CW1HVgbgSmy5UGD7C1svhJxzlvQY2
 w+/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727723194; x=1728327994;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1U0nEzggiGVS/FeeZ7HevV18zWttzAHnxtjpvCTQPI4=;
 b=NRUr5qPdFJty5GKHtqFWea6BAfHOfk1Hzdl4XYfp/yTnESSNqdwNMFLoZA4JwHqEOh
 nIdoR4ZyYS+R2Nm4VfwCvM3KRhr73vj2vc2W0ZYsv1xw4qIQJqH84rDjS4RIie5CZ+Yd
 9gtVkKvbUZD3ZN789Xe/qOQHZDSHLiYNSsCVMj6VPCRXx0WVQOKli3aQY/owqgv7aPep
 Cyteac88UO7MEmm6NM699qCc35ymS5DtWEQ3I/+U5RVcVE02d/FAfO9eOqIaF93TfpCD
 EuHJjWnk51r8QzM9dNjAXperdAlkfD55YWSTkuxSSwuGZKColSAf5GGZbrUsHd2YNu8q
 pUUw==
X-Gm-Message-State: AOJu0YzBhSzMO43/O5/yD+zQGBKeYIm2PXetid0uh3l4FtfsiwdnsC7l
 bH/k4xsOETK86wrDsbPGgWhgT1Ak4l5HFLpF1RPGnlVY3N0DJGT6zwFICg==
X-Google-Smtp-Source: AGHT+IGAYDuRtNCo3g7T8b3M6VUl87IelUoGMOvRPOf6tdC6KorYva0kSAGq/FaDkdMs0IfTLpWxNw==
X-Received: by 2002:a05:6602:6d19:b0:82c:fb31:2340 with SMTP id
 ca18e2360f4ac-834931e26a3mr886819339f.7.1727723194102; 
 Mon, 30 Sep 2024 12:06:34 -0700 (PDT)
Received: from XPS-8700.home ([131.226.61.180])
 by smtp.googlemail.com with ESMTPSA id
 8926c6da1cb9f-4d888849fc9sm2232285173.65.2024.09.30.12.06.33
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Sep 2024 12:06:33 -0700 (PDT)
From: Scottie Shore <scottie.shore@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] LVM cachevol support
Date: Mon, 30 Sep 2024 14:00:53 -0500
Message-ID: <20240930190539.1070243-2-scottie.shore@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2a;
 envelope-from=scottie.shore@gmail.com; helo=mail-io1-xd2a.google.com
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

VGhlICtzdWZmaXggZm9ybWF0IGlzIGRlc2NyaWJlZCBhcyBhIHN0YXR1cyBmbGFnIGhlcmU6Cmh0
dHBzOi8vZ2l0bGFiLmNvbS9sdm10ZWFtL2x2bTIvLS9ibG9iL21haW4vbGliL2Zvcm1hdF90ZXh0
L2ZsYWdzLmMjTDIzOAoKSSd2ZSBrZXB0IHRoZSBtYXRjaCBzaW1wbGUgYW5kIGluIHRoZSBzdHls
ZSBvZiB0aGUgY29kZSBhcm91bmQgaXQuIFRoZXJlJ3MgYSBuZWVkIGZvciBkZWRpY2F0ZWQgZnVu
Y3Rpb25zIHRvIGl0ZXJhdGUgdGhyb3VnaCB0aGUgTFZNIE1EQSwgYnV0IHRoYXQncyBhIG11Y2gg
bGFyZ2VyIHNjb3BlLgoKSSd2ZSBjb21waWxlZCBhbmQgdGVzdGVkIHRoaXMgY2hhbmdlLiBCZWZv
cmUsIGdydWIncyAibHMiIGRvZXMgbm90IHNob3cgbXkgTFYgd2l0aCBjYWNoZXZvbCwgYW5kIGdy
dWItcHJvYmUgZGV0ZWN0cyBpdCBhcyBhbiAidW5rbm93biBMVk0gdHlwZSIuIEFmdGVyLCBJJ20g
YWJsZSB0byBib290IHdpdGggZ3J1YidzIHJvb3Qgb24gYW4gTFYgd2l0aCBjYWNoZXZvbC4KCkkn
ZCBsaWtlIHRvIGFja25vd2xlZGdlIFBhdHJpY2sgUGxlbmVmaXNjaCwgd2hvIHN1Ym1pdHRlZCBh
IHNpbWlsYXIgcGF0Y2ggd2l0aCBhIGJyb2FkZXIgc2NvcGUsIGFuZCBpc3N1ZXMgd2l0aCBmb3Jt
YXR0aW5nIGFuZCB1bnJlbGF0ZWQgZWRpdHMuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
