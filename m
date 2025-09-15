Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99F14CAC58E
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 09:11:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy5DK-0003sp-Ou; Mon, 15 Sep 2025 05:09:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5DH-0003sG-JI
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:31 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1uy5Cz-0005Oa-18
 for grub-devel@gnu.org; Mon, 15 Sep 2025 05:09:31 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3e9a9298764so927695f8f.2
 for <grub-devel@gnu.org>; Mon, 15 Sep 2025 02:09:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757927347; x=1758532147; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=YHG6GOO00uZY7qZwHRGrHag13qd97sQzFgiQE6VljOI=;
 b=Cd9KzCuS3RJtz6OUkSwsvCq+3sy4VE5HkNE8fsfnSO/97/fTZcFKVtbEe/IT4U6Nel
 VlXGL/vDR7bNsDN8DJcerL9osDLbOwAcU+QaSrOVqDiB+wc1Vw3HYtswkEvGD9CHayih
 PFJ8bs8q1LvH8WfnzD5LvhJJJVrKL0TO/ryUzuTwqnk+gWEZjdbzKgI89nEYgKwjB9iW
 RLcZPxvc5/ksPGb/7gOLePgHcSK5IHN4at30ya1yrd9PoOVuc4+gBrINhUFqi3LWfo3X
 c91ZNFSmcTqMouGwsaL7/yGnmVQdX/TAOPWVcvjVSmhBFhWaHVKBAEPiq+qz7+o6YC8l
 liEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757927347; x=1758532147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=YHG6GOO00uZY7qZwHRGrHag13qd97sQzFgiQE6VljOI=;
 b=Plx9pT9kCgj+RrErHglMt7EFPobU/7dLsykNH4GT2qY8ZUZ565Yv2Qf4va95+qk6CR
 d3PJTytZHnYFwbONMmZcmvZQkve1wp7m5UAagysKZskz2UO8SxZvIS24KJFD80ojVUQn
 L5xt7XDbIfwDWIJdXNQWqcDoL3r41uTeTXQq+d1iEv00vRTxeI30sjvuti2TVnYoM4dE
 4gV1FqUYwOP9F+geHBSltmMvL5LE0BAehHLaSFGEDur8OSeMAMvi2jsEeo5YeTUZGdSb
 ZI9WbI21JVOd7ViVGbJRXR5LhE7vkgFK0aH3Q2EqSjLBHYHheluq4Sl4CtAvHC5pwq8A
 hSoQ==
X-Gm-Message-State: AOJu0YygAUqFrZzyuriSpL39CMvzk3XOTpSNhUM2tNjzrBla2f5MrySy
 1dcZK/VlDtm1BtZhp/bzocyB8lhlQpte+VOQTLhXcxMPBu8qa94HnGpSdyAvQLnQwlIUf9u1ZPl
 zBgWY
X-Gm-Gg: ASbGncvmlScxvXYRc0aCaYcp2DGu8WZfNf4rTKS+3hnUbdpLl3CdD4+x28IYJmbGecA
 j+lAJHeLYkFoQjsbI1LCLDrnQ5slLgNqIb3VE7fgioqjoASttzepha7LrZ6A7hAUnicCoAAlOPc
 Zfm2PsNApFblT+pFW8H4SOGocNETdx4jB+4m2w59+sUIQ5TTa8+xG3cxntA+zF2m4JhMHG/+hlF
 Qt2ybNV9qnwAP1QwQ1pPdxfSLDVvskL6LLcKcpcFg/N1fQOqquRswYdB0cqNxlGVOFcmWojkAd0
 NHZShQYgQN0ErgdAgYwwO5NRVyk4DrR2zDDgeZe/cfaXMC37xI9mPHcUrBc2l6r3JV2QP5DJWXb
 ZEnMdovo91wOtuBnW6Jc4Ebl1lXL6fhLTaptSDcZhG+pL5K/ICodm4GIUgXuwrbTCV6AKnKP7DT
 2ga8Oj6BQ+4kdHN4ejmEm2UYJn7w==
