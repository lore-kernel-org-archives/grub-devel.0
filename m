Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 81B4CEE4983
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:42:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJr2-0002WK-Io; Wed, 11 Sep 2024 05:41:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJr1-0002OU-56
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:39 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqy-0006Rc-Oj
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:38 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5356ab89665so7881141e87.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:41:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047694; x=1726652494; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=20e1B0tChF/PEmAwhNEWtCUT64w1ciudTLbszuZc7RY=;
 b=Y4IC2hyLEKwMLG2jrP8q3K0m0BWsHsabAVItpAybLZPBSTwsClrcK8zJ+iS4mniUcd
 LyN0P5JkrOOw/NgNvBzqPIlcjEI9o3v6ZBKQO5xVlChswNetDWFYWTEifLihcSyc2Tjt
 vjJ6AqIa8B1FF34LbM21dP58JIn11tCKDPW1uIAwK3LSXY8q2TXOu9twnUZdAAcNYE8I
 c3e4MGsmlmvSrlW3JwVOPIDrSsYSxx6XVJ3fRw+HSxoix89Pyrc3nFX2R0fnUJwwyD0Q
 Pc6YQmWNngrUJMW1gftGjbbCIJp294z/DWTC/XlJaUqDZ5JQkjc12OIF320kSHZazIb1
 mWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047694; x=1726652494;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=20e1B0tChF/PEmAwhNEWtCUT64w1ciudTLbszuZc7RY=;
 b=lRmMj+n+kgHNmiIN9ePT00uI2y4spNlA6NE12+ruJyfN5FuYVAk9vgM4IvBwnjc4nK
 N2cy6NS6sskB8B4B3WKFHU0Ti0GFDoZW1NuBjxzI24ewJ5BN5OORN+tFb1V+KIQS4LXS
 rK06ksdCju6lyIKxQyUExvuOOelCiHzmWI8uOgc5e5O0ZwDEnB9n8l2xjZKt1vL0KYPP
 Nu3BiKojnm3dtwZt5P+R41T5Bp1zc1Sf1loC51QNLugP/FiobVNWwf6H+9AKkbphOSm4
 x8Gqm53nliHaORV31glEq4PPcP+HCnAjMWMveGKc+B35UfnuWV+XWb6OlAxQJIl9BWx5
 wdvA==
X-Gm-Message-State: AOJu0Yw0NF0NzWZpS9jv+ga+QCzxhNPm4MANqkKLDpiMJQ/8s+6Zlarr
 aFcOo4MucqLqzzZgImn7Q08YLX/JySEexASBQGMFhMLaMvAYSPebcM+iCw==
X-Google-Smtp-Source: AGHT+IEpF7R0fX318+fuOkK1NVBfdOKiYQjeXoQox79sRAPjRV9k2Tza/x7JPLbrUMRdjn7OHY8crA==
X-Received: by 2002:a05:6512:3b0d:b0:530:e1ee:d95 with SMTP id
 2adb3069b0e04-536587aa5c7mr9676051e87.1.1726047693950; 
 Wed, 11 Sep 2024 02:41:33 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f8cad44sm1515552e87.150.2024.09.11.02.41.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:41:33 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 6/8] btrfs: Add an explicit GRUB_PACKED
Date: Wed, 11 Sep 2024 12:41:23 +0300
Message-Id: <20240911094125.1813-6-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911094125.1813-1-phcoder@gmail.com>
References: <20240911094125.1813-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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

T3RoZXJ3aXNlIGNsYW5nIG9uIGFybSBjb21wbGFpbnMKLS0tCiBncnViLWNvcmUvZnMvYnRyZnMu
YyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9idHJmcy5jIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMK
aW5kZXggYmEwYzU4MzUyLi4wYjA2YmM4MjQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9idHJm
cy5jCisrKyBiL2dydWItY29yZS9mcy9idHJmcy5jCkBAIC0yMjIsNyArMjIyLDcgQEAgc3RydWN0
IGdydWJfYnRyZnNfZXh0ZW50X2RhdGEKICAgICAgIGdydWJfdWludDY0X3QgY29tcHJlc3NlZF9z
aXplOwogICAgICAgZ3J1Yl91aW50NjRfdCBvZmZzZXQ7CiAgICAgICBncnViX3VpbnQ2NF90IGZp
bGxlZDsKLSAgICB9OworICAgIH0gR1JVQl9QQUNLRUQ7CiAgIH07CiB9IEdSVUJfUEFDS0VEOwog
Ci0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
