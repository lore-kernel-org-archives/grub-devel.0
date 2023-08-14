Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27315C001DB
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 06:21:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVQwY-000639-VW; Mon, 14 Aug 2023 02:20:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVQwX-000631-Qj
 for grub-devel@gnu.org; Mon, 14 Aug 2023 02:20:45 -0400
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVQwW-00073d-0F
 for grub-devel@gnu.org; Mon, 14 Aug 2023 02:20:45 -0400
Received: by mail-vk1-xa29.google.com with SMTP id
 71dfb90a1353d-48735dd1b98so1653826e0c.2
 for <grub-devel@gnu.org>; Sun, 13 Aug 2023 23:20:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1691994040;
 x=1692598840; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=0gJlu7VkBbi5kzPZH5gv8gk4wAKznNKGr3tAKnqD+AY=;
 b=CYyr353lp5XIy481jVZqA+0hckhwDOn3VDI/G8I3f2yQl4wuNf0MbDEUNZCN2xr9E8
 j64T1+8abolA1dhL/qt2Z+8c26OV+WNf0jEKqADSEgrTnlasmwvDDS+hBrRmCjdDMKyB
 tqmnwrDWsghpI/9ARJkrX65GmZJ+w/aQ1TVE47JxsTINthaLVJUmGT6ZPnOc4QoJIhGE
 RtxiwfGmuub+ySmRyO+5Nnjk3ss56UOmPcOpbRNHY7zh3aW+VozflySYdyEv/c1H2QU0
 o1hGJa4QwWQsCxJRyiOaFlwsVfif9kDQdE4PPJPgTfpTL8LXqldRJAKLfr5z5kfFBskN
 s6hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691994040; x=1692598840;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=0gJlu7VkBbi5kzPZH5gv8gk4wAKznNKGr3tAKnqD+AY=;
 b=WhFaNRVFj3SPk1Q7DNmFkkfHqQko5SR5yP/FADaT8w1+Q+HoBfklimm2mt6/FsuAlP
 qMrFhNpZzTg/AD2nOiAXHqgpT9NRpg/PFxuHc2khkpll5DpsH4RP2jJAnww0UDA9ECg7
 Sx2nUCODg5PPcN479MtYYW6cmSJFKbsW24TkcGpbbaWsJov7iktqUwuJnzqifxUG+4rm
 0f4U56Yh49i3GMGdbRi3+Y98ZpiVpEkNaiaX/LIxUvc6WMIL+XMXTp+JtJDGEiq36qHW
 wKuFwvWgzrUNOAEr2xdV1PjytKuiP8b2s/Q3nNWOuMPiEAh3J+DNEgVCFQZjWQM9XJ2a
 wu3g==
X-Gm-Message-State: AOJu0Yyi888CocuhMwFGTJhs+Z+pzda7d3hEEzjXamzUpUpSZLW6FkA+
 Y7adlR+t8M2hK4KsDucIKZgP+Q0j7f2cegjZpf4=
X-Google-Smtp-Source: AGHT+IGqq+iAN/cf+GZsU7RyZFZbgmGBjvnd7qR5U5L8ebGLF8Lzw8jclH3ESpMfCzbP2EFD+8B/kQ==
X-Received: by 2002:a1f:c4c7:0:b0:486:6cd7:95f2 with SMTP id
 u190-20020a1fc4c7000000b004866cd795f2mr10370178vkf.8.1691994039195; 
 Sun, 13 Aug 2023 23:20:39 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 u20-20020ab05554000000b00786fd01f05bsm1428797uaa.24.2023.08.13.23.20.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Aug 2023 23:20:38 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] commands/ls: Print ???????????? if unable to get file size
Date: Mon, 14 Aug 2023 01:20:29 -0500
Message-Id: <20230814062029.1859249-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a29;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa29.google.com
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

SW4gbG9uZyBsaXN0IG1vZGUsIGlmIHRoZSBmaWxlIGNhbiBub3QgYmUgb3BlbmVkLCB0aGUgZmls
ZSBpcyBub3QgcHJpbnRlZC4KSW5zdGVhZCwgcHJpbnQgdGhlIGZpbGUgYnV0IHByaW50IHRoZSBz
aXplIGFzID8/Pz8/Pz8/Pz8/Py4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZl
bG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgfCAy
MCArKysrKysrKysrLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyks
IDEwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9scy5jIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKaW5kZXggYzc0NmVhZTBjN2U3Li42YTFjN2Y1ZDM2MjYg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9scy5jCisrKyBiL2dydWItY29yZS9jb21t
YW5kcy9scy5jCkBAIC0xMzEsMjAgKzEzMSwyMCBAQCBwcmludF9maWxlc19sb25nIChjb25zdCBj
aGFyICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogCSBz
aG91bGQgYmUgcmVwb3J0ZWQgYXMgZGlyZWN0b3JpZXMuICAqLwogICAgICAgZmlsZSA9IGdydWJf
ZmlsZV9vcGVuIChwYXRobmFtZSwgR1JVQl9GSUxFX1RZUEVfR0VUX1NJWkUKIAkJCSAgICAgfCBH
UlVCX0ZJTEVfVFlQRV9OT19ERUNPTVBSRVNTKTsKLSAgICAgIGlmICghIGZpbGUpCisgICAgICBp
ZiAoZmlsZSkKIAl7Ci0JICBncnViX2Vycm5vID0gMDsKLQkgIGdydWJfZnJlZSAocGF0aG5hbWUp
OwotCSAgcmV0dXJuIDA7CisJICBpZiAoISBjdHgtPmh1bWFuKQorCSAgICBncnViX3ByaW50ZiAo
IiUtMTJsbHUiLCAodW5zaWduZWQgbG9uZyBsb25nKSBmaWxlLT5zaXplKTsKKwkgIGVsc2UKKwkg
ICAgZ3J1Yl9wcmludGYgKCIlLTEycyIsIGdydWJfZ2V0X2h1bWFuX3NpemUgKGZpbGUtPnNpemUs
CisJCQkJCQkgICBHUlVCX0hVTUFOX1NJWkVfU0hPUlQpKTsKKwkgIGdydWJfZmlsZV9jbG9zZSAo
ZmlsZSk7CiAJfQotCi0gICAgICBpZiAoISBjdHgtPmh1bWFuKQotCWdydWJfcHJpbnRmICgiJS0x
MmxsdSIsICh1bnNpZ25lZCBsb25nIGxvbmcpIGZpbGUtPnNpemUpOwogICAgICAgZWxzZQotCWdy
dWJfcHJpbnRmICgiJS0xMnMiLCBncnViX2dldF9odW1hbl9zaXplIChmaWxlLT5zaXplLAotCQkJ
CQkJICAgR1JVQl9IVU1BTl9TSVpFX1NIT1JUKSk7Ci0gICAgICBncnViX2ZpbGVfY2xvc2UgKGZp
bGUpOworCWdydWJfeHB1dHMgKCI/Pz8/Pz8/Pz8/Pz8iKTsKKwogICAgICAgZ3J1Yl9mcmVlIChw
YXRobmFtZSk7CisgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKICAgICB9CiAgIGVs
c2UKICAgICBncnViX3ByaW50ZiAoIiUtMTJzIiwgXygiRElSIikpOwotLSAKMi4zNC4xCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
