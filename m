Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 414E7C19F32
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 21:02:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toqSP-0003od-F8; Sun, 02 Mar 2025 16:02:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1toqSK-0003nB-5d
 for grub-devel@gnu.org; Sun, 02 Mar 2025 16:02:36 -0500
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1toqSI-0002TY-G4
 for grub-devel@gnu.org; Sun, 02 Mar 2025 16:02:35 -0500
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5452c29bacfso4040104e87.3
 for <grub-devel@gnu.org>; Sun, 02 Mar 2025 13:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740949351; x=1741554151; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ddO2Fpu9zLJ2oNLLshd5gGRfyA3eIJevnYiT0sMWng0=;
 b=O5aPkMYPjQDC1/o8JIgj3Re1pC/jStXC87tnMa3l6SXf/xoDA8MSZ2RVgk8GP7izQ7
 8vwZGtP38gno764wWI+grNx1svRkgUrnSaisSavyvvORH0p+LesbF6vzYntsJ7yChDK+
 vgS3n+U2hk1VmgteJ7QqUceG+hNujOOAHKMEgvHgAIT63fg4biFB3c6MOakh9ypzvvVt
 kG9cuVeV7iE67goRH3WGrM/t6vZS4Dk7y1ANbzhi04MqEQazdcEWFJCs5bvlPL+JXP+l
 VdTDh+eVwJLDM7Ja+OxcQ7BG126ZpQNamZc1lCayAsBWHRH/u97dagTav2hWDej7atTR
 IFrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740949351; x=1741554151;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ddO2Fpu9zLJ2oNLLshd5gGRfyA3eIJevnYiT0sMWng0=;
 b=g3tsl+tkJROEZiK7IGGkjSpnzCjg1m/Pzqn8GIM33byx9I1NgwtswZaMWAGD1HwsfY
 5yhAGLI6lu4a3m5t4HM9zDo3hLTOxmrgXGVsrEMsGNEkmHbUBzDlomZRaDfT7r3Wo7df
 eXt6bMPW7VX8m85KKheswPfGMvaU+1c2YRfBYyozG1duJx6Inec2On4y4HEWgMM7ofhP
 dUf6Bq7DYjcnN7lDTQl2JtIaSAUFXqpnLeuyKDLJaTVE1GioP/WYkNiF5czGuElPe/rq
 1L4yewF18J5PorIyISKxSXlUo9KI703TBiygrivgcDLRp8zSkLWv0kGKJ/p49xsdz7ew
 Qdug==
X-Gm-Message-State: AOJu0YzcO9b1TWEC5X98BDgXftlLHDGbfxyj/FIfv/tIlJ8PetyXURu7
 z/UJkPpEMADXOWTRFDFtB8vNFfVq8RNCl7dSG2vtrXMAMtdLJTFlKKUL7Q==
X-Gm-Gg: ASbGnctca6cKaQ8Ly28SJNfyQ7YfCZofwqgRWaHGtzRTovSLQ+3ckN5SGuakFmj2nbW
 I8HxBQETjieG+lrfPBApnwECd8WIGKaHX403B9ON950j5gigyLEeQGlYpS6WKfI+mJ8PTuTXTVg
 /k+VpIaJAI29PIBYxtLAMWtL48dj5UACr0iaUg3Np62ayZZCQJj/a/2Tn5Qq5OGgTGaLFvlTDvS
 vQNTsw/hkYqK5RQk0TJ567IQs4Xj8NjSWLUkbvd+i5niaPZmk7HWqCCF708y9l6/a8MzZY29KQX
 y2xkGp05KKJjXsYlgCOGQZ1SPx61YzrAKXIKpsz0mYXZeJIfjNtrAETzzSyx/ptXsprnSRY81A=
 =
X-Google-Smtp-Source: AGHT+IEblMI+FqopEdDydsvKixHunlFOBPfG8rO3cftvcmvCT97IIiZeGKKyr531mu0vYAepeV1Ydw==
X-Received: by 2002:a05:6512:398e:b0:545:8a1:5377 with SMTP id
 2adb3069b0e04-5494c1168cfmr3817573e87.2.1740949350529; 
 Sun, 02 Mar 2025 13:02:30 -0800 (PST)
Received: from localhost (95-25-222-106.broadband.corbina.ru. [95.25.222.106])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5494bf6ff29sm922025e87.123.2025.03.02.13.02.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 02 Mar 2025 13:02:29 -0800 (PST)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] kern: Unbreak support for nested partitions
Date: Mon,  3 Mar 2025 00:02:21 +0300
Message-ID: <20250302210227.7831-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.48.1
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

V2hlbiB1c2luZyBzeW50YXggaGQwLGd0cDMsZGZseTEgdGhlbiBwdHIgcG9pbnRzIHRvIHRyYWls
aW5nIHBhcnQgIixkZmx5MSIKc28gaXQncyBpbXByb3BlciB0byBjb25zaWRlciBpdCBpbnZhbGlk
IHBhcnRpdGlvbgoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBn
bWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vcGFydGl0aW9uLmMgfCAyICstCiAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUva2Vybi9wYXJ0aXRpb24uYyBiL2dydWItY29yZS9rZXJuL3BhcnRpdGlvbi5jCmluZGV4
IGM2YTU3OGNmNC4uM2IxMjhlNmQyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9wYXJ0aXRp
b24uYworKysgYi9ncnViLWNvcmUva2Vybi9wYXJ0aXRpb24uYwpAQCAtMTM0LDcgKzEzNCw3IEBA
IGdydWJfcGFydGl0aW9uX3Byb2JlIChzdHJ1Y3QgZ3J1Yl9kaXNrICpkaXNrLCBjb25zdCBjaGFy
ICpzdHIpCiAgICAgICBwYXJ0bmFtZV9lbmQgPSBwdHI7CiAKICAgICAgIG51bSA9IGdydWJfc3Ry
dG91bCAocHRyLCAmcHRyLCAwKTsKLSAgICAgIGlmICgqcHRyICE9ICdcMCcgfHwgbnVtID09IDAg
fHwgbnVtID4gR1JVQl9JTlRfTUFYKQorICAgICAgaWYgKG51bSA9PSAwIHx8IG51bSA+IEdSVUJf
SU5UX01BWCkKIAl7CiAJICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfTlVNQkVSLCBOXygiaW52
YWxpZCBwYXJ0aXRpb24gbnVtYmVyIikpOwogCSAgcmV0dXJuIDA7Ci0tIAoyLjQ4LjEKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
