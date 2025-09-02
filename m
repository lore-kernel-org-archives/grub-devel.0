Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86E5CCA1007
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 01:49:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utG7m-0003fZ-HE; Mon, 01 Sep 2025 21:47:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7j-0003e1-Uu
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:51 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7i-0007fS-A6
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:51 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3cdc54cabb1so1987881f8f.0
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 18:47:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756777668; x=1757382468; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=OAsiAw9F5r/D9YJ/rYFgdD3Pz/CTZkwtBk3hbPE9Z5A=;
 b=ZQKzyiUeUHw0e+VNJ+nOYW9Vvtavfn659OBpxcTIEDQZkcN+L4LYB62AigRPo88zTE
 LR017IJMXK/OMsNjBb85zdib6+TP9iiCnmr7TEo1ugw1fdn6/1w7cNOoGjnnv+Cs7pag
 aXFZFJODr6q53cgHwew7knBncIMydOFxoxbLczfWKKIt/Zs4sxFO9edZzw7hjhz2x+e/
 Xa+q6KA7BYjWqghKtSidjVNBm4kvrxRpWv48qrfWT4i7CFUgqen9ce9JjBJqhhJVeP/m
 lHGjltzq0ulmNqat3VyLDITSSs3t7WE9s5R6b2f1fHxT8ZA4SLUqQzXgbRrkts9DetFk
 9pNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756777668; x=1757382468;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=OAsiAw9F5r/D9YJ/rYFgdD3Pz/CTZkwtBk3hbPE9Z5A=;
 b=DPYzkZxmuoZ/UykpH8+QQDiZEekBvUxqwMM9NMi8TkbmMotwm2TGHIXhdCJ0SMa3Dq
 8o+/gOwreYYTTLoG0MaRI2hdu+QBc/6EV/wVID+B81h/huXoMbCxCJFNt3uG7N9Z/hbx
 HTYD8lZKqBQhuo3jbNViWPJHRJVpMtOW4KhBj5h/CGTDZN8wlHC8+1LMMENvI3lsPvmP
 ciCIrIVkdcUJ53s4SCrw8C0CWLhZn3elZtLYNJtYQlexxe1+eaH/kg88sRzDOpD+teNv
 8R0L5qm2dZknENKCfqaf0Dta3/FMoKgiAls86oSJ4un1Bo2YXNHpQCxGQoLXsn4MUMVD
 mY6g==
X-Gm-Message-State: AOJu0YwiiZTtZJ5nGtG52VrFYDgl+kHF7hJ6/mzFsp7Mf1xZ88uixzIv
 pKdufnohUkF8+fxQzxnm6JVgkViIOpHIi3sITTIUBvvdY8YW/cXPFrj/RM0x40+QHWovnkRIXfO
 MeEKM
X-Gm-Gg: ASbGncuKrTYHuBB8sy4xQLw6qj636Eoc0Hzbt7Ujaao1eT/0gw9dq74ucu3KQAJHFlf
 +BsuPwe9QgZA1J1OtP6IzQKzKYS9xKwox5mUh2oMjC1S5T/b9TgZbf51PwhUSC8CHJB4v9hdQH3
 /giWCSpSWHG6vv4TWITMO+s/vVUoFiJH9QdxMiuP5ecSOweM/lSStuQEZgAIMGegUCg0Cj8eds1
 NtcavCzZE3aAvMhf1xfG4oFzGaG6lLc2nxBv4IofD7Nhmc3KQpIJZls3qa7Kq6B6q4rZo8wBu+z
 2dORmnfblX7y44ngMLLQJBtmQl7lFuvMnAOoDkjwaSZqiWXLYN7qwT9dxl6a8/1Fqk+DLcDmJqc
 8BTSvnkawYBGE0MnSp+gpJHFcwpenTjv1lJmXs1OVI/0eosdsMDw9
X-Google-Smtp-Source: AGHT+IGNhbWAnBNJUDm6vjydobrX2MKXjtRWlYoiXlrNl2TWBz6+339/HpKy2OX2bFVu+XAr76Ps9g==
X-Received: by 2002:a05:6000:22c8:b0:3d5:a6a9:7d3e with SMTP id
 ffacd0b85a97d-3d5a6a98bebmr4171489f8f.4.1756777667881; 
 Mon, 01 Sep 2025 18:47:47 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7722a26a34fsm11574799b3a.6.2025.09.01.18.47.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 18:47:47 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 7/7] tests/tpm2_key_protector_test: Add a test for PCR
 Capping
Date: Tue,  2 Sep 2025 09:47:22 +0800
Message-ID: <20250902014722.27665-8-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902014722.27665-1-glin@suse.com>
References: <20250902014722.27665-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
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

