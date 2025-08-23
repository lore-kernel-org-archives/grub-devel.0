Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25996CA0EFA
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 03:44:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upfAH-0002oW-By; Fri, 22 Aug 2025 23:43:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upfAD-0002oE-KN
 for grub-devel@gnu.org; Fri, 22 Aug 2025 23:43:34 -0400
Received: from mail-il1-x131.google.com ([2607:f8b0:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upfAB-0003J0-6F
 for grub-devel@gnu.org; Fri, 22 Aug 2025 23:43:33 -0400
Received: by mail-il1-x131.google.com with SMTP id
 e9e14a558f8ab-3e721083e99so10056635ab.3
 for <grub-devel@gnu.org>; Fri, 22 Aug 2025 20:43:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755920608; x=1756525408; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=OoZHWQQMrpwNwWYMlh/5coge0Yl1733bbiiqKNupYAw=;
 b=M52fj4FDa9FzJa9Q0TQujC0ba/EMaFaRttvM75/oI/Tn6D0rCaqAZ/chCQ4PrjEBuS
 nhRBpOJbb7S9xEvW1+1W99ZOOavrpLRH1TyTVFLHCWO6ebLhUjWYtxZ7u5kdHzAyliVV
 4B9KoYV3YFkuKZgMYBQJ6yonz14pFwLsb3p+k+xcM6yoA3sZfWq9KWrFcQYgr4qIVpWS
 VLtZmVnIqh6N4ll+f7MLrVyl4MbPfRwygMh61+t+Ydi5z2l3ySH6tXF4KHSlo/4/GfFQ
 CYzac7Fv9KT6eG/hjPj/kzF5IxBpLf1kwSDUNQkZWs7yPAKH8A+nbgxoM/oN57aodD6J
 +4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755920608; x=1756525408;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=OoZHWQQMrpwNwWYMlh/5coge0Yl1733bbiiqKNupYAw=;
 b=rztaxnT2jIciBZlNdK/F5rTrGTuzGReShc8mSDrLY7XaUbo6+MBOSBqz+NsAcfWBu/
 VURm9UoPEwcGU2MnOMip1PFBO4my7in9NRSMvA4G6oqnxXJHTGoGDQZ/OBlB5qH+J9+q
 VcSeT65jIv5Lon/aiNdhuFBfWk/VcjTsKfN1luBXtJLMOBMcuP3zXUQL4IJNqnIiscbo
 OFjQo38SeHtJqa+aLy+5AQMj+wzt7R1Jy51vAYGOkjNjCf+4oRFOrUpKPj/ix/5VLy41
 P3s+cfx+LnpML+AA2iCl8Qlh6REYMlujn1YfsLWh1nK9AurYc1Gk7arKTUPvhX7XWf1O
 TNPA==
X-Gm-Message-State: AOJu0YzTNPm0Trh66s+i0l2Hkge8OH2ME3o4omrU1EnIweBnxJvncpax
 3r7w6+a1dfUKoVrbFZSL1Q5VA82mgQfDA4yet30iAgrFpIIDuBzF7u4qU9HBoGhv
X-Gm-Gg: ASbGnctflrpeeqF3MRqId1Az4Q8NlThhsEiLBRJaJS975O9lAf4mZ7pZsiZIpO04jco
 jcJZXCIia6m3gEq8770RqwT3vONtXeoHqIx22NMyKSAehLMw0GTnzCu6562oH9df0MYLpa/p0mg
 0H4gTARyDnRnMMowTRe6xOJLTxm+GNKzuwPb2EGOhvpvKiRrJVBqNZgONEFfHKqK/M3tZQuhUbO
 yWbd+JPBZ3uDWLMbbdeByLCmjQc0BT1zUsWblR46wHWYaKjY7VfYQ4j4qU+8KqQabSrUMN7T4A0
 rqoPImaz6Fj6ni8SD/g03zQqMuoBkQrz95kiMeI1VKxXAPrFzX4yWyEd3CP3tRfLiTEdJu505nj
 EhNUfd8JqVDICZ3ykb/KZqI8xjKzBPbXp7zg1jEmUK5M7jCZaH+mNF2Zri73WcI8YsI8/zyDXR3
 vLOab+b3BxztLbxFwtvyRk
X-Google-Smtp-Source: AGHT+IH3h15Qk4tXZgB5o8vHKF9wt92AazgM3DL/YfPuOmsPkXYEGYv+z2cAPmyXySOb2SjEvXngTg==
X-Received: by 2002:a05:6e02:1a2d:b0:3e3:f81b:7a1e with SMTP id
 e9e14a558f8ab-3e91fe19109mr93455355ab.6.1755920608243; 
 Fri, 22 Aug 2025 20:43:28 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4effde5csm10509005ab.49.2025.08.22.20.43.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Aug 2025 20:43:27 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, savannah@wuthoehle.de,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] po: Fix GRUB Build With Gettext 0.26
Date: Fri, 22 Aug 2025 22:43:16 -0500
Message-Id: <20250823034317.1509-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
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

R2V0dGV4dCAwLjI2IHZhbGlkYXRlcyBmb3JtYXQgc3RyaW5ncy4gSW4gc29tZSBjYXNlcyBiZWZv
cmUKdGhlIEdSVUIgYnVpbGQgcHJvY2VzcyB3YXMgY29udmVydGluZyBuZXdsaW5lcyBzZXF1ZW5j
ZXMgKFxuKQp0byAoXDx0cmFuc2xhdGVkIGNoYXJhY3Rlcj4pIHdoaWNoIGlzIGludmFsaWQuIFVw
ZGF0ZSB0aGUgaW1wYWN0ZWQKbGFuZ3VhZ2UgU0VEIHNjcmlwdCBmaWxlcyB0byBlbnN1cmUgbmV3
bGluZXMgdXNlIHRoZSBjb3JyZWN0IGVzY2FwZQpzZXF1ZW5jZS4KClRoaXMgYXZvaWRzIGJ1aWxk
IGVycm9ycyBzdWNoIGFzOgpkZUBoZWJyZXcucG86ODE5MjogJ21zZ3N0cicgaXMgbm90IGEgdmFs
aWQgU2hlbGwgcHJpbnRmIGZvcm1hdCBzdHJpbmcsCnVubGlrZSAnbXNnaWQnLiBSZWFzb246IFRo
aXMgZXNjYXBlIHNlcXVlbmNlIGlzIGludmFsaWQuCgpGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5n
bnUub3JnL2J1Z3MvPzY3MzUzCgpBbmRyZXcgSGFtaWx0b24gKDEpOgogIHBvOiBVcGRhdGUgVHJh
bnNsYXRpb25zIHRvIEJ1aWxkIHdpdGggR2V0dGV4dCAwLjI2CgogcG8vYXJhYmljLnNlZCAgIHwg
MiArKwogcG8vY3lyaWxsaWMuc2VkIHwgMiArKwogcG8vZ3JlZWsuc2VkICAgIHwgMiArKwogcG8v
aGVicmV3LnNlZCAgIHwgMiArKwogNCBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykKCi0t
IAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
