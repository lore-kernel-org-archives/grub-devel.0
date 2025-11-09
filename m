Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED976CCF9F8
	for <grub-devel@archiver.kernel.org>; Sun,  9 Nov 2025 03:21:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHvyr-0006HJ-9o; Sat, 08 Nov 2025 22:20:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvyl-0005w2-LM
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:37 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vHvyj-0002Og-TL
 for grub-devel@gnu.org; Sat, 08 Nov 2025 22:20:35 -0500
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6406f3dcc66so3340275a12.3
 for <grub-devel@gnu.org>; Sat, 08 Nov 2025 19:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762658432;
 x=1763263232; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UMjX1+BhR9KdUeDKlhca13LOGoWC7U9fJ84CZ1exLVY=;
 b=l/OhgdioOgzjg90Cm+SQYv3QRZmKw1MdK+3q3JXWr1ZxIURIrdCCt0pGoYH0hl6jp1
 TABn6reC816RpJzEmiIuHcXFt3fFcyPI84zO2QvgDIEeFlX2rODOK8qQdIZNultgeET7
 Ja30KMEQKqjyQiZqfMBH2SlOfkbHHdY0Nd6brdPqUsCLuCS0QRITkEnCy4YsYMsyw44H
 iKxYvVi3FYQwCAduwvaK2OnCtI504cF9H1ctF7iDSxHAwkt1Sk7dXnwTZEsdUFBQFQKU
 HkWQnZBxAOR07e8TC8C/Y9ZWQ4JpeRUi+ygk6JjD4LYnnYfmhcZIcqrPIv1ZZgGrH3kp
 ZlGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762658432; x=1763263232;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=UMjX1+BhR9KdUeDKlhca13LOGoWC7U9fJ84CZ1exLVY=;
 b=SN4idSe4ptmYLFRx6X2Ztw5S4Lt7Ln7jM8gwR5D92jhn5wxKU6X59M4J0eQCp8iONl
 5Ffm060NuqeHPSP8tFRia/mG/v6AWPLcvdgExMWIKdMPJjd/mMqiaKkcIfjDIIY+o3Yp
 iXgLOAhW0x1KM6H0lTBs45JJ4bTA11uNTlu1MB6vHOUdfZKUM3RupxoXk86R9s1jHsnJ
 hJG3H8e0Fgp8W8R0wzVI8Hds+SIoGxnTBC+mwrea/4QFE9fY1090NL6VM20aIYq8UiLl
 EHIad6AJ3rpFrM8nYhyqSm3YJjeMBc6FON7qebdYbN59yAMJqJlNUiCBWCr37RwujN8a
 NWpA==
X-Gm-Message-State: AOJu0YwUI7ly5iR4+Zed91kNvvS8GWEuI6D+DaRM1aMHreIqi5x7nQS5
 HM3xO4wk0Fwq71DMHyztckBBy5/qKWJxWbnPb3+/+fkLF++dRJcKxWqi8YqlUudg26OPeoNsqVh
 LH3A=
X-Gm-Gg: ASbGnctmSoIFXu+t4Iq3ElEBMBC+50UOvQ/LX0bHJoDImFvFPNrPu5Z3yVC5FoluJ8i
 9SR259pppxVx8w2cWbRetznvah28yfcBJcw9LgjlAcRORt42AypQxvzGazv6VR2OoBy7AQYSMDj
 yglb+Xgf4fWPoP3Vt5yV+sHnartMwvNwY9KoAwluDlJNEtTlLAhTornMsOMzawJr2eIraGzTNRS
 yvfVi5eLBRUyt2S8RtEY1FT3DWFAS4IUx0PGCPcj4zrtoGbg/7SHADvuSGJro3T6HGIj/26PdMe
 dT8sZNDChwFIJVRxgdG1PQ2xQOSD/J15TkeY/bID1uA87Ws4a0vE4nmQkCdJC8f1fRN5zxBpmbM
 10O0a/TaNupI8WKtvZ4aV5G0lIuEpvnRwMv5BsAcnxtA+meDqcaaQ1+41y2uhJhbrtAUjGxTYE+
 ivZaYompFGXmi6BYTcVIVe4dQ/wwb/YmQ0jAI=
