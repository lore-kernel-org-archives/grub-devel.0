Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 18677C71135
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 07:03:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPyRF-0004RP-VN; Fri, 13 Jun 2025 03:02:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uPyRF-0004RG-4t
 for grub-devel@gnu.org; Fri, 13 Jun 2025 03:02:57 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uPyRD-0000Xi-Ce
 for grub-devel@gnu.org; Fri, 13 Jun 2025 03:02:56 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3a36748920cso1605322f8f.2
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 00:02:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1749798174; x=1750402974; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+kswZECPph/XDKwFLWCf07azotgZrvmspmjHm55hphY=;
 b=AHOwn1HSwi2+GgC9+vppFl+iOO2Qi8TsQNzMSFVr4Hp31u6HyvksAbCY8rzru13oMo
 s8hPRJIZjoLTJmYmghPBgkDwllQmfvSZs1in9AFOJqafbDfs8bW//zG/5qwGuOAtZuGL
 qQR0UYrvoVTdRAhFHQKLQTPux5I7ClL6hYjfq+7u534lFdmuTKf0ufaG2oPk7hHyiIzB
 hPqeH2pRPjGXiDPoQ5S5+FaP5/0LbiEgbpgA4gFYjVN1MhYXVnl3wEaMv9Hn1FB1ID8h
 Ahnv1pnCjseClxsc7c/unyMVKIg/ceemIyKFh4k0znwsmVwiilVuZudC/ufNS4NvY8I9
 qoXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749798174; x=1750402974;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+kswZECPph/XDKwFLWCf07azotgZrvmspmjHm55hphY=;
 b=XjhYRHPavntjVjQyecG6JjEy+7LZgX56sxED4j2fOcB+/yIXd+rqpIYkeSVrqyEMQI
 JgRPCex47hHG/Za309km3W1JrThXMRqoVBZBV3uBfIVfYSzH5xXSKMkhtmGXcwSjZzV2
 +OGz2bcFaLlfgtsv45WzUfZ3rfnUoZkzG+pA4FOt9kV0reHLxR39dnOD7D4pAuUo9yfq
 mtLyljzLIgUSsKaeo75RXuRKTwMB84YpCHewk1Ii+kmexVkYZLLBPsMSGEehu+hHfAOy
 dxKwzJ5+NL2SQ03B5q4/R5g6uk3pmKtvTxPvJElA/6REzXI6qXWnQvdaBbEWgbB7ccAF
 8dZQ==
X-Gm-Message-State: AOJu0Yy0morRXUVNoieiCliLS3TP9PSHi9yEgJUw0FZK3NUBE1EpeLQZ
 NUXyQ4DnkMfb8LJS5E0J2DEUWEjSQiGRxSHlRev7b9lTDvnZ/V4xxMExT5jD1cgrtJFGj1j36RL
 HyobA
X-Gm-Gg: ASbGncvEL70QVNBnB0xppltSVXAlb9KlbkJwwKGQDhlbzJbpvfODxRoaZZS4YU8ilnz
 WpD3zoig53Q5br8b1/RUqL87j3zxEkHg8D+hDUFEbBk5Qb7x78l+8ICnepLxtJUU6SbUoBdDe+P
 wfngXAv+OsDNUah36pqlJlbn4yxjra2427aPB0NJ3BAFkrGoWqKGdN1p62wBaXLj+agSdxXN1iR
 3B1PSZjbmH3Lrp6529M+jjVygm49xZ+aBvlGZU578mJDuBzY4PSlbyH4MgJAtO7lUO0iHeufAqS
 SZszT6z56jtAeebSWrK4KZPML8OA2CbSZTtdd8FkeZ9brZfTuKQTvLEN/UAumuLsF41huJjIx5I
 OtMwIE0zZ+cjFDtg31NCCOmAzwLY=
