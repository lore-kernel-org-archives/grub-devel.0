Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70B32EE49A7
	for <grub-devel@archiver.kernel.org>; Sat, 19 Aug 2023 06:26:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qXFPM-0002KO-4k; Sat, 19 Aug 2023 02:26:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qXFPK-0002Jq-Hm
 for grub-devel@gnu.org; Sat, 19 Aug 2023 02:25:58 -0400
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qXFPI-0000sk-Cb
 for grub-devel@gnu.org; Sat, 19 Aug 2023 02:25:58 -0400
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-1c8be41e5efso944311fac.3
 for <grub-devel@gnu.org>; Fri, 18 Aug 2023 23:25:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692426354;
 x=1693031154; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sXgxJNFprqwIPew3J/pkHrKSSLe0agW8yJdJofxS2Uw=;
 b=QaKlTr0qze96N0fLLpXr222d9NeaT++vFeH4MgTztHPpr40A4lUS7YckMjiwkW4gy0
 i/4wLRldqvhfI+LDFhSOxtS1f8ZiVAac881jR+CalF9wAitcWXZlZMbkYiKOwfDA3gt2
 sNjIK318vf3wmKazi5KNqQmozOxVXwlU874VgC3oJtw+6ns0XZY3kJcwQovGA6qQBN7o
 21cJmNPnSVKlRmFt8J0mnfiwUX80MLy622H92CSRKVYMylk+zfed2s8mWD0VO18a0xzK
 u0eQ1FOvhxJVklg8e9SwLYFa0+o/A+RNl0C9jM8QKlcpD/+WNfRFxWioUuZPAVv9BV6U
 rmEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692426354; x=1693031154;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sXgxJNFprqwIPew3J/pkHrKSSLe0agW8yJdJofxS2Uw=;
 b=QX5j4uAI/vCUksjq1Z/364XDae540Lnwq+LExmUW26FZrubJCbczcAk0Nwtuk7O9/8
 Vxt7hbnAx/hoQ8IDHhR7zhHOIvFUWFjlHyFNIAx2tFwhPIGOiJ1HzvHTmS/TQ/2SmAVc
 2QK6bRM9T4PCIb2iii2z2rGAtijXjOdNLG9gRGsQO7WLIzsREbDSwFtv6T4cQcTsicbC
 UDeG95/NvUw43uqFsuA5nCUGo/hkFIRKAWwLtzrI6sceixqV+mNTtffv4lROUmNIHSFD
 mjzYkHRVEJ3wbp+Ej5e4hSYknHue5+ddPh0L/XEgJvv9nAEMkVJO/OuTeuqa38xVDfly
 8+zw==
X-Gm-Message-State: AOJu0YzLIi23HcF9XT+f1+c46I+GAU9g0fEckchcVLgULMoUF2wkz8L0
 pAJIYh66W/mJQaukMWkU4/lnLzg6keE3c3UKuwg=
X-Google-Smtp-Source: AGHT+IGk6z0dU/y8OGEj7kwJ8o0qnB33SeiYpngGkUVKYehXytS9cGyeZBX6h4cqxsOa6H4v+0tAqg==
X-Received: by 2002:a05:6870:64aa:b0:1bf:1246:4e8c with SMTP id
 cz42-20020a05687064aa00b001bf12464e8cmr1760199oab.11.1692426354085; 
 Fri, 18 Aug 2023 23:25:54 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 cc12-20020a056871e18c00b0019f188355a8sm1845016oac.17.2023.08.18.23.25.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Aug 2023 23:25:53 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/2] docs: Add menu to prevent older makeinfo versions from
 failing
Date: Sat, 19 Aug 2023 01:25:17 -0500
Message-Id: <bb2ddd02946086678ce5716587cbc5d451f1d3dc.1692426184.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692426184.git.development@efficientek.com>
References: <cover.1692426184.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2001:4860:4864:20::2a;
 envelope-from=development@efficientek.com; helo=mail-oa1-x2a.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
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

SXQgaGFzIGJlZW4gcmVwb3J0ZWQgdGhhdCBtYWtlaW5mbyB2ZXJzaW9uIDQuMTNhIGNvbXBsYWlu
cyBhbmQgcmV0dXJucwplcnJvciB3aGVuIG1lbnVzIGZvciBjaGFwdGVyIHN0cnVjdHVyaW5nIGNv
bW1hbmRzIGFyZSBub3QgcHJlc2VudC4gSXQKaXMgYWxzbyBrbm93biB0aGF0IG5ld2VyIG1ha2Vp
bmZvcywgc3VjaCBhcyB2ZXJzaW9uIDYuNywgd2lsbCBjcmVhdGUKZGVmYXVsdCBtZW51cyB3aGVu
IG5lZWRlZC4gU2luY2UgdGhlIG1lbnUgd2lsbCBiZSBjcmVhdGVkIHJlZ2FyZGxlc3MsCmV4cGxp
Y2l0bHkgY3JlYXRlIGl0IHRvIHN1cHBvcnQgb2xkZXIgbWFrZWluZm8gdmVyc2lvbnMuIFRoaXMg
YWxzbwplbmFibGVzIGJ1aWxkaW5nIHRvIGJlIHN1Y2Nlc3NmdWwgd2hlbiBhbiBvbGRlciBtYWtl
aW5mbyBpcyBpbnN0YWxsZWQKYmVjYXVzZSBpbiB0aGF0IGNhc2UgaW5mbyBmaWxlcyBhcmUgYXR0
ZW1wdGVkIHRvIGJlIGdlbmVyYXRlZCB3aXRoIHRoZQoiYWxsIiB0YXJnZXQuCgpSZXBvcnRlZC1i
eTogT2xhZiBIZXJpbmcgPG9sYWZAYWVwZmxlLmRlPgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGRvY3MvZ3J1Yi1kZXYudGV4
aSB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9kb2NzL2dydWItZGV2LnRleGkgYi9kb2NzL2dydWItZGV2LnRleGkKaW5kZXggYTY5NWIwMmYw
NmRmLi4xMjc2YzU5MzAyYWYgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi1kZXYudGV4aQorKysgYi9k
b2NzL2dydWItZGV2LnRleGkKQEAgLTc4OCw2ICs3ODgsMTEgQEAgb3V0IG9mIGl0cyB3YXkgdG8g
YXZvaWQgdXNpbmcgaGFyZHdhcmUgYnJlYWtwb2ludHMgaW50ZXJuYWxseSBhbmQgdXNlcyB0aGVt
IGFzCiBicmllZmx5IGFzIHBvc3NpYmxlIHdoZW4gbmVlZGVkLCB0aHVzIGFsbG93aW5nIHRoZSB1
c2VyIHRvIGhhdmUgYSBtYXhpbWFsCiBudW1iZXIgYXQgdGhlaXIgZGlzcG9zYWwuCiAKK0BtZW51
CisqIE9WTUYgZGVidWcgbG9nOjoKKyogVXNpbmcgdGhlIGdkYmluZm8gY29tbWFuZDo6CitAZW5k
IG1lbnUKKwogQG5vZGUgT1ZNRiBkZWJ1ZyBsb2cKIEBzdWJzZWN0aW9uIE9WTUYgZGVidWcgbG9n
CiAKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
