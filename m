Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F060C282C5
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 08:13:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0vf-0007JU-Ph; Mon, 03 Mar 2025 03:13:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0ug-0006ST-8d
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:34 -0500
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0ue-0006Pa-H9
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:33 -0500
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-7be8f28172dso287939285a.3
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 00:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740989551;
 x=1741594351; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rABJO0FUNJNMMR0tREymEcc4+zZsSer/BHqL6TDGaH4=;
 b=pU7BU1GzPwClkMNB1HaFTQ2E/zog6EG8yKH8NbvUnZzefRX5ZF5+Nf/sja9V5x/6wl
 dN40bixzZE/fyYN8DTcnnzOLiTZEmEREISwh0SzmSEx6LnEgWUz6Pwt/c/lUjHI+U+9d
 B9PP2QS7cDf902EG0NdZr0I2sSgwFQ510cuCsDoAwIOWRWtkEz/dLyXguUCxwv7Mb/aF
 EM0cctJ540xc7vxVbjkuZ7WIhXKkyW2dDAkUoBraObtBDduGrhZHLElyurzAguzPriEY
 1TK5O248rCi7Aq/k93dLfdzCwtbEJKi2F8w3yF7qBT3dLpRDxcH52g1psmNSRZ1GqDs7
 FPRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740989551; x=1741594351;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rABJO0FUNJNMMR0tREymEcc4+zZsSer/BHqL6TDGaH4=;
 b=CHJtsUxC1dWRcbAje/FHbMQohzD6QuDphO/tnGbOJIBiNwGfwE+66JT+uh6GVSM1zg
 fTdv2gjOoVAwqLsnFdmPTdTdamAX2KV9FaBTscM81aPU+mtmFcoJT52vfYsyqSj0nkcQ
 sWqCse/eGKkOMdioUTpYH+TEguxhqnHlLaVyQEHgRce+FtnXz5JwAgybDk1NKUvAaSc1
 gHrwbKReOgV+g/0gJ0b8DfHJZqM640ArhC4FgNoI80KYTMzk+BXRIrpy3UMDWwvJJvYD
 fLVLTawsZa/V9IdBMf7aNoJ8pfKyFSwTLJ2nxEVbyO640aljGdwbPoAJLmnwDlob0CpA
 Ii/w==
X-Gm-Message-State: AOJu0YzAXnZ/6bG3nIVd1Mk6bKv99AJa6KLoooYRBrhLb3w49C/BsOfs
 UfXpf1go1BTVIs0l+4so7ezpd0zD9uq7HKGYNt/TmcUaT5EUSPO6puc84sc9PaRxCMH30HfL5uI
 =
X-Gm-Gg: ASbGncvgFc1HwskPmm94LYTvFRpSB/WNLadsSzNOHOO2WoQt2WaNeyexsDwswzg/xRR
 0CLd7Bsb4iA/Bq3z29x+lKqd4gbfeEV2C5CO7lH2XOFrVQfIP+te29PKJQ5mwI1lBkiHOV1WB/G
 v/5DCBDtqjoy/kvdt2ApPo8N4+fQAVz7aP6pmF4TDb1XJMlxawxU+pp3elVM1v1eL8wutxt+rsM
 Z2r9OnR28BZjx2znh37L9ip9KMZCp51nkdtjUwO0lr5bOcBc3W4xnWAvbOSA4hXaCJ3rww2S9Vh
 fC0g2tPnSIwISClugRM3c81gZ5yG7cZqiXXjEQdoNk+z8SW6BmxjAaJVmznPYNjHbg==
X-Google-Smtp-Source: AGHT+IFdaeiQdc4wEnWdQXYJU2tpSnYk3f7aLrms9E3K6XgGH/ysv8mQLTLvsLAv5V2/0tQT0m4Tuw==
X-Received: by 2002:a05:620a:24cc:b0:7c0:8950:e3ed with SMTP id
 af79cd13be357-7c39c675873mr2070365085a.54.1740989550883; 
 Mon, 03 Mar 2025 00:12:30 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c3c1c5b10asm58798585a.100.2025.03.03.00.12.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 00:12:30 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 4/6] tests/grub_cmd_cryptomount: Default TMPDIR to /tmp
Date: Mon,  3 Mar 2025 02:12:04 -0600
Message-Id: <5f1b424919b2c2cf3874a09e98ccf99287781107.1740988397.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740988397.git.development@efficientek.com>
References: <cover.1740988397.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=development@efficientek.com; helo=mail-qk1-x733.google.com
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

VGhpcyBmaXhlcyBiZWhhdmlvciB3aGVyZSBncnViX2NtZF9jcnlwdG9tb3VudCB0ZW1wb3Jhcnkg
ZmlsZXMsIHdoaWNoIGFyZQpzb21lIHRpbWVzIG5vdCBjbGVhbmVkIHVwLCBhcmUgbGVmdCBpbiB0
aGUgLyBkaXJlY3RvcnkuIFNldCBUTVBESVIgaWYgeW91cgpzeXN0ZW0gZG9lcyBub3QgaGF2ZSAv
dG1wIG9yIGl0IGNhbiBub3QgYmUgdXNlZCBmb3Igc29tZSByZWFzb24uCgpSZXBvcnRlZC1ieTog
VGhvbWFzIFNjaG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBX
YXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL2dydWJfY21k
X2NyeXB0b21vdW50LmluIHwgNSArKystLQogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3Vu
dC5pbiBiL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCmluZGV4IDJmYmE4YThlMGUzYS4u
OGRjOTkxMjdkMzllIDEwMDY0NAotLS0gYS90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgor
KysgYi90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgpAQCAtNDcsOCArNDcsOSBAQCBfdGVz
dGNhc2UoKSB7CiAgICAgc2hpZnQgMgogCiAgICAgIyBDcmVhdGUgYSBzdWJkaXIgaW4gVE1QRElS
IGZvciBlYWNoIHRlc3RjYXNlCi0gICAgX1RNUERJUj0kVE1QRElSCi0gICAgVE1QRElSPSRUTVBE
SVIvYGVjaG8gLW4gIiQoZGF0ZSArJXMpLiRMT0dQUkVGSVgiIHwgc2VkIC1lICdzLFsgL10sXyxn
JyAtZSAncyw6JCwsZydgCisgICAgX1RNUERJUj0ke1RNUERJUjotL3RtcH0KKyAgICBUTVBESVI9
JHtfVE1QRElSfS9gZWNobyAtbiAiJChkYXRlICslcykuJHtMT0dQUkVGSVh9IiB8IHNlZCAtZSAn
cyxbIC9dLF8sZycgLWUgJ3MsOiQsLGcnYAorICAgIGV4cG9ydCBUTVBESVIKICAgICBta2RpciAt
cCAiJFRNUERJUiIKICAgICBzZXQgLS0gIiRAIiAkKFsgIiR7RVhQRUNURURSRVN9IiAtZXEgMSBd
ICYmIGVjaG8gIi0teGZhaWwiKQogCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
