Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC856EE4982
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:39:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJoU-0005cO-N6; Wed, 11 Sep 2024 05:39:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoS-0005Uc-Uj
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:39:00 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJoR-000630-BN
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:39:00 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5365aa568ceso6582816e87.0
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:38:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047537; x=1726652337; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rKWOI2BaP4waQMyH1spZktJXZCl0ZeTiGGEYb5LluKQ=;
 b=BexI2YurK+LlyojpSFm29wXE6tpvfPhSqvYMTFNb//xMmKQgFktCZpMxbndRprH7al
 ezFMNOuo6PJX4eycuU5vf1qmsIu9tLfKXWbrvYTPtu1qEZAX7YtCACBfrxVdggv+gV+p
 bIlUVTyGTAv8mdQmqTMMJvkyibOR2iufGoueWeeTenvahPwQW5dDP1f61Zv54U7PBMf2
 VqHsAX82IG1Rk3/ZZjOZ+CFwNMlJJCciPLtowRwUXEmmDlGhiXTGsBea5JCKP4URDhgn
 P+reDANxCFP4Dv7Djsd4aGmz4OkMs5dy4skb0rJaS5qxsUVaLlvZg/v1jNhdIC05pMuK
 Ybxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047537; x=1726652337;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rKWOI2BaP4waQMyH1spZktJXZCl0ZeTiGGEYb5LluKQ=;
 b=VXuYxJYtOqBoyEutlI3Pcy410JQCPK1T7l1phkPodhlleEE+mHkl1P/b8xxUAT/Fxz
 JMIKzD29YRpsNV+VhippJS1Na/gEt5kieYhSCib4vqUpZObliYfXOIKnnS6iRz9ui3/G
 Z80KzbMSb8uHUTF0s/U456iIa1APGJi0H1H8M26aNprYzlyloFwk9Pm8Pq5SThrQrBvs
 R52UdkbRbfigAdFoZ4/QqGrbo24ZEK86nPXbGDUldR8xO2fcDFAatktrJsO2q/YYKVny
 sS7do0XHjJJyFGaABEucpgMeybyj7RW2AMk5jR5Xi4nUf81CdeXs2GhZ6W30cx6iUKo5
 vzlg==
X-Gm-Message-State: AOJu0YxoOt5ShZ/t4zBNneF7pjvuFm0qqDdt8Ah/loMXNV2zouieN0IW
 BGv+3jbe+XECligtxrGnswXguJR8Ooyk4yn6RO0zpocbTRrHSoYQtYBbqA==
X-Google-Smtp-Source: AGHT+IFdIQw4GjyZ0oG9DBKatpUB3rWXKppYzBX+qNHVOTO6OiVfC2PqumhqlfgtkTk/8BHDZqRK1A==
X-Received: by 2002:a05:6512:3352:b0:536:73ce:99bf with SMTP id
 2adb3069b0e04-53673ce9ba1mr1482368e87.46.1726047536836; 
 Wed, 11 Sep 2024 02:38:56 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f870b71sm1504241e87.95.2024.09.11.02.38.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:38:56 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 8/9] grub-shell: Ignore trailing garbage on loongarch64-efi
Date: Wed, 11 Sep 2024 12:37:34 +0300
Message-Id: <20240911093735.1701-8-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911093735.1701-1-phcoder@gmail.com>
References: <20240911093735.1701-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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
c2hlbGwuaW4gYi90ZXN0cy91dGlsL2dydWItc2hlbGwuaW4KaW5kZXggYjdhN2RmZjAxLi40YjA5
MDBhMzIgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgorKysgYi90ZXN0cy91
dGlsL2dydWItc2hlbGwuaW4KQEAgLTU0NCw3ICs1NDQsNyBAQCBzb3VyY2UgIlwkcHJlZml4L3Rl
c3RjYXNlLmNmZyIKICMgU3RvcCBzZXJpYWwgb3V0cHV0IHRvIHN1cHByZXNzICJBQ1BJIHNodXRk
b3duIGZhaWxlZCIgZXJyb3IuCiBFT0YKICMgQXR0ZW1wdCB0byBzd2l0Y2ggdG8gY29uc29sZSBv
biBpMzg2LWllZWUxMjc1IGNhdXNlcyAic2NyZWVuIG5vdCBmb3VuZCIgbWVzc2FnZQotaWYgWyB4
IiR7Z3J1Yl9tb2RpbmZvX3RhcmdldF9jcHV9LSR7Z3J1Yl9tb2RpbmZvX3BsYXRmb3JtfSIgPSB4
cmlzY3Y2NC1lZmkgXSB8fCBbIHgiJHtncnViX21vZGluZm9fdGFyZ2V0X2NwdX0tJHtncnViX21v
ZGluZm9fcGxhdGZvcm19IiA9IHhhcm0tZWZpIF07IHRoZW4KK2lmIFsgeCIke2dydWJfbW9kaW5m
b190YXJnZXRfY3B1fS0ke2dydWJfbW9kaW5mb19wbGF0Zm9ybX0iID0geHJpc2N2NjQtZWZpIF0g
fHwgWyB4IiR7Z3J1Yl9tb2RpbmZvX3RhcmdldF9jcHV9LSR7Z3J1Yl9tb2RpbmZvX3BsYXRmb3Jt
fSIgPSB4YXJtLWVmaSBdIHx8IFsgeCIke2dydWJfbW9kaW5mb190YXJnZXRfY3B1fS0ke2dydWJf
bW9kaW5mb19wbGF0Zm9ybX0iID0geGxvb25nYXJjaDY0LWVmaSBdOyB0aGVuCiAgICAgZWNobyAi
ZWNobyAkdHJpbV90YWlsIiA+PiR7Y2ZnZmlsZX0KIGZpCiBpZiBbIHgkY29uc29sZSAhPSB4IF0g
JiYgWyB4IiR7Z3J1Yl9tb2RpbmZvX3RhcmdldF9jcHV9LSR7Z3J1Yl9tb2RpbmZvX3BsYXRmb3Jt
fSIgIT0geGkzODYtaWVlZTEyNzUgXTsgdGhlbgotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
