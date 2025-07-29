Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2F9BC83F26
	for <grub-devel@archiver.kernel.org>; Tue, 29 Jul 2025 13:59:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ugkrT-000575-QC; Tue, 29 Jul 2025 09:59:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gregg.drwho8@gmail.com>)
 id 1ugkr6-0004kM-Aq
 for grub-devel@gnu.org; Tue, 29 Jul 2025 09:59:12 -0400
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gregg.drwho8@gmail.com>)
 id 1ugkr1-0007vU-78
 for grub-devel@gnu.org; Tue, 29 Jul 2025 09:58:57 -0400
Received: by mail-qt1-x830.google.com with SMTP id
 d75a77b69052e-4a9bff7fc6dso10339361cf.1
 for <grub-devel@gnu.org>; Tue, 29 Jul 2025 06:58:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1753797522; x=1754402322; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=icAnS/GHS1klOtLMXjDxsd4dEPTElTGJpSpS+R77KWI=;
 b=blytQQNWtR9vrUL3DtxZqb4E4NRTQRSUwQnIbe0aAB9L6oU+9DgI5Ai2hIlqfZkpgS
 yv4nJbvk2EZppWm0ur3gwg8D9rZhRWS94/LeNiaFMVH2My3NkzVy0OA2dTqalKctRb1w
 eR3PZQNt6IhlXToB/5cIsNEZ4Fm5DfB0WYFnRvZFpGiON5x+yDnj6oYirbYqJUObsORM
 bnXKdkS7b6NzQ8d7hU6GAVloSEcJWTdu8cLwCSgFNosd6nHqTohmGM76+8ei0ye/YSYM
 o5ymnfYFFKD6noKa+J7IupixG9R7yiShnYade8oy7QqpHg8i8eN9U6avry1v5Nu9Ie1J
 Z88g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753797522; x=1754402322;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=icAnS/GHS1klOtLMXjDxsd4dEPTElTGJpSpS+R77KWI=;
 b=GZWf/aDjW9oIoL141ra+ZTtjGs/+TG4C/tMlQtFlD0r7BicJ+bWRTu1/xgEfkc0gdK
 hHj18Qs5s5gHt8jmBIvaieIJGuYVX6cWa/eRFkzrs+pxU3CRRKjWgWIjI4kq2hHw2SQQ
 L4SHHuFSluwb9rO8n570Mj8naAj+Apg6S61ArOa7YJdcq57rxKaI8PhYkarGvigPV8kf
 3mouRSzp8fNuxX0eSHVmiMmZ9VFOT7rBVb8jpZ+3zGaK1eFMy9dsZK01HCwthO9ixIBC
 RxFnfAnEkJ/dibobK/FUYsW/veQ80yUkhU8+w5DreCqHLRvqhMxkxBwoWtv+owv4Deol
 pbUg==
X-Gm-Message-State: AOJu0Yyi/xcuCrHwfwUQPhis8b1KCIwJNK+JZ8zn2/quGkKmU5lq/54s
 Z0tWa1l7RHt98z9qfs1fE4nbP+8GyU74DoIpO2mHKHUxmxvUQ0slzJmLXc0B8L0Ry07Py1U33jE
 wydZ/e+YxKFfEZgm/62QH9pdW/kPbAwE8Jmji
X-Gm-Gg: ASbGncsTqlTurHRFdDPNUeytYPuuuSc3yBzjPwUfq7H0wTo5GdqmDdLghOOMCULRqsR
 rpPKtz/gio9TidA2UKG7u9yAxkNPZkp/Y/mKL1x/pr6DoYW9OkaB3fcrwwQghd0rhUrV5yCY1N5
 c2VGP2q2McCyzrjP6Cqy34+w9c+Hfskyn9q1U+ixagou45i04ZucKnB9pV3SOoEs4tLF86ektkm
 88rqBowQ2Az1JZcBzcAU9bC1HgkkVSDEtkjQ+RT
X-Google-Smtp-Source: AGHT+IHL7AFC97zO83zCQZxTURkvcGFkuDSdpV835jJP7qMHoWI/wldDX9Y0dboX1Yotd6aK9Q+/cs/fcUFPqvF9iSE=
X-Received: by 2002:ac8:7e8c:0:b0:4ab:6dec:62ef with SMTP id
 d75a77b69052e-4aecc828398mr55383051cf.11.1753797521773; Tue, 29 Jul 2025
 06:58:41 -0700 (PDT)
MIME-Version: 1.0
From: Gregg Levine <gregg.drwho8@gmail.com>
Date: Tue, 29 Jul 2025 09:58:03 -0400
X-Gm-Features: Ac12FXxX_FLZ4ebKGVd2n-68Vvq8iuIn6VX6RcCuxs3npoh4HqN5SlrUlm1InpA
Message-ID: <CAC5iaNGaqCnRbmjNCr7nefWm6BGQCHmZwu-ngZHs_tz0Bti5eg@mail.gmail.com>
Subject: Test message
To: The development of GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=gregg.drwho8@gmail.com; helo=mail-qt1-x830.google.com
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

VGVzdGluZyBvbmx5Ck9uZSBvZiBteSBhZGRyZXNzZXMgaXNuJ3QgZ2V0dGluZyBtdWNoIG1haWwg
ZnJvbSB0aGlzIGxpc3QuIFBsZWFzZSBpZ25vcmUhCi0tLS0tCkdyZWdnIEMgTGV2aW5lIGdyZWdn
LmRyd2hvOEBnbWFpbC5jb20KIlRoaXMgc2lnbmF0dXJlIHdhcyBzdGlsbCBmaWdodGluZyB0aGUg
dGltZXdhcnMsIFRpbWUgYW5kIGFnYWluLiIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
