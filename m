Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 393AFCD4F48
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 03:11:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJNkH-0006M1-BF; Wed, 12 Nov 2025 22:11:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNk7-00062N-6h
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:27 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNk5-0003LB-EN
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:26 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-afcb7ae6ed0so46047666b.3
 for <grub-devel@gnu.org>; Wed, 12 Nov 2025 19:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763003483;
 x=1763608283; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=VvzI8kIM/PDCJsNy0FloshgOQoCYoSGyrwg2/Ju8eEo=;
 b=tO5BNfjAFa9PCJRrr+xnFr2SskVLILQajDOZDls4sZK6KAkt0DOoti/gGQ0O9pbPW/
 mSuKsmhhbItYr0JOIVFtE6SDPBnfbS6b05xJzEgfy/iSHlZ9awVOWhvPHCOiKEYHQ47o
 rQoFHutr5UyDKtkDexOCWT8BrF9zEeqj16GjraIlzkitcHBr/fxpeYVUHKk7dWSicsjz
 ZzR3YCNMErD2rSRj4CNG8liVSZrDVXCALvKNuLgZq2MNkDZo5QRjZzYMmo5PkD9l2tID
 rnVHGhbasohNTXJJTJV9ET5Av+yOJ2gXoofkVlrB9tms3JSdSeyhSDE/owsxZsu/iLHo
 PHcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763003483; x=1763608283;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=VvzI8kIM/PDCJsNy0FloshgOQoCYoSGyrwg2/Ju8eEo=;
 b=gsjgVVShqx7Gvygye5hHvO7dPBseKP5Jdjjuxw9Sz9HKxqf86WmCaf5I+kt9wGAhWt
 eeY0mxMjpRrnmSerkJw3blxVwll+cXeXqPDEmr3ZkCj7vmW3vRZhLFiQy0sVusL5O6g9
 c3ptB+m3bTzvYhNb/oqhryoK368G/ugFKh9bDPvx+ahB9tA5/ffOw7UGkwA4hhRqT5ig
 1frvoXIyopt7Df5nyE7CIMVWy23mDifHdCcX5kaX5AI9Ou3i3M2YRQxhOcTrvkUw5GNN
 lr+/FekwQ2tQXUFhBz6DahMQO6sXQty5ByV3a/PF26qoSZAZCiCw8lMDEGmDkqwNsKPS
 o7Rw==
X-Gm-Message-State: AOJu0YwYvYAIuVssRsTyPw1XFp4KJ75e5MLoc+15b6lmckG4pyMSxBMm
 A0jZT7hBSmOuAkZ5c5sz4XE6IByF8pSioedX5o2V/QlBCrHCzvIe5h/x7TqqEO1Wx7zdmrx4DsV
 rvjU=
X-Gm-Gg: ASbGnctzSXrmep9A69vd/le6kFVb48DZqIEtUkPVFIcMSq2hTQo/olGCJrRj9fpzc/o
 9ggLEM0TCDCmziT9QQYasaFpK6PZGy4pRJ2Cu0F+1UCZxwtbppllKMvE2gL7KjUuPtQzQGhWEYU
 eVa7jWzjd6SZWH9syc4G4SEi8n05LEJEGiqLC5JtG6X6Xheqdl4M9vIkGhQcNOQ/dw0+OmveLIl
 hs0oRw5G2f6ukCsVDbQHFqvDZCemZDHesXRGaHizdvMftDEE+b6M7klVmJqViBBDkVjZzcpbIER
 A0im3HUc3YHsNTGz+zjTdhedMNnO0969YXGeDbX4iMpKWnbDLtL2nYGKrQN74VQoHuL0DIaezA0
 bATLt3oQCYdxAnLww+rRu+oc2P62i2HXXhayHl/p4ZGOOQv2JU7BzICyecWe/NcceHez2ageEA5
 6QLXQqBQ7PmqTjiK3VGqCrIWnhnwkLjN77pTQ=
