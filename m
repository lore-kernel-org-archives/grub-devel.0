Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F76ECCA470
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:20:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kwG-0007w7-4M; Thu, 09 Oct 2025 03:19:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kwA-0007t2-3U
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:44 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kw3-0000Nd-6q
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:41 -0400
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-639102bba31so1149869a12.2
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:19:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994370; x=1760599170; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=gWG0i+QxkIRKQfgm9vJ2VJWuyxr/dZqxXCcPdqg4Vfo=;
 b=IhZEHGWEfyvijTPCZPoHrjC7G7gWwV6mzYxzl3l4/wa7q9OUHYWsq4rgvrSZCzj3ns
 yCfTRD/Fj2IHUB6/I3PV0CZvsrzDVktc9A2RKjP07nWm6+vu9aOk+BIneoQrQHiiAhrf
 LR8Oj3U1jjiE2geBFetYhs5mSBAhNNDFiyP01e4Kr2OMNJuWi94M8l9ePTcJgcopKPiO
 rohz9KHx2D1QCSuAiH8H7qNk1CIrFkWMjCbxGRpIuZhbPGTe6iPKpm5/22wMzx32Mhvs
 Eclaiq2QI++c5WymuvvvZJ/UaRTezI94oDuTSkhHecOk9eIW2+vvH5OZ2NZKOfGBc77E
 YAfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994370; x=1760599170;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=gWG0i+QxkIRKQfgm9vJ2VJWuyxr/dZqxXCcPdqg4Vfo=;
 b=L2HAoDe4C7pBsTfpKbSbIvQdpA+HfpLH6gDgiA33eSKJUrHHvOin425WliiuiW3qtp
 m9Lh9k7eLG8xKjPb91U5Y0Li+VxQ8RfA6eyyyVkF49xyMi0INo05hzRBOSOI4Kz4lEJY
 CnnBH95KAVwhlCZm4iOcQuTyb8SvnGTgsTlG3oJwjU7hG/OsyKuWHLLNIdr/yLU4f1BX
 Mn72vmn31uOsiidgdJt5y+vZQR8OkFVRxLEkAQ4dfpruoQLTTLyipehDHF2wL6+rGhV/
 2u9RSiH1KTk1lxF19LaFbWlnNB/gl2P9nJuIiH/RqCCRLBp29ZytdUNcKRVkrN1Ayqdp
 NNnA==
X-Gm-Message-State: AOJu0YzCa31uwW7IpJ55lg10/UZKhRMG/WIvqMKJh5tU1UIaIhw13Vd7
 FiSpuaF4Aq0lR9rD0RfqtlkyzHIBcpxq7vmWNUDS/KkZJogVfFmHRVnZMMxQ4zbJNm7VYnL3TIh
 8dy3M
X-Gm-Gg: ASbGnctoX0PLpAG5Decui4G+5o7nQw4Rw4Bv+RJ7w156gZ7HNjuf5lENdWy0S9WYRE2
 ntfAQ2c234SdcLm+fsVGegiOjAeBZtRBfWRUoCo99jaiNIQbfN7xAnMRxQJngQhFTvlqa2LwURX
 JIt6vOsbeXHNAgtDtPe1BiW72t88XGXtbz4xKxh4Oub/mIeLTMBaoqmmc4zv+iEyLeibxBuX2gA
 0LbHbAfZTxCb2lzM+WQDBjK740suFbRptV+WpjKgY3jx5mEmYx23Z3rASrtk6Zq+biGujr2vOEF
 iLAiKWryR2Iaw9EjkOIRUyjZ4e0UvzTkm0RIasbTNuoGzmi3zw3IO/E5s3h64Y2jlMuN8Z7HN82
 YZNRNfrqY2HOqDm2++6rD8kwwHvG4aOTazkmoEgusFZnEwVeiavAYgcS4ofiHx3CdXeN6LoqY81
 EK94N2yZ+uJvDpko7+CLUtJhvzm2YCFv3797GXtuJs4QTMJeY61w==
