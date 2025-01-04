Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 862C1E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 07:51:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTyvp-0000Xb-Pv; Sat, 04 Jan 2025 02:50:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTyvo-0000XI-1h
 for grub-devel@gnu.org; Sat, 04 Jan 2025 02:50:48 -0500
Received: from mail-io1-xd2d.google.com ([2607:f8b0:4864:20::d2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTyvm-0001fJ-2c
 for grub-devel@gnu.org; Sat, 04 Jan 2025 02:50:47 -0500
Received: by mail-io1-xd2d.google.com with SMTP id
 ca18e2360f4ac-844eac51429so1134625739f.2
 for <grub-devel@gnu.org>; Fri, 03 Jan 2025 23:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1735977043;
 x=1736581843; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=NXeVJKSL4YSak3JNQXCbphgZhGBhnTqjGlC4SCYIiUA=;
 b=mFt5LpOK61H8eC4jK/kdkp16zCh9caK4hKfIfClgS/dY44oIyXaSvCBcDqmAzzGHKY
 0L0GFdoAbnR0cgKGEACBXWildqUn4Iz6BN81TryH42JoVWKZ82g1hDo5uQ+mXbaHCYpl
 aAzhPUtrZQlmm70GynlX2o/InDioorVxiNxRShuy/eKvNV4vpo0lOERNkdNeeypxlnjW
 wPgDvwnJJoOFSKp5LNUxzuc97lZ7Akr/sx0zbVgYiYh1HhZirY+j3dl+q3Y/jsvIX5Aj
 eGke0ICLeYGS30j8LWf5/Ke9T5TMPLkiVtuiuJkRZZPN9OhOawd+yT9WLiZFBPHVSoqW
 o+ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1735977043; x=1736581843;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=NXeVJKSL4YSak3JNQXCbphgZhGBhnTqjGlC4SCYIiUA=;
 b=UEzSMqm1n/FyNwNqUiCYpnUtPAspM5W2jLBhxOCnEyIMl8LyXYa2Bh4SK9PD/xLh2A
 SESKfD5kYL5Xw4ThB4vkUzLfZ3qAjNcVNXfk4Z8RYhnbNdJb7GRiQLP/4w/K3OB2mkbJ
 byRcVFWfRM4VbxrLS9IzXmP/+56NeOjT1q5WgcwKt5tbfvFhpEqfm3hVJpcbZ7sEcYlR
 9eQX7c8A8HeHnPAb2oxV3FphTZXbeukTwFaORHlkMtDRiCUH8SfLz1i2rFsMo9m70Vmd
 +wAhtDWuBDmBYoeEHOqTxhZSMLXHRGWcdGtEeztJ0Gk6PqxW4BoCK3GQE/kDNkvEvUjP
 X22A==
X-Gm-Message-State: AOJu0Yzq6SIl1weJBFIhNnSqV1KdawPtHlAqRoMb0+BpjtZJVdVY1kEh
 CviFWZzufQzFo+/oV9EOR0Nom2pd8BIKZk9ZrWQanHD4fn0ohHk+d4fOjH34fsWXSzk4qOsS2Mc
 =
X-Gm-Gg: ASbGncsDnzRWBdVizoqQGTsdLCy8+itlQ+j5GkbCZD969HJWvWXl0Uo55n1n4smGOO5
 8quNhIJOyNE0imJjjY6/HLUZgR0D/pJJNZitPWNB36Js3eTnRgfVp5GVjW1zIv5CVoHhCLaQJRw
 N2mixiKitsHaEPCLRj7Bb+oQ4zd3Z72sWWuztaczA3JhOa92VoZLL3GAUpp8TE/8pyY/7bXU/FO
 4rnTFRmO8/SVShwXaz4ek8hHB8N4fpCJsE1coDdgHDgdnR2kgqNfg1OBPUgwOFGrrQmgv2L287Q
 dg==
X-Google-Smtp-Source: AGHT+IG1KRpeiqaqsgrWjT/DU95Y8klSQAdJxo0gff7Xxaxb0tUH0868grHRI2b0cWhfKuq8Qqye1g==
X-Received: by 2002:a92:cda6:0:b0:3a7:8720:9ea4 with SMTP id
 e9e14a558f8ab-3c2d1aa33f3mr434811895ab.5.1735977043696; 
 Fri, 03 Jan 2025 23:50:43 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3c0e4abff48sm83754105ab.80.2025.01.03.23.50.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 03 Jan 2025 23:50:42 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Jernej Jakob <jernej.jakob+savgnu@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] docs: Do not reference non-existent "--dumb" option
Date: Sat,  4 Jan 2025 01:50:32 -0600
Message-Id: <20250104075032.102539-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2d;
 envelope-from=development@efficientek.com; helo=mail-io1-xd2d.google.com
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

VGhpcyBhcHBlYXJzIHRvIGJlIGEgcmVsaWMgZnJvbSBHUlVCIGxlZ2FjeSB0aGF0IHVzZWQgYSAt
LWR1bWIgb3B0aW9uIGZvcgppdHMgdGVybWluYWwgY29tbWFuZC4gVGhlIHByb3BlciB3YXkgdG8g
ZG8gdGhpcyBpbiBHUlVCMiBpcyB0byBzZXQgdGhlCnRlbXJpbmFsIHRvICJkdW1iIiB2aWEgdGhl
IHRlcm1pbmZvIGNvbW1hbmQuCgpGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3Mv
PzY2MzAyClJlcG9ydGVkLWJ5OiBKZXJuZWogSmFrb2IgPGplcm5lai5qYWtvYitzYXZnbnVAZ21h
aWwuY29tPgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNp
ZW50ZWsuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMTAgKysrKystLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2Nz
L2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDg1MjU2N2EwMTU2YS4uNWRhMzgzNWZh
NDVmIDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAt
MjczMSwxMSArMjczMSwxMSBAQCBjb21tYW5kLgogCiBIb3dldmVyLCBub3RlIHRoYXQgR1JVQiBh
c3N1bWVzIHRoYXQgeW91ciB0ZXJtaW5hbCBlbXVsYXRvciBpcwogY29tcGF0aWJsZSB3aXRoIFZU
MTAwIGJ5IGRlZmF1bHQuIFRoaXMgaXMgdHJ1ZSBmb3IgbW9zdCB0ZXJtaW5hbAotZW11bGF0b3Jz
IG5vd2FkYXlzLCBidXQgeW91IHNob3VsZCBwYXNzIHRoZSBvcHRpb24gQG9wdGlvbnstLWR1bWJ9
IHRvCi10aGUgY29tbWFuZCBpZiB5b3VyIHRlcm1pbmFsIGVtdWxhdG9yIGlzIG5vdCBWVDEwMC1j
b21wYXRpYmxlIG9yCi1pbXBsZW1lbnRzIGZldyBWVDEwMCBlc2NhcGUgc2VxdWVuY2VzLiBJZiB5
b3Ugc3BlY2lmeSB0aGlzIG9wdGlvbiB0aGVuCi1HUlVCIHByb3ZpZGVzIHlvdSB3aXRoIGFuIGFs
dGVybmF0aXZlIG1lbnUgaW50ZXJmYWNlLCBiZWNhdXNlIHRoZSBub3JtYWwKLW1lbnUgcmVxdWly
ZXMgc2V2ZXJhbCBmYW5jeSBmZWF0dXJlcyBvZiB5b3VyIHRlcm1pbmFsLgorZW11bGF0b3JzIG5v
d2FkYXlzLiBIb3dldmVyIGlmIHlvdXIgdGVybWluYWwgZW11bGF0b3IgaXMgbm90IFZUMTAwLWNv
bXBhdGlibGUKK29yIGltcGxlbWVudHMgZmV3IFZUMTAwIGVzY2FwZSBzZXF1ZW5jZXMsIHlvdSBz
aG91ZCB0ZWxsIEdSVUIgdGhhdCB0aGUKK3Rlcm1pbmFsIGlzIGR1bWIgdXNpbmcgdGhlIEBjb21t
YW5ke3Rlcm1pbmZvfSAoQHB4cmVme3Rlcm1pbmZvfSkgY29tbWFuZC4KK1RoaXMgd2lsbCBoYXZl
IEdSVUIgcHJvdmlkZSB5b3Ugd2l0aCBhbiBhbHRlcm5hdGl2ZSBtZW51IGludGVyZmFjZSwgYmVj
YXVzZQordGhlIG5vcm1hbCBtZW51IHJlcXVpcmVzIHNldmVyYWwgZmFuY3kgZmVhdHVyZXMgb2Yg
eW91ciB0ZXJtaW5hbC4KIAogCiBAbm9kZSBWZW5kb3IgcG93ZXItb24ga2V5cwotLSAKMi4zNC4x
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