X-Google-Smtp-Source: AGHT+IF4KZ9C3cF0lRcVN+zEFZDFMI+DTn80qpdsaJlXCJUMoASML5XLZZGkQ0r6CAL5pJbY7F7v7g==
X-Received: by 2002:a17:907:968e:b0:b70:4757:eb01 with SMTP id
 a640c23a62f3a-b7331b5fa35mr589035666b.32.1763003483488; 
 Wed, 12 Nov 2025 19:11:23 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fd80a11sm62644166b.39.2025.11.12.19.11.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Nov 2025 19:11:23 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 1/4] tests/erofs_test: Fix mkfs.erofs version test to not
 use process substitution bashism
Date: Wed, 12 Nov 2025 21:10:39 -0600
Message-Id: <1126cf87cc17326908e6432b6640af63bb60f32b.1763003164.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763003164.git.development@efficientek.com>
References: <cover.1763003164.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=development@efficientek.com; helo=mail-ej1-x631.google.com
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

VGhlIHNoZWxsIHVzZWQgdG8gcnVuIHRoZSB0ZXN0cyBpcyBnZW5lcmFsbHkgL2Jpbi9zaCwgd2hp
Y2ggZG9lcyBub3QKc3VwcG9ydCBwcm9jZXNzIHN1YnN0aXR1dGlvbi4KCkZpeGVzOiBiOTkwZGYw
YmVmOWUgKHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXI6IEZpeCBFUk9GUyBsYWJlbCB0ZXN0cyBp
biBncnViLWZzLXRlc3RlcikKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3Bt
ZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwg
NyArKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gYi90ZXN0cy91dGls
L2dydWItZnMtdGVzdGVyLmluCmluZGV4IDEyNmYxOWE3ZTg4Mi4uZjI5NDM2ZDkyN2RjIDEwMDY0
NAotLS0gYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1
Yi1mcy10ZXN0ZXIuaW4KQEAgLTU5NiwxMSArNTk2LDEyIEBAIGZvciBMT0dTRUNTSVpFIGluICQo
cmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgfCB4
Im1pbml4MyIgfCB4cmVpc2VyZnNfb2xkKQogCQkgICAgTk9GU0xBQkVMPXk7OwogCQl4ImVyb2Zz
XyIqKQotCQkgICAgTUtGU19FUk9GU19WRVJTSU9OPSQobWtmcy5lcm9mcyAtViAyPi9kZXYvbnVs
bCB8IHRyICcgJyAnXG4nIHwgZ3JlcCAnXlswLTldJykKKwkJICAgIE1LRlNfRVJPRlNfVkVSU0lP
Tj0kKG1rZnMuZXJvZnMgMj4vZGV2L251bGwgfCBoZWFkIC1uIDEgfCAocmVhZCBfIFY7IGVjaG8g
JFYpKQogCQkgICAgIyBjaGVjayBpZiB0aGUgdmVyc2lvbiBpcyBhdCBsZWFzdCAxLjYKLQkJICAg
IGlmIFsgJChzb3J0IC1WIDwoZWNobyAiJE1LRlNfRVJPRlNfVkVSU0lPTiIpIDwoZWNobyAiMS42
IikgfCBoZWFkIC1uIDEpICE9ICIxLjYiIF07IHRoZW4KKwkJICAgIGlmIFsgIiQoZWNobyAtZSAi
JHtNS0ZTX0VST0ZTX1ZFUlNJT059XG4xLjYiIHwgc29ydCAtViB8IGhlYWQgLW4gMSkiICE9ICIx
LjYiIF07IHRoZW4KIAkJCU5PRlNMQUJFTD15Ci0JCSAgICBmaQorCQkJdW5zZXQgRlNMQUJFTAor
CQkgICAgZmk7OwogCSAgICBlc2FjCiAKIAkgICAgUERJUkNPTVBOVU09MjEwCi0tIAoyLjM0LjEK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
