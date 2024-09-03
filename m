Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98D4BCD37AA
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 18:00:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slXoL-0007gs-Uj; Tue, 03 Sep 2024 13:59:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXoA-0007du-3N
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:14 -0400
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXo7-00085r-C3
 for grub-devel@gnu.org; Tue, 03 Sep 2024 13:59:13 -0400
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-53349d3071eso7407553e87.2
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 10:59:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725386348; x=1725991148; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mWL1r03pqqKgb/Qi8DxP8bu4kzDwlj0IBsHmH0BqmOk=;
 b=fLXUoFWhFuj7gqs7doJnK9LcFu6qZAj2W2BAt0E5lJDzr5/EigOLVBMweVRc6NEvvu
 AB74WMCToneYuH2YtGk6elbBKYYrgjgfAlP4X9NdSeViwdzg23PbI6vTlEowdPwY1Pm/
 Z8FbFEXQydn8JfVfNFqsLiUAZjwG6dev9Iko7VZ11Q7frqyM4Ahm+N1gyGJVMWCarb1X
 Jl/RHu9JYEWmqCXJswBPBPedqcojiIT+6rbSG//DjdXMbFDVSkOX1RHOVMWn8mc7/ZaO
 SQ8X+wG1oLM/1A3HGbZOK7gkZtkosHtgTaivdwkD+WiFTJ+wHdJGyr2t4xhGVdID/5Gd
 Rgog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725386348; x=1725991148;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mWL1r03pqqKgb/Qi8DxP8bu4kzDwlj0IBsHmH0BqmOk=;
 b=RjZiDE/bni9OIIX+R5XPpG2pd+Cn4YSmQLnhEmWzNUgaa7qIcUIzkZ03JrsezfqXdc
 XkDCn2QQzSMxJhuDwZlKo/hqVqdUarUPDg4HGtSrLuHKLG62/A084ZY5k6a3HPFBZ/eg
 5UA3FutHQ8dtjRNYShvp0EKUlwBwGTnZFNxB61eshyjdRe0rVa1kXGLZfxTau5SEtrnp
 Q8P5nazyj4qcYFbxx3fFEnUO/uCglSyo0cXhvlJAS42tN2IdqxFGnL0svnJPqBPxwj/C
 6FKXTqKQnF1GU0qCSbDQct0qxtuwWpB8mv3d3/1roi0Qn5FoIiW+p5DJAwWFrqmuazYx
 hHbA==
X-Gm-Message-State: AOJu0YyDk5rah3r52qghgWGFvZXqpzkus81w27IFU0XjmI1tA2qsUpS4
 0LfSO9CWxFTmA4MUQqxo5AsWn7YboCfmnzGKPdQqo/0bssG3TI6wIjG0Qb5m6A4=
X-Google-Smtp-Source: AGHT+IHXPLDytwP1hYkXVD8G0gbSIzfloay82PQ7bqXHewCtfgf6jge/0iecgDBHAT6iDKbFE2vU3g==
X-Received: by 2002:a05:6512:1196:b0:52e:9b68:d2da with SMTP id
 2adb3069b0e04-53546af9ed1mr8769806e87.9.1725386348001; 
 Tue, 03 Sep 2024 10:59:08 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-53540827af9sm2112664e87.170.2024.09.03.10.59.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 10:59:07 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 4/7] configure: Add -mno-gpopt option
Date: Tue,  3 Sep 2024 20:58:49 +0300
Message-Id: <20240903175852.27019-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240903175852.27019-1-phcoder@gmail.com>
References: <20240903175852.27019-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2l0aG91dCBpdCBjb21waWxlciBnZW5lcmF0ZXMgR1BSRUwxNiByZWZlcmVuY2VzIHdoaWNoIGRv
IG5vdCB3b3JrCndpdGggb3VyIG1lbW9yeSBsYXlvdXQKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWly
IFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGNvbmZpZ3VyZS5hYyB8IDEyICsr
KysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggZmU1NDkzMjQ2Li5jM2Q5Mzk4YWIg
MTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAgLTgwMiw5ICs4
MDIsMjEgQEAgaWYgdGVzdCAieCR0YXJnZXRfY3B1IiA9IHhtaXBzIHx8IHRlc3QgIngkdGFyZ2V0
X2NwdSIgPSB4bWlwc2VsIDsgdGhlbgogICBpZiB0ZXN0ICJ4JGdydWJfY3ZfY2NfbWZsdXNoX2Z1
bmMiID0geHllczsgdGhlbgogICAgIFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tZmx1
c2gtZnVuYz1ncnViX3JlZF9oZXJyaW5nIgogICBmaQorCisgIEFDX0NBQ0hFX0NIRUNLKFt3aGV0
aGVyIC1tbm8tZ3BvcHQgd29ya3NdLCBbZ3J1Yl9jdl9jY19tbm9fZ3BvcHRdLCBbCisgICAgQ0ZM
QUdTPSIkVEFSR0VUX0NGTEFHUyAtbW5vLWdwb3B0IC1XZXJyb3IiCisgICAgQUNfQ09NUElMRV9J
RkVMU0UoW0FDX0xBTkdfUFJPR1JBTShbW11dLCBbW11dKV0sCisgICAgICAgIFtncnViX2N2X2Nj
X21ub19ncG9wdD15ZXNdLAorCVtncnViX2N2X2NjX21ub19ncG9wdD1ub10pCisgIF0pCisKKyAg
aWYgdGVzdCAieCRncnViX2N2X2NjX21ub19ncG9wdCIgPSB4eWVzOyB0aGVuCisgICAgVEFSR0VU
X0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW1uby1ncG9wdCIKKyAgZmkKIGZpCiAKIAorCiAjIEZv
cmNlIG5vIGFsaWdubWVudCB0byBzYXZlIHNwYWNlIG9uIGkzODYuCiBpZiB0ZXN0ICJ4JHRhcmdl
dF9jcHUiID0geGkzODY7IHRoZW4KICAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLWZh
bGlnbi1mdW5jdGlvbnM9MSIKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
