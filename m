Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D8EBCA101E
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 00:23:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skuqa-00011O-C2; Sun, 01 Sep 2024 20:23:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqZ-00011E-EO
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:07 -0400
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqX-0005aJ-TU
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:07 -0400
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-53346132365so4517458e87.1
 for <grub-devel@gnu.org>; Sun, 01 Sep 2024 17:23:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725236583; x=1725841383; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mWL1r03pqqKgb/Qi8DxP8bu4kzDwlj0IBsHmH0BqmOk=;
 b=HIHmHdRYiqNDkXBF2Nh8efVkspbefWXBdqwnR7zVRZlGNeR+nQaDKWdO+8vv0cc004
 hn8hHesZ41wAD0bN1gQ5QH67afTysEK5eIz1tZHxTbBQWsdlF68n8VaV901Qn8JtEKun
 bJ1Ssgtz9r9h/iRJAfAtDvhuO0aIg6zS69YAo3VXQxJASKMEKV159N3AyChcTHfZDfKQ
 Dmh+CcEq6aEAk2tcaaP/O/DySpkeZR/4KoynfxsBIMEWwVgt7h4Qh850ZoScUVsceTI7
 YzxygQLZV7/I8B4m23JVW8veznKHa/AgJy2CES4Lm6qCj2OcbXq+AhNuQ6RWTOtVtpuU
 yUZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725236583; x=1725841383;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mWL1r03pqqKgb/Qi8DxP8bu4kzDwlj0IBsHmH0BqmOk=;
 b=pj5rzU3iwL7a7d1hiQnW+LkTc8fU6MrfdGv+HigE4h72Tu0PMltLLpwYHvxs8u2LVx
 sxlnIKstJrPpAOh+Nj+OjpmHfklAVB1dhVoJUJfHmrZvV5/wi5FoxRH37IVlUDpJdW3b
 aSX5UOnp/TGjxOyLBNA3Idyt1EZf9HkkWowDhw89UWqDU3pJnPlk0Vl+5vS9yR5ueDOZ
 5Jx7Ysp1WrX+DPgDf+54zePCfq1b3FyOHdSDq3gNqUH3ABMdqbIl2Sex3jrfWuGBfcR6
 4uYd20A7mLWuMTxFAFqNEw1njyJK4Kc6GxSTXsxG96RS4GoCCmZq3g+nbrW2tDDNkVEz
 pBUA==
X-Gm-Message-State: AOJu0YyrfzXFuQEPUouWmu3wCP1HxZ+rXjA2qhKAyGIbZfh9fcw8RWRk
 O+lNQ039McoBJto4As2GZjt/n09mc+DHnNF1EW2PUwqp4ekWOepVF75YkQ==
X-Google-Smtp-Source: AGHT+IE/EIYjQW6/5H/9UP/oW5Trb1T23QcF7CxeLMyWlb/nIH4C5FnDmgeQP09nuGf02vWFFMyyow==
X-Received: by 2002:a05:6512:3ca3:b0:533:97b:e26e with SMTP id
 2adb3069b0e04-53546a5de53mr5504285e87.0.1725236582937; 
 Sun, 01 Sep 2024 17:23:02 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5354079b8f9sm1398577e87.46.2024.09.01.17.23.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 01 Sep 2024 17:23:01 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 4/6] configure: Add -mno-gpopt option
Date: Mon,  2 Sep 2024 03:22:52 +0300
Message-Id: <20240902002254.1008-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240902002254.1008-1-phcoder@gmail.com>
References: <20240902002254.1008-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x130.google.com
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
