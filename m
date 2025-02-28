Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 413EDC282C6
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 21:56:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to8Ko-00050Z-1f; Fri, 28 Feb 2025 16:55:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1to8Kg-0004r6-D9
 for grub-devel@gnu.org; Fri, 28 Feb 2025 16:55:47 -0500
Received: from mail-il1-x132.google.com ([2607:f8b0:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1to8KW-0004Qe-Fd
 for grub-devel@gnu.org; Fri, 28 Feb 2025 16:55:37 -0500
Received: by mail-il1-x132.google.com with SMTP id
 e9e14a558f8ab-3d2af701446so21365295ab.2
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 13:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740779734; x=1741384534; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=DP7taiOO8AThhjxh6LJEi8ceRiRnBa+FsacRGPzYC/c=;
 b=mLuCsEX7IKAr7dIOkCH8xabuCwPY3ghmWaqrqGrMNQ5+XY2Ld8fEeW6wbkXpeo5xPt
 DoyBMiXuRxCUjIs8BzGkBzsSdM9I24KekiWFuHcqROeb4CTMR/EVU5feNiMii1uBrS35
 Sxx7jgh2kuk089ZXU8T8MGb3ksFrlJlJiiXZQRH7QrJ1jgCRDmLLbfKCDKwC71++Bpaz
 HwyDI6ESm1LrA4opzVUWw4DAHTzmHmD1mXKw3FesfoqCCX24Zo8923B71m4tEzOCq169
 QZY2YWCdjDDYBguagNRAPZQ908JFE4P53/cDjed/cL1EAilDJ2TBpFIQEQ0S2yv4N4/2
 QgyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740779734; x=1741384534;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=DP7taiOO8AThhjxh6LJEi8ceRiRnBa+FsacRGPzYC/c=;
 b=Z9F5RbsxJFbYXTf/2qcIYlZ+xWVbtw2lDK03fNqUvNiAkwtKOK3jc64PaKFJBSTVTy
 CC9bFRcjGGcgaNRG1Wfe9nvM6vPzmR70/Uaa2mA3MOCOP6WLXXiNYz7+bVbvKlCoPbSa
 sYSJCNEk9CAKI5Ek9N1iFVpiJVbV3oCfEsJ4C98XVFn9DJE91fQmaCKHI7ogW/v5tI8d
 5YgD/2NCYj0/1xIJ/0EfbmkWdig0o4J1E86lvWIkaC5PO3o6KoJeji2NqdRHsF7mJKdC
 chSdugp12q3EbvrfrcKDWyLfLYgvlLooEhsMGs+w7zmrCOwk5fytNuLgGx/bPXma9sFQ
 +Uaw==
X-Gm-Message-State: AOJu0YwdkatdIw7j125bavLSMOpRAX7eRmDgu5ONyfi5yQYCRX3eqjrx
 iMi2hnOjEF3ONcrBQ7vNVvqDWJuNIeFkSAo5G6Kxnhsx1GZsOse06rZ6XvdZ
X-Gm-Gg: ASbGncsWhnoqgc54Xds+dEAeRdQAYuKUI/CMQNBB2Y4QDIYo9Q/eVChf421WMIageil
 iY5ukzyCFVnuD0sLz83aT+a+ItG3vK6KC/eI8MrPYFIbCkJhB18sD6HMxiLhHb66oITXGD6V442
 7vodlxewyP9y+1g6nI34o1kl5hJLXv0d+3zmD5EEWi5vJq/WGmw3+YPbfXGkQqu7WxQcNVTir+3
 ichWvyDSZ97D+z1R4bH372eTkY3NBzeqXZWyiCPfZkmkeBJetpSPJJF7daZgrKsKedjGo4XQiMd
 WGhsZrZeNkK8TuiUSMzNDb52wtJhGl7qlqu9oenKvDRdb35Iv+R+R9aelBW1a54mX6hzOe487N3
 qIo/fy4m1lRo5HHW4Npmu43BBFJEi6CzESkBpWC/SSUmT
X-Google-Smtp-Source: AGHT+IFB2UdtAV2j7fFlWCmKXptlgbU/Y55HzdxNi4EPOQM8A5c1VW0zZgC2s6aOVlLt7opXe+OUEg==
X-Received: by 2002:a05:6e02:12ea:b0:3d3:e191:71bd with SMTP id
 e9e14a558f8ab-3d3e6f51ebcmr62061175ab.16.1740779734447; 
 Fri, 28 Feb 2025 13:55:34 -0800 (PST)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4f061b280a6sm1120962173.0.2025.02.28.13.55.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Feb 2025 13:55:33 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/2] docs: Update Documentation for Lockdown Changes
Date: Fri, 28 Feb 2025 15:55:22 -0600
Message-Id: <20250228215524.45240-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::132;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x132.google.com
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

TWFrZSBzb21lIHVwZGF0ZXMgdG8gdGhlIEdSVUIgZG9jdW1lbnRhdGlvbiBhcm91bmQgd2hpY2gg
ZmlsZSBzeXN0ZW1zCmFyZSBhbGxvd2VkIC8gZGlzYWxsb3dlZCBpbiBsb2NrZG93biwgYXMgd2Vs
bCBhcyBhZGRpdGlvbmFsIENvbW1hbmRzCm5vdyBibG9ja2VkIGluIGxvY2tkb3duIG1vZGUuCgpB
bmRyZXcgSGFtaWx0b24gKDIpOgogIGRvY3M6IERvY3VtZW50IFJlc3RyaWN0ZWQgRmlsZXN5c3Rl
bXMgaW4gTG9ja2Rvd24KICBkb2NzOiBDYXB0dXJlIEFkZGl0aW9uYWwgQ29tbWFuZHMgUmVzdHJp
Y3RlZCBieSBMb2NrZG93bgoKIGRvY3MvZ3J1Yi50ZXhpIHwgOTggKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA5NiBpbnNl
cnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKLS0gCjIuMzkuNQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
