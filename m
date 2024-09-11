Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73657EE4983
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:39:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJoM-00054s-UR; Wed, 11 Sep 2024 05:38:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoL-0004y9-BV
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:53 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoJ-00061s-Ml
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:38:53 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2f029e9c9cfso12113961fa.2
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:38:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047529; x=1726652329; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kDHe8ouO2EXcMRsRO8c71drnoFPRne0LKyceW3T8IDs=;
 b=X/5AiHS8nYZoJkCpuYFo4h6BuAmbkdkqTETsJIzcZG2HF1ZJUgKfozBMN4cjE4lBOn
 UlQqHeljflbQ44YojYBl5uxBxlrI3IsC/DmI0lXgBfbOAZ5rxfEm1vtC3gL34uZY8r7h
 ks59V7BJcELtCINCJ+HHPxgvtR/B7exVPoUbPUZ9BnAIHeb1sgsqqII+nE/X6IpklInV
 lIOcbFFktkxOTeRQ3edghRZ4JFfncMkMaX+RbD30H7V55aB0QubaWzLo35/kk0r6dWnI
 5P/w3qHsKWL11BDLF2AZiCzbehor4VqtUiSTD2EKksqG3QJJ1SY91sl7qwaLTbKiPxME
 OwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047529; x=1726652329;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kDHe8ouO2EXcMRsRO8c71drnoFPRne0LKyceW3T8IDs=;
 b=qTbVTRIOAiwWUIXqXtAMsCt2QQXRjwrgfFe5OHkkzeLvYfc+dH29c2PBSUtkLp81PS
 pWmSE91Gw7pMjhzn2yYIQl3Pw7DDSeKwXtSajNREiUR2TzUqxJ1NL156AAG84tv+uiWc
 AwVSiVeUaLkrJzDuGe7z8OY70kEAndwL8xhUeZ6+qSyBajc4t8T8XYBuG5YgMAS+pn/8
 cumDdgvaU+gRNUwDl6zsi86lH0vxMOoI4ub+r/sR/cXQRQ5Dz3VK3WFbHgBU6M0iEu9W
 NHbDgSWxF1BCFDkUMi34Co02OqcJL77XO9Xp1JQcu7zgEfmpDahiGgJmruosC4qYgyaN
 ATvA==
X-Gm-Message-State: AOJu0YzrCIVI+k4xwRJvN+fl62bOlNx4hEY4Y2M7xCOiiR4IMSbHpc8q
 9RxU7FjojJT17pa0R1kP29ZZPh0/oNEMpi39d3ZWRtqDZTK5XghY3pUBpg==
X-Google-Smtp-Source: AGHT+IG1G28hzignUMAnWtcoH+LbVHBk2HN3hN2vt9WxTg57tARbA5JuwUDvvay2gP9i6JfE7SbQlQ==
X-Received: by 2002:a05:651c:1505:b0:2f7:4c79:27fe with SMTP id
 38308e7fff4ca-2f75aa07bfamr117657821fa.30.1726047529226; 
 Wed, 11 Sep 2024 02:38:49 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f75c07c539sm14949891fa.88.2024.09.11.02.38.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:38:48 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 3/9] grub-shell: Update qemu name of the machine
Date: Wed, 11 Sep 2024 12:37:29 +0300
Message-Id: <20240911093735.1701-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093735.1701-1-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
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

LS0tCiB0ZXN0cy91dGlsL2dydWItc2hlbGwuaW4gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWIt
c2hlbGwuaW4gYi90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4KaW5kZXggZTc5Mjk2Y2NkLi44NGZi
NjY4MmYgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgorKysgYi90ZXN0cy91
dGlsL2dydWItc2hlbGwuaW4KQEAgLTE0NCw3ICsxNDQsNyBAQCBjYXNlICIke2dydWJfbW9kaW5m
b190YXJnZXRfY3B1fS0ke2dydWJfbW9kaW5mb19wbGF0Zm9ybX0iIGluCiAgICAgbWlwc2VsLWxv
b25nc29uKQogCWJvb3Q9bWlwc2VsX2Z1bG9uZzJlCiAJcWVtdT1xZW11LXN5c3RlbS1taXBzNjRl
bAotCXFlbXVvcHRzPSItTSBmdWxvbmcyZSAkcWVtdW9wdHMiCisJcWVtdW9wdHM9Ii1NIGZ1bG9v
bmcyZSAkcWVtdW9wdHMiCiAJY29uc29sZT0KIAl0cmltPTEKIAk7OwotLSAKMi4zOS4yCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
