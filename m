Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89B39CCD1A5
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:31:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNfJ-0004kH-5y; Tue, 21 Oct 2025 21:29:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNfH-0004jv-D0
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:23 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNfB-0001fj-TI
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:23 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-426ff694c1fso1356925f8f.2
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 18:29:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1761096556; x=1761701356; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IsHv0+bT2k0DPh+PryZPI8Vrnd2YxXyBDDUfPlD2U+g=;
 b=DKB4s+ZitsNeJZ3vFoUsmvBDvE4LRYZwCgHoVf+NOmEY5DiL01NjxYIgbtjGKobJNt
 53vTVa61I2YIgy3dpIb6SiKniw0/ZjhdSHmQHLeat/KGLVdpPwjyzSuWg83q9xXWVWOi
 bgHCu+gjXXj/WHq7mn4119VVcGgR2kyEwt6gR32/HQ338DetXLCWHfXUzt3geMt8/jZr
 OsXMOx+8JQAbSFd/H5QtPswvaVOcEXURXmeflt+Kaad928dYOm7mnRJXCwfOYGCljOy0
 9fXa7Gi3TNnYpfrHMFUEz9Gkznbc++I6HFUyhrLCoYjIU77dnL1Req2MvAHn3kPb0LYo
 Rahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761096556; x=1761701356;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IsHv0+bT2k0DPh+PryZPI8Vrnd2YxXyBDDUfPlD2U+g=;
 b=LN24/bmPGA15almrgTaWtchIkTIsJ3VU5vuJPJqd1dTmbiRWMGy8yHeoV2clxgnAUG
 niWftPUKLZSnN07WzTJVeJL85vfBgG3b2VTMtNcwMbvRwEfIy6vLlqevom5EyYijr9ex
 LNxonFOfsNURORj8IvX16qbQhG53XBC9WCtCWQCq84vhEmYN55/8EbDK6JhqgkSBqhb8
 BBW0+OTDzCuCoAt6A9OAlExNKopB5GR3PD59+jBiIA2YiLZCO1fSfYAya+sOy9qo97ME
 p7R6tIyrckJIO8IbiRk41ziAfn0j9SQupHQow/2gw4k6SYJN9r8Dg5ybObQwJyFSvzUF
 UjPA==
X-Gm-Message-State: AOJu0YyrEUuVYf3C06JEWVaOgkp1jyHqohUI07WJ/zP5PaXZaXMLjlDF
 mmURhcBNuhkI2CzYw2SyzB4wGsxab6pu1uxPNitdKkCQHpUfT+2kLthr9C/XsazX0KRVBs4mj+r
 p0QBp
X-Gm-Gg: ASbGncvrzpx5q8RVfXYY1uI0bBkz8kDbJMdgv5kiDEt+i5+FYB3blx4ZuQHTXjaAAAk
 +mgkmbZvEcgYcOB+Qx8kJTj/Ez1PM5kgUoOHNGysJ3QswbqWrYvRHse6bur5+v+hSR15G6X9Sz2
 Qu1v47iGjkh8+bh2rCdk44CJwM2a00T4yd7PB6Y9O3rOvKyr/OBQOFyblJW3t7OXY4kh/LIWLGw
 7NrIr0ANu7TmRPTiUPW5SLNC9iUF3ArMGLULaFzSbnPVBYzpbTC4HeXUYji/KDojOcUFVHl1TW1
 kucbbz4Z8wFCV3vQ/cngdqW5yRz/CnVY4mRImP1O/Zxx/sSFWXtTAAjoaZgQlhdamTvwcWEnc6k
 wdPx4qYA9Bdl+SWZvAjaOCfIhygRPrXxL9kMmHEeAFxC/mfIMgcLnTP6p7/IbjQOsuIrZVdN96F
 yuNtVdy4mTw0BMjZkBctASY2KEwic=
X-Google-Smtp-Source: AGHT+IEQksNp4koqNFFiGW7He7nMA/Hsx29La6EF2FpaJ1BSBTPYiZfCK5BbXibalxjHaP3Q8lEKOw==
X-Received: by 2002:a05:6000:40d9:b0:427:cca6:5f41 with SMTP id
 ffacd0b85a97d-427cca664e4mr10289359f8f.55.1761096556249; 
 Tue, 21 Oct 2025 18:29:16 -0700 (PDT)
Received: from localhost (111-240-153-41.dynamic-ip.hinet.net.
 [111.240.153.41]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7a23010df77sm12589103b3a.63.2025.10.21.18.29.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Oct 2025 18:29:15 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 04/10] libgcrypt: Copy sha256 x86_64 assembly files
Date: Wed, 22 Oct 2025 09:28:54 +0800
Message-ID: <20251022012900.15861-5-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251022012900.15861-1-glin@suse.com>
References: <20251022012900.15861-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29weSB0aGUgc2VsZWN0ZWQgeDg2XzY0IGFzc2VtYmx5IGZpbGVzIHRvIHN1cHBvcnQgaGFyZHdh
cmUKYWNjZWxlcmF0aW9uIGZvciBzaGEyNTYuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogYXV0b2dlbi5zaCB8IDcgKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDcgaW5z
ZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2F1dG9nZW4uc2ggYi9hdXRvZ2VuLnNoCmluZGV4IGZi
ZGIzMzg3OS4uMGUzYzIzZjY1IDEwMDc1NQotLS0gYS9hdXRvZ2VuLnNoCisrKyBiL2F1dG9nZW4u
c2gKQEAgLTUyLDYgKzUyLDEzIEBAIGZvciB4IGluIG1waS1hc20tZGVmcy5oIG1waWgtYWRkMS5j
IG1waWgtc3ViMS5jIG1waWgtbXVsMS5jIG1waWgtbXVsMi5jIG1waWgtbXVsCiAgICAgY3AgZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvZ2VuZXJpYy8iJHgiIGdydWItY29yZS9saWIv
bGliZ2NyeXB0LWdydWIvbXBpLyIkeCIKIGRvbmUKIAorZm9yIHggaW4gc2hhMjU2LXNzc2UzLWFt
ZDY0LlMgc2hhMjU2LWF2eC1hbWQ2NC5TIHNoYTI1Ni1hdngyLWJtaTItYW1kNjQuUyBzaGEyNTYt
aW50ZWwtc2hhZXh0LmM7IGRvCisgICAgaWYgWyAtaCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1n
cnViL2NpcGhlci8iJHgiIF0gfHwgWyAtZiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2Np
cGhlci8iJHgiIF07IHRoZW4KKwlybSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhl
ci8iJHgiCisgICAgZmkKKyAgICBjcCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIvIiR4
IiBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci8iJHgiCitkb25lCisKIGZvciB4
IGluIGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvKi5wYXRjaDsgZG8KICAgICBwYXRj
aCAtaSAkeCAtcDEKIGRvbmUKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
