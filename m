Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D052CA0EE0
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 01:38:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umMuE-00055V-De; Wed, 13 Aug 2025 21:37:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1umMu9-00050h-8X
 for grub-devel@gnu.org; Wed, 13 Aug 2025 21:37:22 -0400
Received: from mail-il1-x131.google.com ([2607:f8b0:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1umMtz-0007Bg-Dj
 for grub-devel@gnu.org; Wed, 13 Aug 2025 21:37:20 -0400
Received: by mail-il1-x131.google.com with SMTP id
 e9e14a558f8ab-3e5700188c5so163965ab.2
 for <grub-devel@gnu.org>; Wed, 13 Aug 2025 18:37:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755135426; x=1755740226; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QSq1DluxhGuJdHCz8UHBJovQfitqDO0ftgOR0z6jXHw=;
 b=VrdzpDOs2EKTF0SzAsOuqy783uuO36ooW4apOgYLf2hLvWeuXi9TL3hnz1zisfM2ie
 i3eI3ELOFXCTuHNC14fQoCP3cyQd3UycxKSb8SkGmB7dJh4eRifK45lUOumbTgLuljz1
 O7cFpqK0u/e17l7RInTMksFAxguSj+B0i7LmQrpEm9fL/UV6QJGIA4T22TZKMeK8q6/D
 ufCrTd5YTzjHRZo3c+nClW3MgrTr46XGUb0Q8ef67o51ztUmYV2xNsQHCJ4qZQ1F+Sxb
 BGPMpI/tEQB8mLfTdzkq7Z61xAJWkMY0aF8v+/pggfMnjWmQQ/r9mWj73GBvXdTfa7LR
 2scw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755135426; x=1755740226;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=QSq1DluxhGuJdHCz8UHBJovQfitqDO0ftgOR0z6jXHw=;
 b=viTDN9Cmq/ZKWLlgvMTRFdU8d57cppBdum0UKGNwbRxpM/KgiYSSBUuxFK/wsuDLSj
 DGMQeXMLKgX71f0ZBEMT3zr0TWPyc9ELOszQiSCYmu0grmKJSoG5ysTukEo0oOC+BPnl
 e77urlx/3aQhyWrUdVHFdAILsXQPRhT+/T6qGr3joHxvEmePt9x44OHeRGOXAXCsOQSm
 6Ebulw5xzcrG0kaauQotbzxG5vIl0iP9y0Svs2RCnjYEuWsjS05opR+0GEhyQQudfxyR
 mepJi5CC7i2UmC0QGdhPrOp3RLKmCFY6ozjGyBvwUf6mShLJMsKrwKSENRfDWn3wwco2
 yyyg==
X-Gm-Message-State: AOJu0YwOkrNVRs+AUglKjmCf51AcI1qOOiEIXGK5ykzh611u5CpYzhI6
 93k1YLXI1pUxzUwBiLq8TgINOPY3xKN1QBcltF+4HMMm0q/FT4yb8wuMXsUnsoE5
X-Gm-Gg: ASbGncu6jqLlq6FeFGuuZiX947dALDvVplo5SRAROLbYP8O74KD8XVAhGA0Z+GYmlsT
 IamB7lGoPL7IhBATHN06I81yGT9EueXk3heMSrN3H1U4ay2onamSP/3WUe/zHl+sNx58OLs3ypI
 SQBvC/g2MuSWXmau8uka0DBmR9aU7j+v4LluiFJ01Wmcm/ct0c9fin5zLNv9e+JldXDAHfWt/8/
 qY4MqeXXIRowMcu7VXTKEa1ZUvsVXp60VTNn2D5JEDikVR0cAXYfxKlZsaFFXUMv/JMzAkilZDJ
 5a86BtTr+iK4JFtK2XeYuqZw5TnxHGTFa+vOV2jTRLkOdjdtSZctjuRW5NukGMP2v7yCZh8Tktn
 +3KaxjghG6m6Khxpti5Teow==
X-Google-Smtp-Source: AGHT+IFXjpZLwIfry/EvzV7zQJCVKPxqe3UBzCy2m+yVfvZMxryZK8LOfJBC9UMmreq4Du/PO0zpew==
X-Received: by 2002:a05:6602:2dc9:b0:85d:9793:e0d8 with SMTP id
 ca18e2360f4ac-884334e045emr80901939f.0.1755135426238; 
 Wed, 13 Aug 2025 18:37:06 -0700 (PDT)
Received: from kf-m2g5.. ([2607:fb91:1183:972:ee53:76c5:e875:9619])
 by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-883f198db02sm467297239f.16.2025.08.13.18.37.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Aug 2025 18:37:05 -0700 (PDT)
From: arraybolt3@gmail.com
To: grub-devel@gnu.org,
	xen-devel@lists.xenproject.org
Cc: Aaron Rainbolt <arraybolt3@gmail.com>
Subject: [PATCH v5 2/3] include/xen: Add warning comment for cmd_line
Date: Wed, 13 Aug 2025 20:36:44 -0500
Message-ID: <20250814013645.2488043-3-arraybolt3@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250814013645.2488043-1-arraybolt3@gmail.com>
References: <20250814013645.2488043-1-arraybolt3@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::131;
 envelope-from=arraybolt3@gmail.com; helo=mail-il1-x131.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, SPF_HELO_NONE=0.001,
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

RnJvbTogQWFyb24gUmFpbmJvbHQgPGFycmF5Ym9sdDNAZ21haWwuY29tPgoKVGhlIGNtZF9saW5l
IGZpZWxkIG9mIHRoZSBzdGFydF9pbmZvIHN0cnVjdCBpcyBub3QgZ3VhcmFudGVlZCB0byBiZQpO
VUwtdGVybWluYXRlZCwgZXZlbiB0aG91Z2ggaXQgaXMgaW50ZW5kZWQgdG8gY29udGFpbiBhIE5V
TC10ZXJtaW5hdGVkCnN0cmluZy4gQWRkIGEgd2FybmluZyBhYm91dCB0aGlzIGluIGEgY29tbWVu
dCBzbyBmdXR1cmUgY29uc3VtZXJzIG9mCnRoaXMgZmllbGQga25vdyB0byBjaGVjayBpdCBmb3Ig
YSBOVUwgdGVybWluYXRvciBiZWZvcmUgdXNpbmcgaXQuCgpTaWduZWQtb2ZmLWJ5OiBBYXJvbiBS
YWluYm9sdCA8YXJyYXlib2x0M0BnbWFpbC5jb20+Ci0tLQogaW5jbHVkZS94ZW4veGVuLmggfCA1
ICsrKysrCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS94ZW4veGVuLmggYi9pbmNsdWRlL3hlbi94ZW4uaAppbmRleCBmZGYwZmM0Li4xNmYzZmQ3
IDEwMDY0NAotLS0gYS9pbmNsdWRlL3hlbi94ZW4uaAorKysgYi9pbmNsdWRlL3hlbi94ZW4uaApA
QCAtODIzLDYgKzgyMywxMSBAQCBzdHJ1Y3Qgc3RhcnRfaW5mbyB7CiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIC8qIChQRk4gb2YgcHJlLWxvYWRlZCBtb2R1bGUgaWYgICAgICAgICAg
ICovCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC8qICBTSUZfTU9EX1NUQVJUX1BG
TiBzZXQgaW4gZmxhZ3MpLiAgICAgICovCiAgICAgdW5zaWduZWQgbG9uZyBtb2RfbGVuOyAgICAg
IC8qIFNpemUgKGJ5dGVzKSBvZiBwcmUtbG9hZGVkIG1vZHVsZS4gICAgICovCisgICAgLyogCisg
ICAgICogY21kX2xpbmUgd2lsbCBjb250YWluIGEgTlVMLXRlcm1pYW50ZWQgc3RyaW5nIGlmIGl0
IGNvbnRhaW5zIHZhbGlkCisgICAgICogZGF0YSwgYnV0IGl0IE1BWSBiZSBpbnZhbGlkIGFuZCBu
b3QgY29udGFpbiBhIE5VTCBieXRlIGF0IGFsbC4gQ29kZQorICAgICAqIHRoYXQgYWNjZXNzZXMg
Y21kX2xpbmUgTVVTVCBOT1QgYXNzdW1lIGl0IGlzIE5VTC10ZXJtaW5hdGVkLgorICAgICAqLwog
I2RlZmluZSBHUlVCX1hFTl9NQVhfR1VFU1RfQ01ETElORSAxMDI0CiAgICAgaW50OF90IGNtZF9s
aW5lW0dSVUJfWEVOX01BWF9HVUVTVF9DTURMSU5FXTsKICAgICAvKiBUaGUgcGZuIHJhbmdlIGhl
cmUgY292ZXJzIGJvdGggcGFnZSB0YWJsZSBhbmQgcC0+bSB0YWJsZSBmcmFtZXMuICAgKi8KLS0g
CjIuNTAuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