X-Google-Smtp-Source: AGHT+IHH0GdYDSyWyuN+bK80yXpqrqRgNz0/njfY55XwqQc8Z+AkKi07rNNsURrsbJdm8skMcudOhw==
X-Received: by 2002:a05:6000:2582:b0:399:6dd9:9f40 with SMTP id
 ffacd0b85a97d-3a5686df6famr1461885f8f.9.1749798173627; 
 Fri, 13 Jun 2025 00:02:53 -0700 (PDT)
Received: from localhost (111-240-133-220.dynamic-ip.hinet.net.
 [111.240.133.220]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-74890082859sm909861b3a.104.2025.06.13.00.02.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Jun 2025 00:02:53 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 3/3] tests/tpm2_key_protector_test: Add tests for SHA384
 PCR bank
Date: Fri, 13 Jun 2025 15:02:35 +0800
Message-ID: <20250613070235.25749-4-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250613070235.25749-1-glin@suse.com>
References: <20250613070235.25749-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIGEgZmV3IG1vcmUgdGVzdHMgdG8gc2VhbCBhbmQgdW5zZWFsIHRoZSBrZXkgd2l0aCB0aGUg
U0hBMzg0IFBDUgpiYW5rIGluc3RlYWQgb2YgdGhlIGRlZmF1bHQgU0hBMjU2IFBDUiBiYW5rLgoK
U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBTdWRo
YWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Ci0tLQogdGVzdHMvdHBtMl9r
ZXlfcHJvdGVjdG9yX3Rlc3QuaW4gfCA0NiArKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0t
LQogMSBmaWxlIGNoYW5nZWQsIDMzIGluc2VydGlvbnMoKyksIDEzIGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluIGIvdGVzdHMvdHBtMl9r
ZXlfcHJvdGVjdG9yX3Rlc3QuaW4KaW5kZXggZmFlMjdmOWU0Li4xZDgwZDVkMjYgMTAwNjQ0Ci0t
LSBhL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCisrKyBiL3Rlc3RzL3RwbTJfa2V5
X3Byb3RlY3Rvcl90ZXN0LmluCkBAIC0xMzYsMTYgKzEzNiwyOCBAQCBkb25lCiAjIEV4cG9ydCB0
aGUgVENUSSB2YXJpYWJsZSBmb3IgdHBtMi10b29scwogZXhwb3J0IFRQTTJUT09MU19UQ1RJPSJk
ZXZpY2U6JHt0cG0yZGV2fSIKIAorIyBDaGVjayBpZiB0aGUgc2hhMzg0IGJhbmsgaXMgYXZhaWxh
YmxlCitpZiBbICIkKHRwbTJfZ2V0Y2FwIHBjcnMgfCBncmVwIHNoYTM4NCkiICE9ICIiIF07IHRo
ZW4KKyAgICB3aXRoX3NoYTM4ND10cnVlCitmaQorCiAjIEV4dGVuZCBQQ1IgMAogdHBtMl9wY3Jl
eHRlbmQgMDpzaGEyNTY9JChlY2hvICJ0ZXN0MCIgfCBzaGEyNTZzdW0gfCBjdXQgLWQgJyAnIC1m
IDEpIHx8IGV4aXQgOTkKK2lmIFsgIiR7d2l0aF9zaGEzODR9IiA9ICJ0cnVlIiBdOyB0aGVuCisg
ICAgdHBtMl9wY3JleHRlbmQgMDpzaGEzODQ9JChlY2hvICJ0ZXN0MCIgfCBzaGEzODRzdW0gfCBj
dXQgLWQgJyAnIC1mIDEpIHx8IGV4aXQgOTkKK2ZpCiAKICMgRXh0ZW5kIFBDUiAxCiB0cG0yX3Bj
cmV4dGVuZCAxOnNoYTI1Nj0kKGVjaG8gInRlc3QxIiB8IHNoYTI1NnN1bSB8IGN1dCAtZCAnICcg
LWYgMSkgfHwgZXhpdCA5OQoraWYgWyAiJHt3aXRoX3NoYTM4NH0iID0gInRydWUiIF07IHRoZW4K
KyAgICB0cG0yX3BjcmV4dGVuZCAxOnNoYTM4ND0kKGVjaG8gInRlc3QxIiB8IHNoYTM4NHN1bSB8
IGN1dCAtZCAnICcgLWYgMSkgfHwgZXhpdCA5OQorZmkKIAogdHBtMl9zZWFsX3Vuc2VhbCgpIHsK
ICAgICBzcmtfYWxnPSIkMSIKICAgICBoYW5kbGVfdHlwZT0iJDIiCiAgICAgc3JrX3Rlc3Q9IiQz
IgorICAgIHBjcl9iYW5rPSIkNCIKIAogICAgIGdydWJfc3JrX2FsZz0ke3Nya19hbGd9CiAKQEAg
LTE3MCw3ICsxODIsNyBAQCB0cG0yX3NlYWxfdW5zZWFsKCkgewogCS0tYWN0aW9uPWFkZCBcCiAJ
LS1wcm90ZWN0b3I9dHBtMiBcCiAJLS10cG0ya2V5IFwKLQktLXRwbTItYmFuaz1zaGEyNTYgXAor
CS0tdHBtMi1iYW5rPSIke3Bjcl9iYW5rfSIgXAogCS0tdHBtMi1wY3JzPTAsMSBcCiAJLS10cG0y
LWtleWZpbGU9IiR7bHVrc2tleWZpbGV9IiBcCiAJLS10cG0yLW91dGZpbGU9IiR7c2VhbGVka2V5
fSIgfHwgcmV0PSQ/CkBAIC0yMjgsNiArMjQwLDcgQEAgRU9GCiB0cG0yX3NlYWxfdW5zZWFsX252
KCkgewogICAgIGhhbmRsZV90eXBlPSIkMSIKICAgICBrZXlfdHlwZT0iJDIiCisgICAgcGNyX2Jh
bms9IiQzIgogCiAgICAgZXh0cmFfb3B0PSIiCiAgICAgZXh0cmFfZ3J1Yl9vcHQ9IiIKQEAgLTI0
MSw3ICsyNTQsNyBAQCB0cG0yX3NlYWxfdW5zZWFsX252KCkgewogICAgIGlmIFsgIiRrZXlfdHlw
ZSIgPSAidHBtMmtleSIgXTsgdGhlbgogCWV4dHJhX29wdD0iLS10cG0ya2V5IgogICAgIGVsc2UK
LQlleHRyYV9ncnViX29wdD0iLS1wY3JzPTAsMSIKKwlleHRyYV9ncnViX29wdD0iLS1wY3JzPTAs
MSAtYiAke3Bjcl9iYW5rfSIKICAgICBmaQogCiAgICAgZ3J1Yl9jZmc9JHt0cG0ydGVzdGRpcn0v
dGVzdGNhc2UuY2ZnCkBAIC0yNTEsNyArMjY0LDcgQEAgdHBtMl9zZWFsX3Vuc2VhbF9udigpIHsK
IAktLXRwbTItZGV2aWNlPSIke3RwbTJkZXZ9IiBcCiAJLS1hY3Rpb249YWRkIFwKIAktLXByb3Rl
Y3Rvcj10cG0yIFwKLQktLXRwbTItYmFuaz1zaGEyNTYgXAorCS0tdHBtMi1iYW5rPSIke3Bjcl9i
YW5rfSIgXAogCS0tdHBtMi1wY3JzPTAsMSBcCiAJLS10cG0yLWtleWZpbGU9IiR7bHVrc2tleWZp
bGV9IiBcCiAJLS10cG0yLW52aW5kZXg9IiR7bnZfaW5kZXh9IiB8fCByZXQ9JD8KQEAgLTI5Mywx
MyArMzA2LDE2IEBAIEVPRgogCiAjIFRlc3RjYXNlcyBmb3IgU1JLIG1vZGUKIGRlY2xhcmUgLWEg
c3JrdGVzdHM9KCkKLXNya3Rlc3RzKz0oImRlZmF1bHQgdHJhbnNpZW50IG5vX2ZhbGxiYWNrX3Ny
ayIpCi1zcmt0ZXN0cys9KCJSU0EgdHJhbnNpZW50IG5vX2ZhbGxiYWNrX3NyayIpCi1zcmt0ZXN0
cys9KCJFQ0MgdHJhbnNpZW50IG5vX2ZhbGxiYWNrX3NyayIpCi1zcmt0ZXN0cys9KCJSU0EgcGVy
c2lzdGVudCBub19mYWxsYmFja19zcmsiKQotc3JrdGVzdHMrPSgiRUNDIHBlcnNpc3RlbnQgbm9f
ZmFsbGJhY2tfc3JrIikKLXNya3Rlc3RzKz0oIlJTQSB0cmFuc2llbnQgZmFsbGJhY2tfc3JrIikK
LXNya3Rlc3RzKz0oIkVDQyB0cmFuc2llbnQgZmFsbGJhY2tfc3JrIikKK3Nya3Rlc3RzKz0oImRl
ZmF1bHQgdHJhbnNpZW50IG5vX2ZhbGxiYWNrX3NyayBzaGEyNTYiKQorc3JrdGVzdHMrPSgiUlNB
IHRyYW5zaWVudCBub19mYWxsYmFja19zcmsgc2hhMjU2IikKK3Nya3Rlc3RzKz0oIkVDQyB0cmFu
c2llbnQgbm9fZmFsbGJhY2tfc3JrIHNoYTI1NiIpCitzcmt0ZXN0cys9KCJSU0EgcGVyc2lzdGVu
dCBub19mYWxsYmFja19zcmsgc2hhMjU2IikKK3Nya3Rlc3RzKz0oIkVDQyBwZXJzaXN0ZW50IG5v
X2ZhbGxiYWNrX3NyayBzaGEyNTYiKQorc3JrdGVzdHMrPSgiUlNBIHRyYW5zaWVudCBmYWxsYmFj
a19zcmsgc2hhMjU2IikKK3Nya3Rlc3RzKz0oIkVDQyB0cmFuc2llbnQgZmFsbGJhY2tfc3JrIHNo
YTI1NiIpCitpZiBbICIke3dpdGhfc2hhMzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgorICAgIHNya3Rl
c3RzKz0oImRlZmF1bHQgdHJhbnNpZW50IG5vX2ZhbGxiYWNrX3NyayBzaGEzODQiKQorZmkKIAog
ZXhpdF9zdGF0dXM9MAogCkBAIC0zMTksOSArMzM1LDEzIEBAIGRvbmUKIAogIyBUZXN0Y2FzZXMg
Zm9yIE5WIGluZGV4IG1vZGUKIGRlY2xhcmUgLWEgbnZ0ZXN0cz0oKQotbnZ0ZXN0cys9KCJwZXJz
aXN0ZW50IHJhdyIpCi1udnRlc3RzKz0oIm52aW5kZXggcmF3IikKLW52dGVzdHMrPSgibnZpbmRl
eCB0cG0ya2V5IikKK252dGVzdHMrPSgicGVyc2lzdGVudCByYXcgc2hhMjU2IikKK252dGVzdHMr
PSgibnZpbmRleCByYXcgc2hhMjU2IikKK252dGVzdHMrPSgibnZpbmRleCB0cG0ya2V5IHNoYTI1
NiIpCitpZiBbICIke3dpdGhfc2hhMzg0fSIgPSAidHJ1ZSIgXTsgdGhlbgorICAgIG52dGVzdHMr
PSgicGVyc2lzdGVudCByYXcgc2hhMzg0IikKKyAgICBudnRlc3RzKz0oIm52aW5kZXggdHBtMmtl
eSBzaGEzODQiKQorZmkKIAogZm9yIGkgaW4gIiR7IW52dGVzdHNbQF19IjsgZG8KICAgICB0cG0y
X3NlYWxfdW5zZWFsX252ICR7bnZ0ZXN0c1skaV19IHx8IHJldD0kPwotLSAKMi40My4wCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