QSB0ZXN0IGlzIGludHJvZHVjZWQgdG8gY2FwIFBDUiAxIGFuZCB0cmFjayB0aGUgUENSIDEgdmFs
dWUgYmVmb3JlIGFuZAphZnRlciBrZXkgdW5zZWFsaW5nLgoKU2lnbmVkLW9mZi1ieTogR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxp
bnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxp
bnV4LmlibS5jb20+Ci0tLQogdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gfCA2NSAr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDY1IGluc2Vy
dGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbiBi
L3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCmluZGV4IDFkODBkNWQyNi4uNWRkODZk
NmVlIDEwMDY0NAotLS0gYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgorKysgYi90
ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgpAQCAtMzA0LDYgKzMwNCw1OCBAQCBFT0YK
ICAgICBmaQogfQogCit0cG0yX3NlYWxfdW5zZWFsX2NhcCgpIHsKKyAgICBwY3JfYmFuaz0ic2hh
MjU2IgorCisgICAgb3JpZ2luYWxfcGNyMT0iJCh0cG0yX3BjcnJlYWQgJHtwY3JfYmFua306MSkg
fCB0YWlsIC0xIHwgY3V0IC1kJyAnIC1mNyIKKworICAgIGdydWJfY2ZnPSR7dHBtMnRlc3RkaXJ9
L3Rlc3RjYXNlLmNmZworCisgICAgIyBTZWFsIHRoZSBwYXNzd29yZCB3aXRoIGdydWItcHJvdGVj
dAorICAgIGdydWItcHJvdGVjdCBcCisJLS10cG0yLWRldmljZT0iJHt0cG0yZGV2fSIgXAorCS0t
YWN0aW9uPWFkZCBcCisJLS1wcm90ZWN0b3I9dHBtMiBcCisJLS10cG0ya2V5IFwKKwktLXRwbTIt
YmFuaz0iJHtwY3JfYmFua30iIFwKKwktLXRwbTItcGNycz0wLDEgXAorCS0tdHBtMi1rZXlmaWxl
PSIke2x1a3NrZXlmaWxlfSIgXAorCS0tdHBtMi1vdXRmaWxlPSIke3NlYWxlZGtleX0iIHx8IHJl
dD0kPworICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgorCWVjaG8gIkZhaWxlZCB0byBz
ZWFsIHRoZSBzZWNyZXQga2V5OiAke3JldH0iID4mMgorCXJldHVybiA5OQorICAgIGZpCisKKyAg
ICAjIFdyaXRlIHRoZSBUUE0gdW5zZWFsaW5nIHNjcmlwdCBhbmQgY2FwIFBDUiAxCisgICAgY2F0
ID4gIiR7Z3J1Yl9jZmd9IiA8PEVPRgorbG9vcGJhY2sgbHVrcyAoaG9zdCkke2x1a3NmaWxlfQor
dHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLVQgKGhvc3QpJHtzZWFsZWRrZXl9IC1jIDEKK2lmIGNy
eXB0b21vdW50IC1hIC0tcHJvdGVjdG9yIHRwbTI7IHRoZW4KKyAgICBjYXQgKGNyeXB0bzApKzEK
K2ZpCitFT0YKKworICAgICMgVGVzdCBUUE0gdW5zZWFsaW5nIHdpdGggdGhlIHNhbWUgUENSCisg
ICAgJHtncnVic2hlbGx9IC0tdGltZW91dD0ke3RpbWVvdXR9IC0tZW11LW9wdHM9Ii10ICR7dHBt
MmRldn0iIDwgIiR7Z3J1Yl9jZmd9IiA+ICIke3Rlc3RvdXRwdXR9IiB8fCByZXQ9JD8KKworICAg
IGlmIFsgIiR7cmV0fSIgLWVxIDAgXTsgdGhlbgorCWlmICEgZ3JlcCAtcSAiXiR7dnRleHR9JCIg
IiR7dGVzdG91dHB1dH0iOyB0aGVuCisJICAgIGVjaG8gImVycm9yOiB0ZXN0IG5vdCB2ZXJpZmll
ZCBbYGNhdCAke3Rlc3RvdXRwdXR9YF0iID4mMgorCSAgICByZXR1cm4gMQorCWZpCisgICAgZWxz
ZQorCWVjaG8gImdydWItZW11IGV4aXRlZCB3aXRoIGVycm9yOiAke3JldH0iID4mMgorCXJldHVy
biA5OQorICAgIGZpCisKKyAgICBjYXBwZWRfcGNyMT0iJCh0cG0yX3BjcnJlYWQgJHtwY3JfYmFu
a306MSkgfCB0YWlsIC0xIHwgY3V0IC1kJyAnIC1mNyIKKworICAgIGlmIFsgIiR7b3JpZ2luYWxf
cGNyMX0iID0gIiR7Y2FwcGVkX3BjcjF9IiBdOyB0aGVuCisJZWNobyAiZXJyb3I6IFBDUiAxIG5v
dCBjYXBwZWQiID4mMgorCXJldHVybiAxCisgICAgZmkKK30KKwogIyBUZXN0Y2FzZXMgZm9yIFNS
SyBtb2RlCiBkZWNsYXJlIC1hIHNya3Rlc3RzPSgpCiBzcmt0ZXN0cys9KCJkZWZhdWx0IHRyYW5z
aWVudCBub19mYWxsYmFja19zcmsgc2hhMjU2IikKQEAgLTM1Nyw0ICs0MDksMTcgQEAgZm9yIGkg
aW4gIiR7IW52dGVzdHNbQF19IjsgZG8KICAgICBmaQogZG9uZQogCisjIFRlc3RjYXNlIGZvciBQ
Q1IgQ2FwcGluZwordHBtMl9zZWFsX3Vuc2VhbF9jYXAgfHwgcmV0PSQ/CitpZiBbICIke3JldH0i
IC1lcSAwIF07IHRoZW4KKyAgICBlY2hvICJUUE0yIFtQQ1IgQ2FwcGluZ106IFBBU1MiCitlbGlm
IFsgIiR7cmV0fSIgLWVxIDEgXTsgdGhlbgorICAgIGVjaG8gIlRQTTIgW1BDUiBDYXBwaW5nXTog
RkFJTCIKKyAgICByZXQ9MAorICAgIGV4aXRfc3RhdHVzPTEKK2Vsc2UKKyAgICBlY2hvICJVbmV4
cGVjdGVkIGZhaWx1cmUgW1BDUiBDYXBwaW5nXSIgPiYyCisgICAgZXhpdCAke3JldH0KK2ZpCisK
IGV4aXQgJHtleGl0X3N0YXR1c30KLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
