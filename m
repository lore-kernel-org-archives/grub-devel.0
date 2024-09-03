Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 26CF5CD37AD
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 18:00:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slXoI-0007fU-Pr; Tue, 03 Sep 2024 13:59:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXo8-0007dj-Tu
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:13 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXo7-00085m-Bp
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:12 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5353cd18c20so6790841e87.0
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 10:59:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725386347; x=1725991147; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bWgHVAAZhbvDAI7wqe29QYLfSpZQ00T16OwfPrrgiaA=;
 b=BI1Z4YM0muhaRycP7nB6SevK4irI608C0nUNImsA9tNzbiyvRbzM4vy1YncjqNcj9I
 n3NLagW0F5zhUSudbsosHuAO/xG0mEV79wYjjsnjaZtanoMEQymp4N1iTi7+v8srkfwH
 iZWYajh+Z+0q1P5O3CdXpXN3GhFtM60HRWkDS1H9z7rwhi7ZmregGXenzQ+Cz/P6/qap
 1qsS1MIDy9eA8NHsaO9XCsg+l52AnE1RNoC5S8niI7D6vnzHtXhszY0lZGP5swkud6dZ
 g+p3kjuawPC8CuDZlKURY/TTg676b22pbQ0DZ5i3Ygd7PoKgBHXQ5cpEuJNI7TBbRHLP
 gPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725386347; x=1725991147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=bWgHVAAZhbvDAI7wqe29QYLfSpZQ00T16OwfPrrgiaA=;
 b=plmBqc3jtcxIKsSasxSrPNHXCZ+wmuY43qwz4Sg5kQLwOexRQYAR6AVuCwCqY9yVx3
 adbA0lR1ocujO5VDFz+qrpCSJ+6ufVhSecumUIKVxvHSd/ebve2+LGg9179OMhlOYhzk
 z6um0UamObrtJmiKYhrHPYXvNlhqRxBfS5yo7nP5Jwsn/aki3kRAmYi1YRHtqeRzw3Jq
 2sR0Fy+eaVQRu3vic0NxFK0Mw3j5ZKLb6Tp25SKR4hR4uQCDKI5yKOdQqA/YmVG9K6rO
 YR+BcpWsLPs3TgnO66a8zloaMlE1YrBC9QiSU1Mxskd0aMxHpy2WpFem4TJQH32xhhMX
 bTZg==
X-Gm-Message-State: AOJu0YyztM2Dn99wfG/HUjBI/cjQF9xEEAPSjJu0RC0fRrhDqTyfEjZ+
 g9wHB1TJp06dqB4WzngKKUw7Lq+i41X6bt3kxKA2cHJtdRdAQ5CvBif8twaeyBs=
X-Google-Smtp-Source: AGHT+IHh0lSGuEE0Il5s5GJju+3TbzQ2v/22Yy1xloEi05MZfQVjgZ5mv/wkmFDpU7XOIZQIpmi5Yw==
X-Received: by 2002:a05:6512:3e19:b0:52f:eb:aaca with SMTP id
 2adb3069b0e04-53546b3f7e4mr11099047e87.32.1725386347129; 
 Tue, 03 Sep 2024 10:59:07 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5354079b79csm2079825e87.6.2024.09.03.10.59.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 10:59:06 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 3/7] xzembed: Silence warning when no BCJ is available
Date: Tue,  3 Sep 2024 20:58:48 +0300
Message-Id: <20240903175852.27019-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240903175852.27019-1-phcoder@gmail.com>
References: <20240903175852.27019-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

QkNKIGlzIG5vdCBhdmFpbGFibGUgZm9yIGFsbCBwbGF0Zm9ybXMgaGVuY2UgYXJndW1lbnRzIG1h
eSBlbmQgdXAgdW51c2VkCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNv
ZGVyQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3h6ZW1iZWQveHpfZGVjX2Jjai5jIHwg
MiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi94emVtYmVkL3h6X2RlY19iY2ouYyBiL2dydWItY29yZS9s
aWIveHplbWJlZC94el9kZWNfYmNqLmMKaW5kZXggYmY2YjU4NjJlLi5hZWY0NjM4ZDQgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9saWIveHplbWJlZC94el9kZWNfYmNqLmMKKysrIGIvZ3J1Yi1jb3Jl
L2xpYi94emVtYmVkL3h6X2RlY19iY2ouYwpAQCAtMzUzLDcgKzM1Myw3IEBAIHN0YXRpYyBub2lu
bGluZV9mb3Jfc3RhY2sgc2l6ZV90IGJjal9zcGFyYygKICAqIGF2b2lkIHBvaW50ZXJzIHRvIHN0
YXRpYyBkYXRhIChhdCBsZWFzdCBvbiB4ODYpLgogICovCiBzdGF0aWMgdm9pZCBiY2pfYXBwbHko
c3RydWN0IHh6X2RlY19iY2ogKnMsCi0JCXVpbnQ4X3QgKmJ1Ziwgc2l6ZV90ICpwb3MsIHNpemVf
dCBzaXplKQorCQkgICAgICB1aW50OF90ICpidWYgX19hdHRyaWJ1dGVfXygodW51c2VkKSksIHNp
emVfdCAqcG9zLCBzaXplX3Qgc2l6ZSBfX2F0dHJpYnV0ZV9fKCh1bnVzZWQpKSkKIHsKIAlzaXpl
X3QgZmlsdGVyZWQ7CiAKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
