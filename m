Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88700C5B552
	for <grub-devel@archiver.kernel.org>; Mon,  9 Jun 2025 07:47:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOXDu-0003FF-Of; Mon, 09 Jun 2025 03:47:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uOXDA-0003AC-0f
 for grub-devel@gnu.org; Mon, 09 Jun 2025 03:46:29 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uOXD8-0007Dq-1r
 for grub-devel@gnu.org; Mon, 09 Jun 2025 03:46:27 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-450ce671a08so25064125e9.3
 for <grub-devel@gnu.org>; Mon, 09 Jun 2025 00:46:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1749455183; x=1750059983; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=j7DtsTZynJn72jJgjT5+0dQP0Vur6q+f9Jwszpg4SFg=;
 b=P7QXORJfO7tP9JVmeoOQsWUlYdsJpno8GNGYJY/kUfEGji4oR9gQOtqz8vMwrFg8tt
 n+J1De7dkpUPcm/ykkR8niB+IdFMwr9Uci3G2ivN2SXCkKrACPPD0RoTVT3pPOk0N4mX
 QrImdEjJ0sC5fpTHNRzHLP7wBvlxpj/VRRuMQL+3AkZqDyRtpS3gmM0aZ7D9uO6IhsRh
 rrOxLcYNwhgLr73puyePcW0dInyDykPLm0iAc2QxOsgibiYxND5G3M0YfNJjzTfh4SD0
 NtDli20c3bxQm6hJOIQVrgk7a+DHm35o3ZxU+DODQryJLOi72V/5B1eewPZW9wLniRFw
 /WOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749455183; x=1750059983;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=j7DtsTZynJn72jJgjT5+0dQP0Vur6q+f9Jwszpg4SFg=;
 b=dw9kPNGQlKAVSI3GVJButVKl9Cw4kmZ2fDT48+BxeOcIrsTIf60n8R5R+lEwS0WmOO
 JUEPwn8tn/Egadznrross1+wSCV4mPIw491ObI8GLH1RYdn+oPnAHtCPAR5GZSV5Pm2h
 SzhsWXwUemkNTZXRTk/9fIW6XKhErUJV/xqM/ov5wQ8NR6cwbA/ei0ejrhn3iWfacz0u
 3OuP7ArlwfmqKMeC995/EEkbrxiVYIjOYKJK4ZHaqww6p86LuuPzL4/QAtPtVt9T0D0u
 ++m7VMlyfqa7FtrV7N4cT6oMP1GA6ayr+KRRR4mDpHvUi3NiSsMxicYfl1LqWYUnlrPd
 dWAw==
X-Gm-Message-State: AOJu0Yy3HJlocy103wPRt2A2yufPCXAKECCxZkjN30Q1J+Yn9EXOjtoS
 C/eRSCJ7xuVdZBXjhLFUzqMsIvgnaMqc86PeJ9jmIsk0tFc4XowbIm9/2uwMrmJhyITDdEEMjEo
 d2MJ9
X-Gm-Gg: ASbGncvQ8lhdeXmHmTVXUPJO0SALf5R4RGFgmkOoWNDJAa/joz3P/Uo7O5MFhqsEM75
 D2KVohYkfYCjAzTXurgNzy0txpuxgt5KSxI9ZdXhOuflOGCdm2oXxe6UoEavt5+3Do66UoDr8oY
 QB/G3Pu6DKRFQPSjJGrrIhaIgFAXYZj4DBvbhyrEE2GIzxV3GhoGT1xqwOZYV3gQw5/sHWKWMXo
 wiuZBbH9kPkAbYJkq4QNhiTHgWmmBR/SdhBQY+ciP2y8lkKSZ3AH4NuEGz36vJFrJHwAOaeBXbP
 h3RzFW/1Xi/T5nvmSkIykW/6tpS3TbaRBx88w0YeH/yZZlXh3Z/NYpulJayFPNvLXLe1qR5qZ56
 eZ49rtlIK6+xt1hOA
X-Google-Smtp-Source: AGHT+IEywCQSvQ2+MP868h+MQwS139fHNAlGhDfAfDx82EclaX9XmniJhZ1mQeSE95KFP+r8kbxfdA==
X-Received: by 2002:a5d:4acc:0:b0:3a5:3a3b:6a3a with SMTP id
 ffacd0b85a97d-3a53a3b6a81mr4500699f8f.54.1749455183441; 
 Mon, 09 Jun 2025 00:46:23 -0700 (PDT)
Received: from localhost (111-240-133-122.dynamic-ip.hinet.net.
 [111.240.133.122]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-236032fc789sm48877435ad.116.2025.06.09.00.46.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Jun 2025 00:46:22 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/3] Fixes for non-default TPM PCR banks
Date: Mon,  9 Jun 2025 15:46:17 +0800
Message-ID: <20250609074620.10129-1-glin@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=glin@suse.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlcmUgYXJlIHR3byBidWdzIHdoZW4gdXNpbmcgdGhlIFRQTSBQQ1IgYmFua3Mgb3RoZXIgdGhh
biB0aGUgZGVmYXVsdApTSEEyNTYgUENSIGJhbms6CgoxKSBLZXkgdW5zZWFsaW5nIGZhaWx1cmUK
MikgRHVtcGluZyB0aGUgd3JvbmcgUENSIGJhbmsKClRoaXMgcGF0Y2ggc2V0IGZpeGVzIHRoZSBh
Ym92ZSB0d28gYnVncyBhbmQgYWRkcyB0aGUgdGVzdHMgZm9yIFNIQTM4NApQQ1IgYmFuay4KCkdh
cnkgTGluICgzKToKICBncnViLXByb3RlY3Q6IEZpeCB0aGUgaGFzaCBhbGdvcml0aG0gb2YgUENS
IGRpZ2VzdAogIHRwbTJfa2V5X3Byb3RlY3RvcjogRHVtcCB0aGUgUENSIGJhbmsgZm9yIGtleSB1
bnNlYWxpbmcKICB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdDogQWRkIHRlc3RzIGZvciBT
SEEzODQgUENSIGJhbmsKCiAuLi4vY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5j
ICAgICAgfCAxMSArKysrLS0KIHRlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluICAgICAg
ICAgICAgICB8IDM0ICsrKysrKysrKysrKysrKysrLS0KIHV0aWwvZ3J1Yi1wcm90ZWN0LmMgICAg
ICAgICAgICAgICAgICAgICAgICAgICB8ICAyICstCiAzIGZpbGVzIGNoYW5nZWQsIDQxIGluc2Vy
dGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
