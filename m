Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00C46CA0EED
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 02:51:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqNHz-0000dX-9B; Sun, 24 Aug 2025 22:50:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqNHu-0000co-Dq
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:50:26 -0400
Received: from mail-il1-x131.google.com ([2607:f8b0:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqNHs-00080R-HW
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:50:25 -0400
Received: by mail-il1-x131.google.com with SMTP id
 e9e14a558f8ab-3ea8b3a64a7so7967355ab.0
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 19:50:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756090223; x=1756695023; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zDoFpXk9p+PhlevCtlveeJhwOjOFO+ieCG1f9aqbXVg=;
 b=jbgX+KEOr9kG3xvvIDSwDZtKpEKqlBW2+eigiLMl+chWok2RT8XjLEpRHqfEmMYSrU
 Du0G7GsiuaNdPU/oPAiCNXz2jYi529T4Lyqx2v2z/vRE5vejwKWoUEEopuHa5bJStZpW
 3oKFD5Is/+AIc0Oe6YBoE6IJUF0+uP0tDmYIZyFma730qPGTx/ZfJHNzuyRbNUNZLRqX
 pHWPnpEEhkme4dOTKzB8J8Z+QUqHw7g7kPRIRoX1yRT+nSTjwDlmCOyGDwmBYoF2PdZu
 R17wXvBFfLNKIWZIjySy95zb8FRlR3DBFBZkiBu/BajxF+e5PF4l6mfLIRV4JTs662AH
 W4xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756090223; x=1756695023;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zDoFpXk9p+PhlevCtlveeJhwOjOFO+ieCG1f9aqbXVg=;
 b=UHFTLUp9+sodqVoRqx9MF/g5WaOuJPSMOaS3EIdX7LIcQNSl/93wqM6XE350+lX7C1
 LwYbHrLFt6bTaBhdiwyQUnhLRYHrtY1Y+pqZn+yKhADODoIaR5dq6taMfCmHJx6s1n4N
 oQhSjcXf0ofJmAMsQURPZ+rRcYPLd+NIE56oJs7l9S1yBFvw50wvTl9B7vcEf5QqMipj
 37lorbrFMZR/WaBrdlrsaD2OwEnl9homrD9p4tSpukR/r3AE3c7wdRKPtqQTFX/wZQKw
 vQnOMpfTNxVNteZn4c2bsu+fv4muR/BW4fih4CcnBAxVhi7GhT/8RAkOhZkszR4nh3MT
 Ncgg==
X-Gm-Message-State: AOJu0Yx7sWV2fQNZQNyAJ7H/O6Iz5NIUnHbQiqnxqvnMBIvaoZRGywx8
 iAG7eu/U4EXnD9/TdSCMI6r33/LdlcpQUuZo61zhApbhDKY0csxTCwnmb1nCnKWz
X-Gm-Gg: ASbGnct6NmVTkiTFYs4681CYX5JcpvdqC8STRit/n6B0VRYn9KQJRHu0kywGZG8CXSq
 BXk7l8CJjoVTozynZ2+cBmplttHvHGq+FoIln/hutR/7kDeXXqjoF1U6LZ37tBKGEE8HcpvyKqe
 W6nitKK+gl9obsk5TKp86eu5RxmLAyJ1joHrfyC10OzcrZm617Qglg0GH5IvrGq4hZm7VqsCPI2
 7Tr8iyREVNtiFZDDBU/5VgDUKtMQ5WV0v+Ey2+wkX7MXdFTqD9uOt9fAaS5u5G49dg1ga7aADMX
 P/56kOsFs81iOodGlh+O+tqS67/EvWc1yFLIWzopUjGV//6Wn6uDXkvUFk1DjEYPYpyb9CgN7Qw
 Zx6osmDsYJV3JbVPiDOewsEoN9RC9/7PgwPNfJ/i/zXRf92DW9SSWzNJMZNyUGjZuTp8cLq2x52
 Jw6fzVXlu+pQ==
X-Google-Smtp-Source: AGHT+IGZVv73Ng0G0GkcEQjx8Th3GoEVm/zjyU5/2C/z/oo+rYq+dQF5cYy0D1xIpQjAANUu2F8IFg==
X-Received: by 2002:a92:ca0b:0:b0:3eb:3970:6dd5 with SMTP id
 e9e14a558f8ab-3eb39706f2cmr75098265ab.1.1756090222686; 
 Sun, 24 Aug 2025 19:50:22 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ecbc25c924sm10822185ab.10.2025.08.24.19.50.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 19:50:22 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 3/4] docs: Update Future Section to Reflect Current Release
Date: Sun, 24 Aug 2025 21:50:13 -0500
Message-Id: <20250825025014.128526-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250825025014.128526-1-adhamilt@gmail.com>
References: <20250825025014.128526-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::131;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x131.google.com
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

VXBkYXRlIHRoZSBGdXR1cmUgc2VjdGlvbiBvZiB0aGUgR1JVQiBtYW51YWwgdG8gcmVmbGVjdApj
dXJyZW50IHdvcmsgb24gdGhlIDIueCBzZXJpZXMuCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFt
aWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDIgKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBh
L2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggZmUyZjcyY2U2Li40NjJmYjIw
YWMgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC0x
MDYzMiw3ICsxMDYzMiw3IEBAIE9uY2Ugd2UgZ2V0IHlvdXIgcmVwb3J0LCB3ZSB3aWxsIHRyeSB0
byBmaXggdGhlIGJ1Z3MuCiBAYXBwZW5kaXggV2hlcmUgR1JVQiB3aWxsIGdvCiAKIEdSVUIgMiBp
cyBub3cgcXVpdGUgc3RhYmxlIGFuZCB1c2VkIGluIG1hbnkgcHJvZHVjdGlvbiBzeXN0ZW1zLiAg
V2UgYXJlCi1jdXJyZW50bHkgd29ya2luZyB0b3dhcmRzIGEgMi4wIHJlbGVhc2UuCitjdXJyZW50
bHkgd29ya2luZyBvbiB0aGUgMi54IHNlcmllcy4KIAogSWYgeW91IGFyZSBpbnRlcmVzdGVkIGlu
IHRoZSBkZXZlbG9wbWVudCBvZiBHUlVCIDIsIHRha2UgYSBsb29rIGF0CiBAdXJlZntodHRwOi8v
d3d3LmdudS5vcmcvc29mdHdhcmUvZ3J1Yi9ncnViLmh0bWwsIHRoZSBob21lcGFnZX0uCi0tIAoy
LjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
