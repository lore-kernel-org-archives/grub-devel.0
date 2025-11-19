Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47FFACF2561
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 00:39:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLWDW-0006cl-1O; Tue, 18 Nov 2025 19:38:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vLWDU-0006cY-1o
 for grub-devel@gnu.org; Tue, 18 Nov 2025 19:38:36 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vLWDR-0001MZ-PN
 for grub-devel@gnu.org; Tue, 18 Nov 2025 19:38:34 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-63fca769163so5774021d50.2
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 16:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763512712; x=1764117512; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=jr4OwWx/bZ2O24O+fTemJ5pqsRcC1kN8U5+TelrqqwY=;
 b=DuIL2QtyjQAwKHfOck08LATdsn1S02gtMcF0VfIvWhDqakA1YsbTt5iYt7Rzx0kyyL
 kNP8MlMDT0is7HPe4mC05x1QwYk6cO+5Gox+Y7U+99ftmwWvKRFaoXUTVJJjwm3LNLwy
 P7WnXkmaePk/vPihXs0i+AbXVxXLwWORmIWroPitwQe0/NBqknuu48bIVPyrsLXoARZ2
 MrEbjftHm8XP6vzPFJzzahLXIbIuTaMohkoeNBC1eSBEHe+q46uiBrFkRrNmD323jL8c
 bOGhcuHMyP379aaSdSNqQkIJGUKe1p/hp+alsYv25IqY2cvhNei7unWWtuVdGoSxHhMn
 8P2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763512712; x=1764117512;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jr4OwWx/bZ2O24O+fTemJ5pqsRcC1kN8U5+TelrqqwY=;
 b=iTB/D4OTT24WeF+kjB7wbI8tLxNmYkLf+Ld4aBop3uN9xt0X79ZrwFi5Zj8ALpRDjp
 +Vm79sfqBq/S/BCsQnB6E58fypi6gH67L9azZ1Ip1fjSBZ6CVHqaLMn4TgeInN/5iAl9
 UxX16W0EPWLWVvjMzJWIcHDuvqj1y20vyIB8PKN73p9SLBqowV/nnxpcneJGFw7iwLPQ
 UiKd2bQGQXH2RyNSZ3NNxkYoSRHJItQLNBRs4bjrEbrcs5PwPvh7Tz7TowhbKrvYoiGv
 ma6DmiMNi8EoakTARwbLPC2gQz2GrXUWakBKelPUr9AGQGG6ulh04tlPhqDJR9/rC10u
 Oa/A==
X-Gm-Message-State: AOJu0YwsUHSxhCJZkk09WtLHCvnhk9F2sy3Mcz6nlO8/LO3czJaV4xtF
 fSV8Lu5F0bOBg5LAh1XwlLE6cMAzyYSpKrKIk8PvUQvIu3V+fUPRtY6QWyAYLQ==
X-Gm-Gg: ASbGncvjb1hTPNYwGXomz6nVL0HQqXtJzmxmt+vxxKDtswZtnWsU3gGGbEinbmlUCZd
 StvYpmqBFv3pt1InBwqXaPoxEUXrR34OWzHA+PSTnEDRCxh+BrYC0BX6fddukFwCqQK6GEMLsIY
 oT7O9TkZyVw5DvqYONZatX7odCOx4FlKwf2Ip8q8vDKdSW7y0iNUUn4kIsidtVuw3ILhQRgAMg0
 uFL0XOmEzKkt+b2qWS4wGOicE3aSBKbzyNsEpKX07ZJbb8UL+17k+PbF2Ia023FA9aG6sRRzBPs
 tZG2IWjQtX4GYJLJKsgwsBJr7LlfwSwr+PHTyg5PkYyNUxIrjGsiAmmvtrc/AS9wrGBY7YkCjos
 Q0b9xJtWMju0ptkUBEEQHkwV1tNWg9bZiNNCg6h/NVBhxv7NrehEy7vStMp/yWM6rlkd+8THhRx
 mSQBAjSyvqVbY2ypZHY78858hoY1m9q9Jt/g==
X-Google-Smtp-Source: AGHT+IHHyNb85N5zcmDyY8SMpODyBvM74gysSl3MXsLuCAFw1bCsOpEDaimcAdlbtFRJRbcFq4HfSg==
X-Received: by 2002:a05:690e:240c:b0:63f:ba88:e8f9 with SMTP id
 956f58d0204a3-641e75e62f4mr11089450d50.41.1763512711751; 
 Tue, 18 Nov 2025 16:38:31 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 00721157ae682-7882214c4d3sm58029627b3.44.2025.11.18.16.38.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Nov 2025 16:38:31 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v2 0/1] Check linter for --image-base support
Date: Tue, 18 Nov 2025 19:38:06 -0500
Message-ID: <cover.1763512485.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.51.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=nvinson234@gmail.com; helo=mail-yx1-xb12f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

Q2hhbmdlcyBmcm9tIHYxOgogICAgLSBBZGRzIEFDX0xBTkdfU09VUkNFIG1hY3JvIGNhbGwgdG8g
QVhfQ0hFQ0tfTElOS19GTEFHIGNoZWNrCgpOaWNob2xhcyBWaW5zb24gKDEpOgogIENoZWNrIGxp
bmtlciBmb3IgLS1pbWFnZS1iYXNlIHN1cHBvcnQKCiBhY2luY2x1ZGUubTQgfCAgNSArKysrKwog
Y29uZmlndXJlLmFjIHwgMTQgKysrKysrKysrKysrLS0KIDIgZmlsZXMgY2hhbmdlZCwgMTcgaW5z
ZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCi0tIAoyLjUxLjIKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
