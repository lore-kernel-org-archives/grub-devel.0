Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0136AC25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:28:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gll-000171-Qp; Thu, 16 May 2024 15:28:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7glj-00016k-SS
 for grub-devel@gnu.org; Thu, 16 May 2024 15:28:00 -0400
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7glX-0005hX-VR
 for grub-devel@gnu.org; Thu, 16 May 2024 15:27:59 -0400
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-51f12ccff5eso1524563e87.1
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:27:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715887666; x=1716492466; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=2dAv92v6bi5/11YMMnb5jorCGr2fvSBR99/AQPolh1U=;
 b=UkJ+/u3gs6Ola3mYnz05cqUkgTSFe0tWgRtNJksZbQJfj94GPR0aMvtxjGFgaLX1T1
 hhYx4gM+BdEOLkOtvG4bmfD0Al0cwiMlmgOEEIXfswa0vVg8kAVTRNnJOeH7qbNhekpU
 AfN+GB4BBtdc8oe3Ne67L1gj86TUQgkxg13ez/Ly1zm5eIZA6WA7QoCF1zA1RmEW1ULh
 GvZBlmQbRBA97MeoKHMubAGDfK4iJjSw6aDWzCNuZ/WriDpHd6XXc81+yMf2k9VnV3Td
 byYOZSajiPVQ4hANlPrIN1Dei2dyAAWoRuPWm2HPaIq7rqsz8kUtbxi2D7aaXO/xVfLX
 Sc1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715887666; x=1716492466;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=2dAv92v6bi5/11YMMnb5jorCGr2fvSBR99/AQPolh1U=;
 b=JFnfbR/gNKi0zy96vRmfAgkSFNFVgC22aka8BB8c9LJYHP57rCb3SQSyXRE5jxLqaJ
 xfa7BR1YfOIQDsGX8PaHKM2EPkTB9GRZ6W2zSw9XoMXFXIlRpgKidjLUtNnZWHqxWIfv
 aRf9Z4XLDyZxwxbgn679rnBwhqqRC3R6xofprpLzVmO4nzUTLMIkLMVrsCIbqp9fdpDa
 AWfrU+gRNPPVzOf8i+/06+OZ7oKfY2xIAstprg2Xngy1FCEzVXP6KH+6jcGG8d2fiOE3
 44+kG9rCvmKUHW0OomP3yVGC7C4hCEsVW9flniVZ+eh1AHfOmq0gKjP/rTuiqdjL/7/w
 Zngg==
X-Gm-Message-State: AOJu0YwgHSnw7IMdxsF6GkvQcUqbAXUFtR0mFwBJ47HuZ4dlND9YBcC/
 S4787LZVkyzfXem56trxlK4dNMC9kPhbK1QwcXJ0lWJg5pcY0/ZoGrrFHxmv
X-Google-Smtp-Source: AGHT+IHSu87v5ozKSj/WbwAvJJdx22apK34rZtzloxjGWm/50wYmlRY2HrD4vueKxlnIORzq4mSCmQ==
X-Received: by 2002:a05:6512:234a:b0:523:b261:3dde with SMTP id
 2adb3069b0e04-523b2613eb1mr2903149e87.41.1715887665475; 
 Thu, 16 May 2024 12:27:45 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a8bc917e2sm321630366b.155.2024.05.16.12.27.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 12:27:45 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] Mark vdev_zaps_v2 and head_errlog as supported
Date: Thu, 16 May 2024 22:27:41 +0300
Message-Id: <20240516192741.4414-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x132.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

V2UgZG9uJ3QgbmVlZCBhbnkgYWN0dWFsIGFkanVzdG1lbnRzIGFzIHdlIGRvbid0IHVzZSB0aGUg
YWZmZWN0ZWQKc3RydWN0dXJlcwoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8
cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYyB8IDIgKysKIDEg
ZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMv
emZzL3pmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwppbmRleCBiNTQ1M2UwMDYuLmRiZTRl
YTUwMyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYworKysgYi9ncnViLWNvcmUv
ZnMvemZzL3pmcy5jCkBAIC0yOTEsNiArMjkxLDggQEAgc3RhdGljIGNvbnN0IGNoYXIgKnNwYV9m
ZWF0dXJlX25hbWVzW10gPSB7CiAgICJjb20uZGVscGhpeDplbWJlZGRlZF9kYXRhIiwKICAgImNv
bS5kZWxwaGl4OmV4dGVuc2libGVfZGF0YXNldCIsCiAgICJvcmcub3Blbi16ZnM6bGFyZ2VfYmxv
Y2tzIiwKKyAgImNvbS5rbGFyYXN5c3RlbXM6dmRldl96YXBzX3YyIiwKKyAgImNvbS5kZWxwaGl4
OmhlYWRfZXJybG9nIiwKICAgTlVMTAogfTsKIAotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
