Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07A0DCF9C6F
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 05:54:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssc1Y-0000nm-W0; Mon, 23 Sep 2024 01:54:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1X-0000nV-Af
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:15 -0400
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1V-000318-VY
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:15 -0400
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-6c354415c19so30283636d6.2
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 22:54:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727070852;
 x=1727675652; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Q/Wqp2bAD38PsDEXfD7axDlIJX7MPP7B+2vPxb7reY4=;
 b=ohWOp8TITTTewnpo6l88JsCJ1ufCFWTbMl9T9W6/Xs5DtexVxh8gkjMP6thiXnygrX
 p12QUX+JrdA9rohO1et0SfkecmBFXkl2IdLZHhU6V4dsuzrhah2CI8OAK2gRyDcxkUFu
 V98P0IEa3WBcAp7QhRMLUze1Xj7TnvOOXLYvIq1bnWkrnEyXunImqFDAYkK1lPkNO37J
 I+z8Us1fWveoYcp9M/VV5le5IYIJAJSBfNLTrKZXBk+Pd+J2QAitvanNczEXxBuVAHjW
 TVduMwOWrgAdKFYzrDvHqwPCgrh5xbwIO/34G3UT4KYMEBM2w1Iw2EA3OyBkqdm5ub9l
 nwBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727070852; x=1727675652;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Q/Wqp2bAD38PsDEXfD7axDlIJX7MPP7B+2vPxb7reY4=;
 b=FSzNe2dC6yr71D3L26lUcHGzJ8bQzpzwTDSx2uZe6lgEi9O2bxya/7e3+A6tXtzFq3
 ZAocXo7RV8fYFfoyS7pBHy0c7QafhqC9n3iocqCe/DAQU5ng95sLxYEFoBlpyRrWla+k
 UW5xDpEYRad/mqgBxwCiUUwb8af1ZL1X4P5jgQftuG/yvdBcl5567xCv267QZTFRW+yW
 CaO/cJcTFqSCOk0orRuW+XyCBAKz/CAM9+q826bnG7gHjy5R7g+kF0ReI7+ZSOQJGxGj
 eqRl/Ynq2ikUR7IjnnkuhYY/uIam5A9ENKTeYfGiT4CSxHdyzLYDDw4KxNCPVEGXSJ77
 wIlg==
X-Gm-Message-State: AOJu0YzigOUBV8CDNij54ZxEqAUkXEiFVLsnFvpGmKqTmjgZIvnU3Saz
 Hd1qYmRgiHkuDStaKrekYTA00lrpdjMyL++AfuMX6Gx4doQgRaMPcmeiCBgWKLMzwTiOAN/tdVQ
 =
X-Google-Smtp-Source: AGHT+IGy3UlkMR2FktDBhjzB+Mv7LY62jIFRRxjqeVarM8SYfRekbW0fM3pvC4r1+1oeaykpTH8PXQ==
X-Received: by 2002:a05:6214:4b13:b0:6c5:bea9:800b with SMTP id
 6a1803df08f44-6c7bc65b4f8mr157494006d6.10.1727070852163; 
 Sun, 22 Sep 2024 22:54:12 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e586c58sm43725906d6.140.2024.09.22.22.54.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 22:54:11 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] tests/util/grub-shell: Remove the work directory on
 successful run and debug is not on
Date: Mon, 23 Sep 2024 00:53:22 -0500
Message-Id: <1b182a17f8de6e95b24120551f0600681c8dbfb6.1727070469.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1727070469.git.development@efficientek.com>
References: <cover.1727070469.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhpcyByZW1vdmVzIGFsb3Qgb2YgZW1wdHkgZ3J1Yi1zaGVsbCB3b3JraW5nIGRpcmVjdG9yaWVz
IGluIHRoZSBUTVBESVIKZGlyZWN0b3J5LgoKU2lnbmVkLW9mZi1ieTogVGhvbWFzIFNjaG1pdHQg
PHNjZGJhY2t1cEBnbXgubmV0PgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiB8IDEg
KwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRp
bC9ncnViLXNoZWxsLmluIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCmluZGV4IGFlNWY3MTFm
ZTI2Yy4uOThmN2U3Mzk0Nzc4IDEwMDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4K
KysrIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCkBAIC03MTEsNiArNzExLDcgQEAgdGVzdCAt
biAiJGRlYnVnIiB8fCBybSAtZiAiJHtpc29maWxlfSIKIHRlc3QgLW4gIiRkZWJ1ZyIgfHwgcm0g
LXJmICIke3JvbV9kaXJlY3Rvcnl9IgogdGVzdCAtbiAiJGRlYnVnIiB8fCBybSAtZiAiJHt0bXBm
aWxlfSIgIiR7Y2ZnZmlsZX0iICIke2dvdXRmaWxlfSIKIHRlc3QgLW4gIiRkZWJ1ZyIgfHwgcm0g
LWYgIiR3b3JrX2RpcmVjdG9yeS9ydW4uc2giCit0ZXN0IC1uICIkZGVidWciIHx8IHJtZGlyICIk
d29ya19kaXJlY3RvcnkiCiAKIGV4aXQgJHJldAogCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
