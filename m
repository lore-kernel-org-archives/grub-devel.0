Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A74B5C369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 10:38:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4dfS-0007xz-7v; Tue, 15 Apr 2025 06:37:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfM-0007vo-5c
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:20 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfJ-0002WB-QB
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:19 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-30db3f3c907so53825681fa.1
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 03:37:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744713433; x=1745318233; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=8Me92oOmfT0TnYfJN7Za5BuYnufHbevENab18Im5x3Q=;
 b=Uyq9Mzv2BVIkdiaSJwej36xm8bQWvgkjxCuhJ7kB/MS+810P0C9hIJlomjtpvtVQvN
 DNesLs9q5sdlqVywS81EkFkByZo/gGd9aqCAhuXIQlKATrllaEZnv9LDhDNy8d4fIMC5
 xT33JhwQ2MTfDdWWntpcQ0IJz0fAbI4vwF1gA6wzxpQ+yHWnM29Iy0BhXClpsGWbJi7m
 NyeqW7ys7HF8In8XYOpiEpDIKiGQTaACK6sEP7t/Vz41ZTixfCDeVeqNZhnWnhULH6cx
 C9PPTmkOXCkfUvM5x5tKRYN5p3bmWziJadKjUZwVsRLw2LTW+nPvY/VjzGGku7v1EUQ7
 kWBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744713433; x=1745318233;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=8Me92oOmfT0TnYfJN7Za5BuYnufHbevENab18Im5x3Q=;
 b=sMaNuevqfsKc386P+6vAelTtxzwOg8Msnu+2nmR0VIV0ewdW+sJkltUUS8gJIGuLaB
 /fQ78EtRWYcBQzuc42bo54eLksOFXU6dcQYnixmAxTW0Jodz5mv6mZoAxRtOUWFa0Fhm
 FgHOg/qabtpGZyppScQBo3GT7y3PjtZufADWWOL8Ku+dXYiMPs0k/MHmsrhy1lE4vt58
 Ryaur8/q1ITMXq0VRZ7mc2eY2VJNWePZb6ZfArghb/T5ggmTYcNwK+uFgESDPJFv/txN
 zeyxoicDxXQ3rsBQPvN+a5RjXBfbfBGHOhcCmQz1gIytspZxlC47g6/LaB0MERbqy4J3
 Y7lg==
X-Gm-Message-State: AOJu0YwvwXs6u45eIuCA5a7+5OaRg5V+DNKfWXzPUwVLLTV2dVaiq9Wx
 l6THtlUC+I9CZvipEbCvM0ay8sLl2UiAfXT3tJ028Q1iskp0X4LMBvYJTe6S
X-Gm-Gg: ASbGncvDhg6mvit7NjONeTLO6/gycOynp5uJ1GUd63fKdCZbEr92awh3ParCZrzLCrp
 N0YgIcp4D57P9y5tStCQSuY2peV4U9SHfqrk3KgggFiLYZBB/5SP9nYsOh35o7AsybqDcseQOnl
 9HAJZS/bEtnzrXB1wpIKQwQ41AG2FJb1uIP8CBbPTTYhkk0DR9vPl+YW+F0vExL7myMA7NdccmM
 mLYEH3PoQIsvOIy2JrSjLUchPRuA9q7r58m8nt9q/HW0Jai/1OOmESEC4gsFN7Drp68oO0QkKnr
 ckGsqdnhyMSfKUaX26k9rUzPmKlkYlLUWWxMJBsb/NoNtn1DE0urtPY=
X-Google-Smtp-Source: AGHT+IF0ColIlOESmfhJ/8CR5xn7s5MTOuCV7GlF6LqJGEtlhFPJ2zKAjBWd/BT3HMZJi2PeHxZf1Q==
X-Received: by 2002:a2e:a885:0:b0:30b:efa5:69a2 with SMTP id
 38308e7fff4ca-31049a1aec1mr54384011fa.19.1744713433436; 
 Tue, 15 Apr 2025 03:37:13 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-30f464ea5c6sm20229381fa.62.2025.04.15.03.37.12
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 03:37:12 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v11 00/14] Upgrade libgcrypt to 1.11
Date: Tue, 15 Apr 2025 10:35:34 +0000
Message-ID: <20250415103710.116109-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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

VXBncmFkZSBsaWJnY3J5cHQgdG8gMS4xMS4KCkNoYW5nZXMgZnJvbSBwcmV2aW91cyB2ZXJzaW9u
OgoqIEV4cG9ydCBzaWduZWQgaW4gYWRkaXRpb24gdG8gdW5zaWduZWQgZGl2aXNpb24gb24gbWlw
cwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
