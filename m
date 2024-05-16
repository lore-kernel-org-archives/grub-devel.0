Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D21BC25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:07:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gRm-0003vz-EL; Thu, 16 May 2024 15:07:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gRk-0003vk-9l
 for grub-devel@gnu.org; Thu, 16 May 2024 15:07:20 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gRi-0000rA-M1
 for grub-devel@gnu.org; Thu, 16 May 2024 15:07:20 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-51f4d2676d1so1498056e87.3
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:07:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715886436; x=1716491236; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=COd0vMPhe30ukeSP3RaZkrJUgaqleih9PREmDWYlqE0=;
 b=dKpbNp9n+CkZnSqdRDaUE0pzQd5kr9USxbMoNszmUI5zEARLK9hNAaHCEVzYRZVld1
 4pCWlarVf/kPiL2Nj9cT5YBWq6awAKcz6GyNFwff/Dn9mjCRWGyIgwhLCJljFLPdOphz
 L4wyJfhiMzWttckQuppcTxljhW8kJ6rMMoeTFfkV89R4hMi6A8ANWTSg1Ry3WT+73kAB
 Ox1FPPGG28NMY56zOghFLiFXuwEzZPlAtMkz82sY8Yn6haQKwld4tKMoMw4cPqbfy+h/
 jVETYjFTLwnN5LGT/Rb3pIijFiKRdacOCY5/hi7wyUp3ZQfYMAD0E0m72lCP3V+QYwxv
 j9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715886436; x=1716491236;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=COd0vMPhe30ukeSP3RaZkrJUgaqleih9PREmDWYlqE0=;
 b=cEjfsfKRduSo4DY6jQZVxKgPHlPXLOhQgoZBmOeFylHI/fg72hmAkdImy/YVtfARJ8
 +FHQXkY7rr+XJGiL6Jx567aszRQiCZvkRt8k8PGmqXVgd6hQjM1S7fuzQdlw2SUXacr3
 MlA5IDydWppCuc03VHYwWS5wjM5f8aK/7FhKBGoq7Y+kWxMM+a7tWyCzq1PwmhKM/5Oo
 nhD7n3g8W95/FEmkK1S86uygSlA2xfb47Yz8qX4SeYvVvY5ClJ6caTnlboP8KJuki6F0
 7sqBlpGOgSLYIbG7UTG2IV9ijfnb7bTbxUwxdNrALrDZPrDojFTVAzuwCa3IkApRlnE4
 05OA==
X-Gm-Message-State: AOJu0YyZnPFBXYQZS1rGLczZwZKTlsJMZ7Lmf/znfJlvc60RE74WVwp7
 j07ZhmmZ4rh5P+zZi+nRXxDZABERUXtJSF8TM3I0vpcdRgVFGNXS/djz0Vg0
X-Google-Smtp-Source: AGHT+IGN01Nx6O6kdbEODgNM7avHYKGe2AgvEYuIEnC+zNhw/iHbsvoUX1f4ZFJ/MtvG7oOS7o5/yw==
X-Received: by 2002:ac2:498d:0:b0:523:b7ec:a218 with SMTP id
 2adb3069b0e04-523b7eca328mr1939332e87.21.1715886435865; 
 Thu, 16 May 2024 12:07:15 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5ce59ecbc0sm118003466b.200.2024.05.16.12.07.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 12:07:15 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] Add convenience TARGET_CROSS
Date: Thu, 16 May 2024 22:07:12 +0300
Message-Id: <20240516190712.3565-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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

VGhpcyBhbGxvd3MgdG8gc2V0IHVwIGNyb3NzIGVudmlyb25tZW50IHdpdGgganVzdCAzIHBhcmFt
ZXRlcnM6IHRhcmdldCwKcGxhdGZvcm0gYW5kIFRBUkdFVF9DUk9TUwoKU2lnbmVkLW9mZi1ieTog
VmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogY29uZmlndXJlLmFj
IHwgMTAgKysrKystLS0tLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXgg
ODRhMjAyYzZlLi5jYWNiZGI2ZWYgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25m
aWd1cmUuYWMKQEAgLTUzOSwxMiArNTM5LDEyIEBAIGlmIHRlc3QgIngkdGFyZ2V0X2FsaWFzIiAh
PSB4ICYmIHRlc3QgIngkaG9zdF9hbGlhcyIgIT0gIngkdGFyZ2V0X2FsaWFzIjsgdGhlbgogICB0
bXBfYWNfdG9vbF9wcmVmaXg9IiRhY190b29sX3ByZWZpeCIKICAgYWNfdG9vbF9wcmVmaXg9JHRh
cmdldF9hbGlhcy0KIAotICBBQ19DSEVDS19UT09MUyhUQVJHRVRfQ0MsIFtnY2MgZWdjcyBjY10s
CisgIEFDX0NIRUNLX1RPT0xTKFRBUkdFVF9DQywgWyR7VEFSR0VUX0NST1NTfWdjYyAke1RBUkdF
VF9DUk9TU31lZ2NzICR7VEFSR0VUX0NST1NTfWNjXSwKICAgICAgICAgICAgICAgICAgW0FDX01T
R19FUlJPUihbbm9uZSBvZiBnY2MsIGVnY3MgYW5kIGNjIGlzIGZvdW5kLiBzZXQgVEFSR0VUX0ND
IG1hbnVhbGx5Ll0pXSkKLSAgQUNfQ0hFQ0tfVE9PTChUQVJHRVRfT0JKQ09QWSwgb2JqY29weSkK
LSAgQUNfQ0hFQ0tfVE9PTChUQVJHRVRfU1RSSVAsIHN0cmlwKQotICBBQ19DSEVDS19UT09MKFRB
UkdFVF9OTSwgbm0pCi0gIEFDX0NIRUNLX1RPT0woVEFSR0VUX1JBTkxJQiwgcmFubGliKQorICBB
Q19DSEVDS19UT09MKFRBUkdFVF9PQkpDT1BZLCAke1RBUkdFVF9DUk9TU31vYmpjb3B5KQorICBB
Q19DSEVDS19UT09MKFRBUkdFVF9TVFJJUCwgJHtUQVJHRVRfQ1JPU1N9c3RyaXApCisgIEFDX0NI
RUNLX1RPT0woVEFSR0VUX05NLCAke1RBUkdFVF9DUk9TU31ubSkKKyAgQUNfQ0hFQ0tfVE9PTChU
QVJHRVRfUkFOTElCLCAke1RBUkdFVF9DUk9TU31yYW5saWIpCiAKICAgYWNfdG9vbF9wcmVmaXg9
IiR0bXBfYWNfdG9vbF9wcmVmaXgiCiBlbHNlCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
