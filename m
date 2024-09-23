Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA195CF9C70
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 06:05:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sscCW-000874-6V; Mon, 23 Sep 2024 02:05:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sscCT-00083h-63
 for grub-devel@gnu.org; Mon, 23 Sep 2024 02:05:34 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sscCR-0004NI-NR
 for grub-devel@gnu.org; Mon, 23 Sep 2024 02:05:32 -0400
Received: by mail-qt1-x82a.google.com with SMTP id
 d75a77b69052e-4582face04dso35561621cf.1
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 23:05:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727071529;
 x=1727676329; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=pldKAXFGkYDzbfLIrwU+nJIABsNT+NlUm1pIBicAfB0=;
 b=Q+TFWqowK1B1PNX4Y67mk3I6lapcyL8cOfzBSbUa3kBMwr3bSB+4YTgOLB4bDPucZL
 xxjfFfCM6W/+TJnGE1bYTReeOd4qn3pCpSv9oPpmPa2I/LTs/k+CCcymxI1d5vVV2SCo
 CDquT65Jyo4MI7gaSdw3s1HWOKWnkEon7Cxm9M/YxKhaKniMsNANiy758qEoL+1MvsYy
 2QoiABRRFZbRnP+dXsIZvNkRIifbp7b+Z/tND7Ro9+4WsOc2g2q7rexDJ3caAXdGjanL
 K3l52E2uvaE891j0d2DwQW/R4EfKDBRddplcjzH7sBBnfb5pkf2+9RYCNN9RSMrBtggt
 xvLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727071529; x=1727676329;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pldKAXFGkYDzbfLIrwU+nJIABsNT+NlUm1pIBicAfB0=;
 b=dLd/66ce3m9YY5TJ42kWgnoJPDeCdX9alaErr+woCMV9ojFcWvwJ1Ye8QRYl7KLuWG
 Mf1Wzk3gMRjiIbLmnAg0p2oUSZ6lamlCVrWrKTVraAWYVRhTIeiGk/SCKk7RlXMyWUR3
 VZSraSyV/ZebHKnx7A+iUsVlK6uzGqdRxqag/XAIi+muhwq05CbeIIMQLupC5usq2isC
 bukChDxKnteT7/AQkIQjb3BRLXaC+vE/Mxpt78f+TnUNCe7ZJmxWyPT9d5uTbcKcEJnB
 nY5cOUrFCgFm4pHdP62fX2Z+D9tk2OtzL+uXb8VHR1ne+wYODzBga/bi6UvXQUr2DtkA
 mX9Q==
X-Gm-Message-State: AOJu0YwOpefj/h476mRJgH//xdYHA/5KdQujS74cgmGeckTl4/m8aBbF
 6OrdrA/R7aAkacxJ8Q6nZ8SeFHLiczymJZ3G8WwJ/rje+Cd0DHhlgAWIsqhKmlKNk6QeUBUzxI8
 =
X-Google-Smtp-Source: AGHT+IFrz4r70cABJuW1lPObHRhF52j5G4tJMdiowX5MS9vBZiow/H5aPpOrdxRioFOGQbGLc2i4vg==
X-Received: by 2002:a05:622a:c1:b0:458:27cb:a5e4 with SMTP id
 d75a77b69052e-45b201b370fmr208270121cf.1.1727071529227; 
 Sun, 22 Sep 2024 23:05:29 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e494a28sm43812706d6.68.2024.09.22.23.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 23:05:28 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: Peter Jones <pjones@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 4/4] efi: Print GDB command for loading symbols if variable
 exists
Date: Mon, 23 Sep 2024 01:04:58 -0500
Message-Id: <a23667d25f40969f2d001cea4a49774d1a47d539.1727071157.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1727071157.git.development@efficientek.com>
References: <cover.1727071157.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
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

SWYgdGhlIHZhcmlhYmxlICJlbmFibGVfZWFybHlpbml0X2dkYmluZm8iIGV4aXN0cywgcHJpbnQg
dGhlIEdEQiBjb21tYW5kCm5lZWRlZCB0byBwcm9wZXJseSBsb2FkIHN5bWJvbHMgaW4gYW4gYXR0
YWNoZWQgR0RCIHNlc3Npb24uIFRoaXMgdmFyaWFibGUKbXVzdCBjb21lIGZyb20gdGhlIGVudmly
b25tZW50IGJsb2NrIHN0b3JlZCBpbiB0aGUgR1JVQl9FTlYgRUZJIHZhcmlhYmxlLAp3aGljaCBh
bGxvd3MgdGhpcyB0byBnZXQgcHJpbnRlZCBhcyBlYXJseSBhcyBwb3NzaWJsZS4KClNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyB8IDYgKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNiBp
bnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyBiL2dy
dWItY29yZS9rZXJuL2VmaS9pbml0LmMKaW5kZXggMmRhNjAzNjEyOWExLi5iZGM2NWZiNzJlZjMg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tl
cm4vZWZpL2luaXQuYwpAQCAtMTI1LDYgKzEyNSw4IEBAIGdydWJfZWZpX2Vudl9pbml0ICh2b2lk
KQogdm9pZAogZ3J1Yl9lZmlfaW5pdCAodm9pZCkKIHsKKyAgY29uc3QgY2hhciAqdmFsdWU7CisK
ICAgZ3J1Yl9tb2RiYXNlID0gZ3J1Yl9lZmlfc2VjdGlvbl9hZGRyICgibW9kcyIpOwogICAvKiBG
aXJzdCBvZiBhbGwsIGluaXRpYWxpemUgdGhlIGNvbnNvbGUgc28gdGhhdCBHUlVCIGNhbiBkaXNw
bGF5CiAgICAgIG1lc3NhZ2VzLiAgKi8KQEAgLTEzNiw2ICsxMzgsMTAgQEAgZ3J1Yl9lZmlfaW5p
dCAodm9pZCkKICAgLyogUG9wdWxhdGUgZW52aXJvbm1lbnQgd2l0aCB2YXJpYWJsZXMgZnJvbSBF
RkkgZW52YmxrLCBpZiBpdCBleGlzdHMuICAqLwogICBncnViX2VmaV9lbnZfaW5pdCAoKTsKIAor
ICB2YWx1ZSA9IGdydWJfZW52X2dldCAoImVuYWJsZV9lYXJseWluaXRfZ2RiaW5mbyIpOworICBp
ZiAodmFsdWUgIT0gTlVMTCAmJiAhZ3J1Yl9zdHJjbXAgKHZhbHVlLCAiMSIpKQorICAgIGdydWJf
ZWZpX3ByaW50X2dkYl9pbmZvICgpOworCiAgIC8qCiAgICAqIExvY2tkb3duIHRoZSBHUlVCIGFu
ZCByZWdpc3RlciB0aGUgc2hpbV9sb2NrIHZlcmlmaWVyCiAgICAqIGlmIHRoZSBVRUZJIFNlY3Vy
ZSBCb290IGlzIGVuYWJsZWQuCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