X-Google-Smtp-Source: AGHT+IENkZ4dKIUeSfHOdsgGzhbPCuNmocmQ+D1rAx4bXf9pTpoiG5751zecIKrZnuwNas+/EMJnSw==
X-Received: by 2002:a17:907:96ab:b0:b71:854:4e49 with SMTP id
 a640c23a62f3a-b72e06232d1mr432059566b.56.1762658432314; 
 Sat, 08 Nov 2025 19:20:32 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bdbcea8csm688092366b.8.2025.11.08.19.20.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Nov 2025 19:20:31 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] tests/erofs_test: Improve accuracy of FSTIME check
Date: Sat,  8 Nov 2025 21:20:10 -0600
Message-Id: <ac7cd3419226d6269c23d5d092b75d36b30fbcdb.1762657969.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762657969.git.development@efficientek.com>
References: <cover.1762657969.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=development@efficientek.com; helo=mail-ed1-x535.google.com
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

T24gcmVzb3VyY2UgY29uc3RyYWluZWQgdGVzdCBydW5zLCB0aGUgbGFzdCBtb2RpZmljYXRpb24g
dGltZSBvbiB0aGUKaW1hZ2UgaXMgYW4gdW5yZWxpYWJsZSBkYXRlIHRvIGNoZWNrIGFnYWluc3Qg
dGhlIGZpbGVzeXN0ZW0gY3JlYXRpb24KdGltZS4gVXNlIGR1bXAuZXJvZnMgdG8gZ2V0IHRoZSBm
aWxlc3lzdGVtIGNyZWF0aW9uIHRpbWUgZnJvbSB0aGUKc3VwZXJibG9jay4gVGhpcyBzaG91bGQg
Z2V0IHRoZSB0aW1lc3RhbXAgYXMgc2hvd24gYnkgR1JVQidzIGxzIC1sLgoKU2lnbmVkLW9mZi1i
eTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiB0ZXN0
cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgNiArKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA2IGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIv
dGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgppbmRleCA1NzliOTM3ZjViYzEuLmM0ZDU1N2Q1
MzBmYyAxMDA2NDQKLS0tIGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0
cy91dGlsL2dydWItZnMtdGVzdGVyLmluCkBAIC0xNDcwLDYgKzE0NzAsMTIgQEAgZm9yIExPR1NF
Q1NJWkUgaW4gJChyYW5nZSAiJE1JTkxPR1NFQ1NJWkUiICIkTUFYTE9HU0VDU0laRSIgMSk7IGRv
CiAJCQkjIFdpdGggc29tZSBhYnN0cmFjdGlvbnMgbGlrZSBtZHJhaWQgZmx1c2hpbmcgdG8gZGlz
awogCQkJIyBtYXkgYmUgZGVsYXllZCBmb3IgYSBsb25nIHRpbWUuCiAJCQlGU1RJTUU9IiRVTU9V
TlRfVElNRSI7OworCQkgICAgeCJlcm9mc18iKikKKwkJCSMgQ3JlYXRpbmcgdGhlIGVyb2ZzIGlt
YWdlIG1heSB0YWtlIG1vcmUgdGhhbiBhIGZldworCQkJIyBzZWNvbmRzLiBVc2UgdGhlIG1vcmUg
YWNjdXJhdGUgdGltZXN0YW1wIGZyb20gdGhlCisJCQkjIHN1cGVyYmxvY2suCisJCQlGU1RJTUU9
IiQoZHVtcC5lcm9mcyAtcyAiJHtGU0lNQUdFUH0wLmltZyIgfCBncmVwIF4iRmlsZXN5c3RlbSBj
cmVhdGVkOiIgfCAocmVhZCBfIF8gUkVTVDsgZWNobyAkUkVTVCkgKSIKKwkJCUZTVElNRT0iJChk
YXRlIC1kICIkRlNUSU1FIiAtdSAnKyVZLSVtLSVkICVIOiVNOiVTJykiOzsKIAkJICAgIHhzcXVh
c2gqKQogCQkJIyBDcmVhdGluZyB0aGUgc3F1YXNoIGltYWdlIG1heSB0YWtlIG1vcmUgdGhhbiBh
IGZldwogCQkJIyBzZWNvbmRzLiBVc2UgdGhlIG1vcmUgYWNjdXJhdGUgdGltZXN0YW1wIGZyb20g
dGhlCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
