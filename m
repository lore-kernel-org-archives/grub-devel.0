Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3F85EB64DD
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 20:00:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVdjz-0008G9-Nu; Mon, 14 Aug 2023 16:00:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVdjl-0008Ep-Sc
 for grub-devel@gnu.org; Mon, 14 Aug 2023 16:00:26 -0400
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVdjh-0005sc-PC
 for grub-devel@gnu.org; Mon, 14 Aug 2023 16:00:23 -0400
Received: by mail-vk1-xa33.google.com with SMTP id
 71dfb90a1353d-487359fa94eso1270607e0c.1
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 13:00:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692043220;
 x=1692648020; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=MOIcqyoMFRpRIjx6b6NCl7k8O+KoJhS+iJxLP8MZNSs=;
 b=0Tqx5IGouIqB0DjuPmNzYqWIp6l43M8jpqhcXNkMumsAIMGAKDWNviEoQmaeVORArG
 yAd1ui39lBzCOu3qvpYyrRFIZuOXTerOYdtp3ATUdPnsHDpAeDZjLfnsKFl4JAIoDAlw
 Jvz3DTq4UYNF8LxlQ9Rz7WQGyfeIsRhTczPuy55QNUw2CJFpWMg+ClhRfY4uV6uutVs2
 JmRM+LNzuepsjs2p2oegDME8nDbu+gSg73Wt1L0Rs2xlCTt+IEr9bJmfsxOquxKp4vG9
 cSFlQeC/aUiXzOE6hX5pNWd7bL1ncemN7ntv+De90OVCFqBzvG95+5TuQC6MfSgGjXs4
 mdfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692043220; x=1692648020;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=MOIcqyoMFRpRIjx6b6NCl7k8O+KoJhS+iJxLP8MZNSs=;
 b=OVpNk0R+v2I4/6PMC7JSLb5yHhEs+q8JvN0rLjbPVUkNJ8qJ4e0jOp6jVPeSrsOyBO
 fQmk9CAj1mdPqhdk5rxa1VBArvGM8KPjUCvTR6hUpUmKD7QsdjB+061o4r1csjIwGrI0
 kE7B57KpQQblx2zo7vmpdUx2bQThqgjF07vWdA3upJoIOp5bEzFvXKekCTfkmc+6kjx0
 98bAnlx9orpfXD5tPfA7RaWrkCJXtPgfF6PKAhSNDtzSTHEhQPaxJRWXfE6IT18gcqKR
 mFC31t9XSJSlZ0NbMsHbH1dVpHCEXpTXqJNrZdu4dU2/FdJ0XwHUz9iKH/WKsaizGVqk
 bRlA==
X-Gm-Message-State: AOJu0Yxwal77thjFM4C1BslcOxyDpvmmyn60232iSDOj8atYAwG9QSJF
 ScCuJfQ8wCj4pCNl9YgnIp3CgnLiWqIdtn24gSg=
X-Google-Smtp-Source: AGHT+IFmBOBO06VbOg14s15sB4ou11JMnEAQJoC6QKaDJc7qFlqnfRa/TzoYnVENYs7ika3m/ARMug==
X-Received: by 2002:a1f:5c57:0:b0:486:d974:3b37 with SMTP id
 q84-20020a1f5c57000000b00486d9743b37mr8920707vkb.15.1692043220249; 
 Mon, 14 Aug 2023 13:00:20 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 h2-20020ac5cbc2000000b00487d911b602sm848015vkn.52.2023.08.14.13.00.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 13:00:19 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests/util/grub-shell-luks-tester: Do not remove generated
 files when test fails to allow debugging
Date: Mon, 14 Aug 2023 15:00:10 -0500
Message-Id: <20230814200010.1940804-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a33;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa33.google.com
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

U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiB0ZXN0cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIuaW4gfCA0ICsrKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQg
YS90ZXN0cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIuaW4gYi90ZXN0cy91dGlsL2dydWIt
c2hlbGwtbHVrcy10ZXN0ZXIuaW4KaW5kZXggODUwYTIwZDZhN2E4Li4zZjlkMWJlMTc2NDQgMTAw
NjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3Rlci5pbgorKysgYi90ZXN0
cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIuaW4KQEAgLTE0NSw3ICsxNDUsOSBAQCBjbGVh
bnVwKCkgewogICAgIGlmIFsgLWUgIiRsdWtzZGV2IiBdOyB0aGVuCiAgICAgICAgIGNyeXB0c2V0
dXAgY2xvc2UgIiRsdWtzZGV2IgogICAgIGZpCi0gICAgWyAteiAiJGRlYnVnIiBdICYmIHJtIC1y
ZiAiJGx1a3N0ZXN0ZGlyIiB8fCA6CisgICAgaWYgWyAteiAiJGRlYnVnIiBdICYmIFsgIiR7UkVU
Oi0xfSIgLWVxIDAgXTsgdGhlbgorICAgICAgICBybSAtcmYgIiRsdWtzdGVzdGRpciIgfHwgOgor
ICAgIGZpCiB9CiB0cmFwIGNsZWFudXAgRVhJVCBJTlQgVEVSTSBLSUxMIFFVSVQKIAotLSAKMi4z
NC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
