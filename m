Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 18C42CD37AA
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 18:00:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slXoJ-0007fh-Gb; Tue, 03 Sep 2024 13:59:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXoB-0007eV-H5
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:15 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXoA-00086L-3H
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:15 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2f4f2868783so58384401fa.2
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 10:59:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725386352; x=1725991152; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IO0krjyxEIo2/HCMx+sU3HLXrhRdkp6eBI1XvNPZDCA=;
 b=km9Y669C4S+oQwmoENL7sTuym8je2D9oRJ3tL3rJK1EUErZBXlRoSgGySli5TXbgef
 KmgNJzqpx2DrTiwRHJcKLL1sLjx7CPtoeicOO3+NIsB685P9dlHf+LBbCSn9zDEhETYD
 odVNjkvvmG2/Xee26S3mzQ2ffqIdH1EHQn/Us5ioQdJiuVXTIQSHz2d8zlUH0eO9TQ9c
 iq10NnNFNWFBTo2AlXPpI//8M/VFUimCrnHozcyfl4HowmeRUfEYqfxl56PRnUJxKH0U
 7JzygvpLyeHabU9julTuANL5QlfjwZ0oLoqUn7XY22fhFgOFpZiZXLvWCxOwjedD5res
 6FiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725386352; x=1725991152;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IO0krjyxEIo2/HCMx+sU3HLXrhRdkp6eBI1XvNPZDCA=;
 b=cu/+gSLNDOBWCq9SEqVDdDPurVqnEVFk/ts30ugmwXepU/vvbZhpUQAAwJ6jEGvxbp
 BxKt+E9Majx2BADkYuySISimTsKWtBOAd8g6IWS2i8+f9LFiIgxj85kxXZZRxJuo1Rv0
 YhzJQ/bF/YKks18oSTbQPj+JVTIlPWMVrGdKy1sd4G0qLvIoKGjBrVLDQ00nfJI4S1XP
 5Dg1fpxNlU2OOiiMyo7B51U91hR15tOx2UOzJVlsrbIJm20EbEBk+bB/e75MXU/qgb9E
 IhkZE5Xw4M4P75/eeAQhJgwWNzG6H+mynTFJu1finRIBvreZohr3xBl2IJFMI7BDs3tu
 y62g==
X-Gm-Message-State: AOJu0YyXODJ5/oNjfCLWytS7i4VVAYYK9Ls0/WJnVmnVMEVXKWUMOUcU
 lzD2JBZf8A+yDMBbhhiDxWbeu2MJ1NOLR0Dr9iuEJr7n0tS66cnjuNNomNF60jI=
X-Google-Smtp-Source: AGHT+IEbU2FZG/yWGAN+lN88Pgyty0oo78GaI66UOxhIh26X1kvXWt7DKXKp0Kh/myk9LeXh+r8JNg==
X-Received: by 2002:a05:651c:1548:b0:2f3:f193:d2d0 with SMTP id
 38308e7fff4ca-2f61e0a5a5cmr96620901fa.33.1725386351531; 
 Tue, 03 Sep 2024 10:59:11 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f615171bbcsm23172711fa.93.2024.09.03.10.59.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 10:59:10 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 6/7] offsets: Set mod_align to 4 on mips
Date: Tue,  3 Sep 2024 20:58:51 +0300
Message-Id: <20240903175852.27019-6-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240903175852.27019-1-phcoder@gmail.com>
References: <20240903175852.27019-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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

TW9kdWxlIHN0cnVjdHVyZSBoYXMgbmF0dXJhbCBhbGlnbm1lbnQgb2YgNC4gUmVzcGVjdCBpdCBl
eHBsaWNpdGx5CnJhdGhlciB0aGFuIHJlbHlpbmcgb24gdGhlIGZhY3QgdGhhdCBfZW5kIGlzIHVz
dWFsbHkgYWxpZ25lZAoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2Rl
ckBnbWFpbC5jb20+Ci0tLQogaW5jbHVkZS9ncnViL29mZnNldHMuaCB8IDYgKysrLS0tCiAxIGZp
bGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9vZmZzZXRzLmggYi9pbmNsdWRlL2dydWIvb2Zmc2V0cy5oCmluZGV4IDg3
MWUxY2Q0Yy4uNDQyZGMzMWRlIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvb2Zmc2V0cy5oCisr
KyBiL2luY2x1ZGUvZ3J1Yi9vZmZzZXRzLmgKQEAgLTExOCw5ICsxMTgsOSBAQAogI2RlZmluZSBH
UlVCX0tFUk5FTF9TUEFSQzY0X0lFRUUxMjc1X0xPR19NT0RfQUxJR04gMwogI2RlZmluZSBHUlVC
X0tFUk5FTF9TUEFSQzY0X0lFRUUxMjc1X01PRF9BTElHTiAoMSA8PCBHUlVCX0tFUk5FTF9TUEFS
QzY0X0lFRUUxMjc1X0xPR19NT0RfQUxJR04pCiAKLSNkZWZpbmUgR1JVQl9LRVJORUxfTUlQU19M
T09OR1NPTl9NT0RfQUxJR04gMHgxCi0jZGVmaW5lIEdSVUJfS0VSTkVMX01JUFNfQVJDX01PRF9B
TElHTiAweDEKLSNkZWZpbmUgR1JVQl9LRVJORUxfTUlQU19RRU1VX01JUFNfTU9EX0FMSUdOIDB4
MQorI2RlZmluZSBHUlVCX0tFUk5FTF9NSVBTX0xPT05HU09OX01PRF9BTElHTiAweDQKKyNkZWZp
bmUgR1JVQl9LRVJORUxfTUlQU19BUkNfTU9EX0FMSUdOIDB4NAorI2RlZmluZSBHUlVCX0tFUk5F
TF9NSVBTX1FFTVVfTUlQU19NT0RfQUxJR04gMHg0CiAKICNkZWZpbmUgR1JVQl9LRVJORUxfQVJN
X1VCT09UX01PRF9BTElHTiAJMHg4CiAjZGVmaW5lIEdSVUJfS0VSTkVMX0FSTV9VQk9PVF9UT1RB
TF9NT0RVTEVfU0laRQkweDQKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
