Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 93215C25B7C
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 17:32:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAYlP-00019t-9W; Fri, 24 May 2024 13:31:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAYlF-000138-0e
 for grub-devel@gnu.org; Fri, 24 May 2024 13:31:26 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAYlC-0003Oh-ME
 for grub-devel@gnu.org; Fri, 24 May 2024 13:31:19 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2e95a7545bdso13549331fa.2
 for <grub-devel@gnu.org>; Fri, 24 May 2024 10:31:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716571876; x=1717176676; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zxfRWHQEVRy8sfeCm6UpT6cz4ZyAdqqBdKRc19pmJb4=;
 b=knZexzXjgq+8gSOL2AQutI3NJuAc6kVup5HfIgbYCq028tzTVkvKHFDmvnUI8AsxKk
 //IJ93uQ8PIpoYLw4TbE51qU/CHNlmUQIlgcUML7g9IUTaedcDX2rb6vpuan9fjAXsOf
 nMVe/IZqgn7xWZ2lDgtWVpLnhxU9L/eGz2+lkUvidHef9JWenXowf1+ghSo/mC/fOD9O
 krpBYUASItsYhVu0RJyYn3j4+yfS0YLKCJXb0iU7xFS4vXL8P5G98dsI0CCL8lgv7B2e
 UkhYk4fn9lRW5VT1qKeewVaNFMsLAbnZNgVLk9ZUFp8NIjnzQ6QoUJMOkg1bfPZCTik/
 +bew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716571876; x=1717176676;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zxfRWHQEVRy8sfeCm6UpT6cz4ZyAdqqBdKRc19pmJb4=;
 b=EPbjSk+Qr/+oVw4y8oBChPnGZDwT0cx24QBpK2jKTwFIlUXruRYaeSCJIwpBGZGriw
 oyGmfD4YzCIl27RGAl7kk7QupKZQtRLtHz/eeTg3ltUhCfWAfZ1O5RAnseTxLmZk3H+a
 RtKhF12BistyA3qxFluYBkS5V1Xhkf7vjmPNG071zMZvN+YJTMwrsJ333E0grK3ixBKa
 XHZlwk/AaQZHNRMICGa46d7jdtU9VKUm9cSf7GRWlL+46wJzbkDowBekzQCKidDs1nWu
 RAwnrl3qh847hALvLtUCjH8mcG4kLnJjVPMsGoPiEeV8Bl7MNMfJveWv45JOIcJqvO80
 Ia7Q==
X-Gm-Message-State: AOJu0YxON34pYy8BxoPRHarwnZv0x5LGIOfXdmviqQFIkWpEc3cmyc4a
 lzRALsbyuFLvbI8N8XEGgVCXsH1CYDUS4LaKdX6dGyCIV3Fogp3Tj/fJD0DkIiiZfA==
X-Google-Smtp-Source: AGHT+IEWLg7af7agiLI/HFv7l0XfPaGY7T6dExONO9L5PphsXgLbVZEu+yZn0ekqs2jLzXIf6bwuag==
X-Received: by 2002:a2e:6e0d:0:b0:2e8:75b8:fb12 with SMTP id
 38308e7fff4ca-2e95b096d3cmr19424521fa.18.1716571875945; 
 Fri, 24 May 2024 10:31:15 -0700 (PDT)
Received: from localhost ([188.170.77.95]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2e95be01aecsm2721011fa.109.2024.05.24.10.31.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 10:31:15 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v3 5/5] keccak: Disable acceleration with SSE asm
Date: Fri, 24 May 2024 20:30:06 +0300
Message-Id: <20240524173007.988-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240524173007.988-1-phcoder@gmail.com>
References: <20240524173007.988-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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

LS0tCiAuLi4vbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAyX2tlY2Nha19zc2UuZGlmZiAgfCAxOSAr
KysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKQogY3Jl
YXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2Fr
X3NzZS5kaWZmCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8w
Ml9rZWNjYWtfc3NlLmRpZmYgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAyX2tl
Y2Nha19zc2UuZGlmZgpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjk4MGVi
YjJiNwotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMv
MDJfa2VjY2FrX3NzZS5kaWZmCkBAIC0wLDAgKzEsMTkgQEAKK2NvbW1pdCBiMGNmMDYyNzFkYTVm
ZTIwMzYwOTUzYTUzYTQ3YzY5ZGE4OTY2OWNkCitBdXRob3I6IFZsYWRpbWlyIFNlcmJpbmVua28g
PHBoY29kZXJAZ21haWwuY29tPgorRGF0ZTogICBTdW4gQXByIDcgMDY6MzM6MTEgMjAyNCArMDMw
MAorCisgICAga2VjY2FrOiBEaXNhYmxlIGFjY2VsZXJhdGlvbiB3aXRoIFNTRSBhc20KKworZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhlci9rZWNjYWsuYyBiL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0L2NpcGhlci9rZWNjYWsuYworaW5kZXggMTFlNjRiM2U3Li44YjU3
MDI2M2IgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9jaXBoZXIva2VjY2Fr
LmMKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhlci9rZWNjYWsuYworQEAgLTI1
MSw3ICsyNTEsNyBAQCBrZWNjYWtfYWJzb3JiX2xhbmUzMmJpKHUzMiAqbGFuZSwgdTMyIHgwLCB1
MzIgeDEpCisgLyogQ29uc3RydWN0IGdlbmVyaWMgNjQtYml0IGltcGxlbWVudGF0aW9uLiAqLwor
ICNpZmRlZiBVU0VfNjRCSVQKKyAKKy0jaWYgX19HTlVDX18gPj0gNCAmJiBkZWZpbmVkKF9feDg2
XzY0X18pCisrI2lmIF9fR05VQ19fID49IDQgJiYgZGVmaW5lZChfX3g4Nl82NF9fKSAmJiAwCisg
Cisgc3RhdGljIGlubGluZSB2b2lkIGFic29yYl9sYW5lczY0XzgodTY0ICpkc3QsIGNvbnN0IGJ5
dGUgKmluKQorIHsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
