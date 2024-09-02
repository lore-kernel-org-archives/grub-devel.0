Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98808C54FC6
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 00:23:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skuqY-00010t-Vg; Sun, 01 Sep 2024 20:23:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqX-00010A-Jz
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:05 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqW-0005a3-42
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:05 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2f025b94e07so35408351fa.0
 for <grub-devel@gnu.org>; Sun, 01 Sep 2024 17:23:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725236581; x=1725841381; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bWgHVAAZhbvDAI7wqe29QYLfSpZQ00T16OwfPrrgiaA=;
 b=ScR/eV4umpxKpvNTlrlvGEhbRgyRPXRjKNM8mQS0FtE9bNOymkfM44X4eF25jROzMV
 1BUXfatp8sGwAQim+n/hwIYG2qjgJ9M8+VeO1JYFdeULm+VpZvat5FuYndZlBmPqgV9X
 eDd22HEy2thmy4cyjiT/H7O3lRmwJjA8Li0s3D0PxmlI8y2hU2oaB7LZqMTfCDl6de52
 E4X3coWPrDz7aEZzpa6S0NVW0Wms0tearT41D5o1seSCUMHzvlmj7WKRuo9B+cHysioM
 wj/2Jm2U34HUbbw4/2KX9Kk+/tgz6554ibD9pCattHVue3QzIOaOBo/KId0P1yQbto58
 u9Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725236581; x=1725841381;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=bWgHVAAZhbvDAI7wqe29QYLfSpZQ00T16OwfPrrgiaA=;
 b=sCbA7qRWyhVrnDWu3FZ219ywaZNvTmnHxMegSl/i82BfJA9z7q+u/w0Ep3r9xwuDaP
 7suqsc+9J/XrBNNb9NVlIOCzsWPdbF30lIkVkWOTwOIy3lGZrtMeLkKl1ESICsFXLK0Z
 gHeysHbGFaQAYl3P5Jdtn+N0hKCvCc2TadpYqP6LDKYWHN1q31u5D11MzqOhke5DNWsK
 4R3noHOFD9RuMkGXRurFqoZ0IZDO2kVKOEgUJP2Ku3fdhwJlbMxkMAYqz7Jxq9CS4ba2
 zDrsYjkOwqZuaJxuSLtuzwMZF7ayZD+n3PemhqH9NV2scEJoFYcpfpIQjLqGdUjZJmM9
 7csg==
X-Gm-Message-State: AOJu0YzEdso7wwH7sKaeGJWN9c/HeXjwMcZ1pHXr2i6ysjR9v2w2qOvI
 Ou4kMuurRak+pPoAfRx+eERrMTTwHvQlDvIhil1TDQlciok9sizoWD3pZQ==
X-Google-Smtp-Source: AGHT+IGJFEgVW2/QGsgURp2RAIAxMZdqrImVcvsOgp1BB6PmeY64boWn9lJTwatM11oIzaBsj9wSdg==
X-Received: by 2002:a2e:a54b:0:b0:2ef:2b06:b686 with SMTP id
 38308e7fff4ca-2f6103a565bmr98110741fa.17.1725236581003; 
 Sun, 01 Sep 2024 17:23:01 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f614ed1565sm15438051fa.6.2024.09.01.17.23.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 01 Sep 2024 17:23:00 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 3/6] xzembed: Silence warning when no BCJ is available
Date: Mon,  2 Sep 2024 03:22:51 +0300
Message-Id: <20240902002254.1008-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240902002254.1008-1-phcoder@gmail.com>
References: <20240902002254.1008-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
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