X-Google-Smtp-Source: AGHT+IEyBrspP3RiKO6R+1ReECcRemaHZX9VFWYeoWHalSYCh1FUMglZiPvJgkHMe8fF/PDGu3uEBQ==
X-Received: by 2002:a05:6000:4211:b0:3e9:b7a5:5dd9 with SMTP id
 ffacd0b85a97d-3e9b7a56f11mr3380063f8f.31.1757927346370; 
 Mon, 15 Sep 2025 02:09:06 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1db4-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1db4:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-32dfcf91b87sm7860221a91.10.2025.09.15.02.09.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Sep 2025 02:09:05 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 5/9] util/grub-editenv: wire unset_variables to optional
 fs_envblk
Date: Mon, 15 Sep 2025 17:08:44 +0800
Message-ID: <20250915090848.131937-6-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250915090848.131937-1-mchang@suse.com>
References: <20250915090848.131937-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=mchang@suse.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCB1cGRhdGVzIHVuc2V0X3ZhcmlhYmxlcyBzbyB0aGF0IHJlbW92YWxzIGFyZSBh
bHNvIGFwcGxpZWQgdG8KdGhlIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIHdoZW4gaXQgaXMg
cHJlc2VudC4gVGhlIGNvZGUgb3BlbnMgdGhlCmV4dGVybmFsIGJsb2NrLCBkZWxldGVzIHRoZSBz
YW1lIG5hbWVkIGtleXMgdGhlcmUsIGFuZCB0aGVuIHdyaXRlcyB0aGUKZXh0ZXJuYWwgYmxvY2sg
YmFjayB1c2luZyBmc19lbnZibGtfd3JpdGUuIFRoZSBmaWxlIGJhc2VkIGVudmJsayBpcwpzdGls
bCB1cGRhdGVkIGFuZCB3cml0dGVuIGFzIGJlZm9yZS4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
Q2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KLS0tCiB1dGlsL2dydWItZWRpdGVudi5jIHwgMTQgKysr
KysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0
IGEvdXRpbC9ncnViLWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggZDQ3YWRl
YjVlLi41ZmUyNDBjNDIgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIvdXRp
bC9ncnViLWVkaXRlbnYuYwpAQCAtNDc2LDE4ICs0NzYsMzIgQEAgc3RhdGljIHZvaWQKIHVuc2V0
X3ZhcmlhYmxlcyAoY29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsK
ICAgZ3J1Yl9lbnZibGtfdCBlbnZibGs7CisgIGdydWJfZW52YmxrX3QgZW52YmxrX2ZzID0gTlVM
TDsKIAogICBlbnZibGsgPSBvcGVuX2VudmJsa19maWxlIChuYW1lKTsKKworICBpZiAoZnNfZW52
YmxrICE9IE5VTEwpCisgICAgZW52YmxrX2ZzID0gZnNfZW52YmxrLT5vcHMtPm9wZW4gKGVudmJs
ayk7CisKICAgd2hpbGUgKGFyZ2MpCiAgICAgewogICAgICAgZ3J1Yl9lbnZibGtfZGVsZXRlIChl
bnZibGssIGFyZ3ZbMF0pOwogCisgICAgICBpZiAoZW52YmxrX2ZzICE9IE5VTEwpCisJZ3J1Yl9l
bnZibGtfZGVsZXRlIChlbnZibGtfZnMsIGFyZ3ZbMF0pOworCiAgICAgICBhcmdjLS07CiAgICAg
ICBhcmd2Kys7CiAgICAgfQogCiAgIHdyaXRlX2VudmJsayAobmFtZSwgZW52YmxrKTsKICAgZ3J1
Yl9lbnZibGtfY2xvc2UgKGVudmJsayk7CisKKyAgaWYgKGVudmJsa19mcyAhPSBOVUxMKQorICAg
IHsKKyAgICAgIGZzX2VudmJsay0+b3BzLT53cml0ZSAoZW52YmxrX2ZzKTsKKyAgICAgIGdydWJf
ZW52YmxrX2Nsb3NlIChlbnZibGtfZnMpOworICAgIH0KIH0KIAogc3RhdGljIGJvb2wKLS0gCjIu
NTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
