Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8C4F8EF99EB
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:07:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr46u-0007Eu-0h; Fri, 13 Feb 2026 20:06:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46s-0007EU-LA
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:10 -0500
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46r-0004To-5G
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:10 -0500
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-8c70ce93afaso158362185a.0
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031168; x=1771635968; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AoLaOeEKp2bX7DJc0ABeB2w2ytYE/wxea5cZKxmRU80=;
 b=JlFWAOG2SabQEu/B7wfNwWDTJvya5kmaq3lselPf4QtFgx0QPe38qBf2Jki+Q4vIUN
 t75G+xBUxyx489lnGhaRINLTDVVl8ksIiHi5zBeH8qg1vWY0X9jkWCUyF/UpNwhzTaz6
 tZslCbP8KSFNzv5stg8D3UTOZuyGzzXCTknMnAzERN8KkPeNTdJEELcAcqf9lPeIHfiA
 lGtMFn/BBkIQsJcWQqWuWWLi282Rqxcmz+XtGO5Sseail3pTJcyG71bFBw0zfIR2YRYZ
 qHD4TUQEGsRDp71rEgapGN1/kXTGbS1DV9mKp8tiVsmgSQ5f/Fzaqt9NaSDqe5Hgg6Ss
 aYZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031168; x=1771635968;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=AoLaOeEKp2bX7DJc0ABeB2w2ytYE/wxea5cZKxmRU80=;
 b=OK13UAMvnHm7LvBsO0YJscSQPpoXbLUkHTlLa0nfkJ1utcE6ID07y/rB+BtqieGFCj
 TAZ+yytKRYYhJcTF/TQRoWLc+CW5Eb2IeTePO4GE/wyJJwHphrZ4YOmHRfXlhoDw4b/N
 pCmF49SDdTVjxNJ9hzU/JlCwIMdaETib81P898rFdjs8N5zANxgxKA+ZilZRYknOtOB6
 ev0sU+zo2TYXEy0dyFKenMqGKxtwsWrzWI4KTKEt9+aSO6VHFXNB0SbIX2PXY8M9jeai
 pW8TM5YKeliRIM/XeOvAcvcpr9v6h/CvnMTy9ZJJAJwt9J+mL9OXz23Rq6um4m9ef2+O
 DAyA==
X-Gm-Message-State: AOJu0YwkUYRNklm+XRIeAiNw+MJDt0xeYAj83cqVIOM4HH0CgcHrLs4I
 CYWxoZZOMk5/HKKD5Jc8E6muZd/LgUkssZIQKJ90raq77+ujZ0GutRfmb/1+Ag==
X-Gm-Gg: AZuq6aLqziGw1jF3Ebo0UqSBeiksZXd8j9d1doVncdMI8HCSNJRphR0mUxAvhDMDA7N
 OezzQs6oKOUFtiqs/+Yfb6wGP0z1Y6pd1Un/o4sQtohtXlEeKQ5QSCI0N7IZ67U+1faE5HWfPPw
 FbEGu6vRBrmGQIXFBZ51/GPNIbjvvFl+RcrQFnTvqHup3bgYI5L2KkSme/2m7QFMclpB1SIEwcl
 btjcomrreOluZbvx5ZCYHAvn9//mySGVeEMeZMOo//aXYQmxwr8Bh7LZCSjg/s5aAo9ubvYCN99
 bvHENaxQmpawsqlZh3TXrwBROGZsgmCcM8NI1bE7wj1PkiHpKqoHVO3loeDFAGdJy8Ak38XlA7D
 jrl/IWGY9D8dlm3jBB0Lu22SfNJJr+iRnXMxo2saTlqFO8ddIEcwL7tGNtN8toXVIPXfNVikk8D
 VFQ1wGhTT+D1GbUA/dsnpuQAh2iO7UjblTxuE=
X-Received: by 2002:a05:620a:3705:b0:8b9:d540:5365 with SMTP id
 af79cd13be357-8cb422a6e1amr482494485a.39.1771031167982; 
 Fri, 13 Feb 2026 17:06:07 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8cb2b1f5669sm726160885a.34.2026.02.13.17.06.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:06:07 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 9/9] conf/i386-cygwin-img.lds: Update to use
 _grub_text_base symbol
Date: Fri, 13 Feb 2026 20:05:09 -0500
Message-ID: <054f370a15cfdb576ff6b4a191c6f8a895843336.1771028573.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

VGhpcyBwYXRjaCB1cGRhdGVzIGNvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcyB0byB1c2UgdGhlIF9n
cnViX3RleHRfYmFzZQpzeW1ib2wganVzdCBsaWtlIGNvbmYvaTM4Ni1wYy1rZXJuZWwubGRzLiBJ
dCBhbHNvIHVwZGF0ZXMgY29uZmlndXJlLmFjCnRvIGFjY291bnQgZm9yIHRoaXMgY2hhbmdlLgoK
U2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KLS0t
CiBjb25mL2kzODYtY3lnd2luLWltZy5sZHMgfCAxICsKIGNvbmZpZ3VyZS5hYyAgICAgICAgICAg
ICB8IDQgKystLQogMiBmaWxlcyBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvY29uZi9pMzg2LWN5Z3dpbi1pbWcubGRzIGIvY29uZi9pMzg2LWN5
Z3dpbi1pbWcubGRzCmluZGV4IDU3OGRhOTFiMC4uMjY5MzVjZTkyIDEwMDY0NAotLS0gYS9jb25m
L2kzODYtY3lnd2luLWltZy5sZHMKKysrIGIvY29uZi9pMzg2LWN5Z3dpbi1pbWcubGRzCkBAIC0y
LDYgKzIsNyBAQAogCiBTRUNUSU9OUwogeworICAuID0gX2dydWJfaW1hZ2VfYmFzZTsKICAgLnRl
eHQgOgogICB7CiAgICAgc3RhcnQgPSAuIDsKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2Nv
bmZpZ3VyZS5hYwppbmRleCA5NDIxOGUwMTQuLjYzNjdhZmRkYyAxMDA2NDQKLS0tIGEvY29uZmln
dXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTQ1Myw4ICsxNDUzLDggQEAgaWYgdGVzdCB4
JGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0geC1hcmNoLGkzODYgfHwgdGVzdCB4JGdy
dWJfY3ZfdGFyZ2V0X2MKICAgIFRBUkdFVF9JTUdfQ0ZMQUdTPSItc3RhdGljIgogICAgVEFSR0VU
X0lNR19MREZMQUdTPSctbm9zdGRsaWIgLXN0YXRpYyAtV2wsLXByZWxvYWQgLVdsLC1zZWdhbGln
biwyMCcKICAgIFRBUkdFVF9JTUdfTERGTEFHU19BQz0nLW5vc3RkbGliIC1zdGF0aWMgLVdsLC1w
cmVsb2FkIC1XbCwtc2VnYWxpZ24sMjAnCi0gICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwt
aW1hZ2VfYmFzZSIKLSAgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVF9BUkdfU0VQPSIsIgorICAgVEFS
R0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1kZWZzeW0sX2dydWJfdGV4dF9iYXNlIgorICAgVEFS
R0VUX0lNR19CQVNFX0xET1BUX0FSR19TRVA9Ij0iCiAgICBUQVJHRVRfTERGTEFHU19PTERNQUdJ
Qz0iIgogZWxpZiB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQgPSB4LW1pMzg2
cGUgfHwgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0geC1taTM4NnBlcCA7
IHRoZW4KICAgVEFSR0VUX0FQUExFX0xJTktFUj0wCi0tIAoyLjUzLjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
