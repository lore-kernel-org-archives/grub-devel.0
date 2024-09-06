Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98293CE7AF1
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:15:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV1V-0006wB-AK; Fri, 06 Sep 2024 05:12:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1U-0006pC-7m
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:56 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV1S-0002pH-Fq
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:12:55 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-428e0d18666so13530675e9.3
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:12:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613973; x=1726218773; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=g/BGAjINl6ijd+MVKozzqRjipl7gpjEQY79kXY8WSPU=;
 b=YZYKuJWIk7RSSn+C1teVgTbgoSHx9VnkGk3/u3Kh9U8CNMc59uR0jryqzyZgGefaKM
 H4S/0uf8TWu0Fgg65AH0OWoloIJJJkZwB1Dp2x1V2uootncS7h9Wr5YFyoJ4E1bRF0cD
 nzjS4ysF/qJPHeuHMIW1t1G9J1u7o2z0q4sRQL7GfGf6Rm02a+mn0DdLSvpabEFuKgEm
 yc+x+wCHUzF8Cghyn/cXEL+chgkEF2nPwyfZSnTIDPNfGGF9L024UbKCZL8GYhvtGNWM
 XJ72c78j7VIa1tv/vSWh4rPsTQoS+DlU9ON9TpJGdIzfVVSVnt859DZ7B7t4bKc37xRj
 Pz1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613973; x=1726218773;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=g/BGAjINl6ijd+MVKozzqRjipl7gpjEQY79kXY8WSPU=;
 b=r+OVL7nDFfcUgIA8j2uzfB8q+Mnrv23xCQEuze7TAf4Jw45DJbcqcQYiWxI8l1POYc
 APr6HkO9SY0f39BCWN2n63jcJK92Yn8nXhIEyJUD4qIu2It6ZM3YsownKTSXnn9ZWGej
 A9WR+aGoPYPDGws08A72W2RDhJxXPW4qNRL2ugh/+M5p3/h2h0EYyJl+S8yD8GlyOCN8
 bglOFopvC//b/iTDmPqhnZroYio0rrn22cy9hAdWsZYEfAp7Z7WqexAHT2q+sxCvQRb/
 c1K/3pBH3a1f6H2KqY11cC/GPWNKGtZUASZ8RwtH7saAHmTF/GtCBOvClK2n0vJdEI0t
 1GGA==
X-Gm-Message-State: AOJu0Ywa72IStGHewEuKiMh++rHN1NDK/4BgXmImfcPjxYGCEjqO1j4j
 a0O7dAE3NFFMNYlmK2bk0TqHFBv2HQm6cmin4E9krCT1FxxWPY8p0lke4Mg6KjQIdcl8YQ/Ehmn
 jkMk=
X-Google-Smtp-Source: AGHT+IE2tkU5pH26ALPAIQD2dh5A+78wU2Kxsjp+k7CW3ePWtNA+XpHXg5eI7j5f/D8XgK9FN3gNwQ==
X-Received: by 2002:a5d:58f8:0:b0:371:8319:4dbd with SMTP id
 ffacd0b85a97d-378895c9c3emr1095092f8f.17.1725613972802; 
 Fri, 06 Sep 2024 02:12:52 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2dadc03d1f5sm1031649a91.26.2024.09.06.02.12.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:12:52 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 28/33] cryptodisk: wipe out the cached keys from protectors
Date: Fri,  6 Sep 2024 17:11:20 +0800
Message-Id: <20240906091125.11570-29-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=glin@suse.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpDYzogRmFiaWFuIFZvZ3QgPGZ2b2d0QHN1c2UuY29tPgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGlu
dXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jIHwgNiArKysrKy0KIDEgZmls
ZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgYi9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMK
aW5kZXggNDIxOWYxZmI2Li41ZmM0MTk3OWUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2Ny
eXB0b2Rpc2suYworKysgYi9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKQEAgLTE0MDUsNyAr
MTQwNSwxMSBAQCBncnViX2NyeXB0b2Rpc2tfY2xlYXJfa2V5X2NhY2hlIChzdHJ1Y3QgZ3J1Yl9j
cnlwdG9tb3VudF9hcmdzICpjYXJncykKICAgICByZXR1cm47CiAKICAgZm9yIChpID0gMDsgY2Fy
Z3MtPnByb3RlY3RvcnNbaV07IGkrKykKLSAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVb
aV0ua2V5KTsKKyAgICB7CisgICAgICBpZiAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXkpCisJZ3J1
Yl9tZW1zZXQgKGNhcmdzLT5rZXlfY2FjaGVbaV0ua2V5LCAwLCBjYXJncy0+a2V5X2NhY2hlW2ld
LmtleV9sZW4pOworICAgICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSk7Cisg
ICAgfQogCiAgIGdydWJfZnJlZSAoY2FyZ3MtPmtleV9jYWNoZSk7CiB9Ci0tIAoyLjM1LjMKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