X-Google-Smtp-Source: AGHT+IH0Xrq+Bk+Zc/f8QyoNhkBzqhaXKL8SXSbY0zPUrG0hZC/NEyQdwG6bhSEgM7C1KNBhUcLJrw==
X-Received: by 2002:a05:6402:90c:b0:634:cb54:810e with SMTP id
 4fb4d7f45d1cf-639d5c57aa7mr5242068a12.31.1759994369618; 
 Thu, 09 Oct 2025 00:19:29 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 4fb4d7f45d1cf-639f3cdbf14sm1774966a12.26.2025.10.09.00.19.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:19:29 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 08/12] util/grub-editenv: wire unset_variables to optional
 fs_envblk
Date: Thu,  9 Oct 2025 15:18:41 +0800
Message-ID: <20251009071845.318828-9-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=mchang@suse.com; helo=mail-ed1-x536.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCB1cGRhdGVzIHVuc2V0X3ZhcmlhYmxlcygpIHNvIHRoYXQgcmVtb3ZhbHMgYXJl
IGFsc28gYXBwbGllZAp0byB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQgYmxvY2sgd2hlbiBpdCBp
cyBwcmVzZW50LiBUaGUgY29kZSBvcGVucyB0aGUKZXh0ZXJuYWwgYmxvY2ssIGRlbGV0ZXMgdGhl
IHNhbWUgbmFtZWQga2V5cyB0aGVyZSwgYW5kIHRoZW4gd3JpdGVzIHRoZQpleHRlcm5hbCBibG9j
ayBiYWNrIHVzaW5nIGZzX2VudmJsa193cml0ZSgpLiBUaGUgZmlsZSBiYXNlZCBlbnZibGsgaXMK
c3RpbGwgdXBkYXRlZCBhbmQgd3JpdHRlbiBhcyBiZWZvcmUuCgpTaWduZWQtb2ZmLWJ5OiBNaWNo
YWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29t
cGExM0BnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+Ci0tLQogdXRpbC9ncnViLWVkaXRlbnYuYyB8IDE0ICsrKysrKysrKysrKysrCiAx
IGZpbGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1l
ZGl0ZW52LmMgYi91dGlsL2dydWItZWRpdGVudi5jCmluZGV4IGJlYjJkZDRmYy4uNDU1YmIyNzU3
IDEwMDY0NAotLS0gYS91dGlsL2dydWItZWRpdGVudi5jCisrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52
LmMKQEAgLTQ4NywxOCArNDg3LDMyIEBAIHN0YXRpYyB2b2lkCiB1bnNldF92YXJpYWJsZXMgKGNv
bnN0IGNoYXIgKm5hbWUsIGludCBhcmdjLCBjaGFyICphcmd2W10pCiB7CiAgIGdydWJfZW52Ymxr
X3QgZW52YmxrOworICBncnViX2VudmJsa190IGVudmJsa19vbl9ibG9jayA9IE5VTEw7CiAKICAg
ZW52YmxrID0gb3Blbl9lbnZibGtfZmlsZSAobmFtZSk7CisKKyAgaWYgKGZzX2VudmJsayAhPSBO
VUxMKQorICAgIGVudmJsa19vbl9ibG9jayA9IGZzX2VudmJsay0+b3BzLT5vcGVuIChlbnZibGsp
OworCiAgIHdoaWxlIChhcmdjKQogICAgIHsKICAgICAgIGdydWJfZW52YmxrX2RlbGV0ZSAoZW52
YmxrLCBhcmd2WzBdKTsKIAorICAgICAgaWYgKGVudmJsa19vbl9ibG9jayAhPSBOVUxMKQorCWdy
dWJfZW52YmxrX2RlbGV0ZSAoZW52YmxrX29uX2Jsb2NrLCBhcmd2WzBdKTsKKwogICAgICAgYXJn
Yy0tOwogICAgICAgYXJndisrOwogICAgIH0KIAogICB3cml0ZV9lbnZibGsgKG5hbWUsIGVudmJs
ayk7CiAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGspOworCisgIGlmIChlbnZibGtfb25fYmxv
Y2sgIT0gTlVMTCkKKyAgICB7CisgICAgICBmc19lbnZibGstPm9wcy0+d3JpdGUgKGVudmJsa19v
bl9ibG9jayk7CisgICAgICBncnViX2VudmJsa19jbG9zZSAoZW52YmxrX29uX2Jsb2NrKTsKKyAg
ICB9CiB9CiAKIHN0YXRpYyBib29sCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
