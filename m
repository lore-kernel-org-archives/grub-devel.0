Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9100DCCD183
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:21:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kwb-00086A-V0; Thu, 09 Oct 2025 03:20:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kwE-0007wH-F6
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:48 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kw8-0000OD-0D
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:46 -0400
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-634a3327ff7so1232139a12.1
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:19:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994374; x=1760599174; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CPwaebI0D87rmqJ4eQgcEiYurCXfqs/8XvNJ46irkTc=;
 b=CFVqEkyuutDo1FKso0yBt4UzZdgvgAbyBALuebA8Ukd0zuxnLCT1l/2i0x+CXPUNrY
 B5rZXQzium0kU5gEJCgKlgFmgxSk5Z2Jbd/TEKMr8OT6rnOl3Cm6r2+Gl2+W1a4R840j
 V1NvXRrAjU5CvnW37g3u58o67Nv83W4hrnUIR5Qui4kv7iRy8iaOt2Q/jqSeSw/yEPSt
 f/XLbG4PHEGohY/YrDITH1Ax0OmIp9pAEtlNADRR+LD+uBn3GHF6c1SNJFTFXen+EZ9C
 UcnRF2Y8TY7E7XB+z3GEyjcdasn4PyiYywmAod+apaC1wutjAnkub80OxrsIg6dIZEiy
 6xmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994374; x=1760599174;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CPwaebI0D87rmqJ4eQgcEiYurCXfqs/8XvNJ46irkTc=;
 b=Pf7Mu4KEuPwkZ+1X0B9YAVW9EQcIf4etkkZdLW8YWKmm9L+DAO9mpODtvOTEyQE3tb
 wwXlzm8aEduMbbtzXPLG+ZRtr7XAbR8uF8TTHN7tcXEO6BkUkaPiC7WAFEZkTU58xcY1
 wo1gBh06m+oFyO+lFdSGtSkpNgu9diVBq8Z4yV0j3JJVEgNtx9ny77wBbvg9Lx+ak+cZ
 P0tLMvzr2bXdhkAn7fidpvi8I/Pmcg0zXaz52zhcLihFApOx7t1C+Uf0MQ9A4mx/UJq1
 X41fhhY49HDIHoUutlWqqtk7EWyyrTBqVrYmUDeynZu+KW36f2nwbrj/HO78+rtwt4oP
 sDpQ==
X-Gm-Message-State: AOJu0Yx8AJVLlEDwpy0P+MfFCB5cE1vqLJiNqcup5uRIvM1sdtXJXR5X
 OXUHSz83bFsWUu+wRvF9M8qOr3U7O9Uq+jSLP85lufdiRAmUl8wWu7QGdms10U6lib2OM5Pg/ic
 TR9OZ
X-Gm-Gg: ASbGncuTZx6WZAD1mnwwCbsE8X8X0Faul3wpSGJILjqHmNuQugTrVtE8bDmcHLMbwi2
 Z0uuM+QiadnjMGqTQ7hLhthYGh0yAuZOzQfNCSAL0Z9oav8vJJtUDbZLQCDEO2Bk5cfEbU1RvGZ
 vRVF3nrZANXMEHdMmbSwnEXxs71mJrkJ501tVOwuzslDl+Ad0MFevz2UiU1kFekaYTdgSU+iZ/c
 sHviIm9dmpRNK+uAHN64Qn2Mm74kmSll+OXXGg79zp/pi/cE/HLFlCZs4cAJGvj605Imn4dNp5V
 i7/Q8CQfeHcbRTE/wqSu/7VhYBHRkZG5dK3OmdEBqhy4zH9eLa7v50g7s9bmNn8zPFnsV9F8z50
 SnXC9jr4MDjoV5XW7qU7K+tczJtVcFOzRn5+HJ/cxv9hp46CrO+mjzx1NXWijk2MSd1zt68H3Ch
 0wqgTzblDF+bY0DfU/tJk146S+eGq90XhdvpOplnA=
X-Google-Smtp-Source: AGHT+IEr0tGI0fMGowjDbYTzxQjdSMOyULrWLo+tujWpPbgISJA3lLserzfTfuZV1kLJIwYsxcekFA==
X-Received: by 2002:a05:6402:5110:b0:637:ee0d:383d with SMTP id
 4fb4d7f45d1cf-639d5b5de9emr5832418a12.3.1759994374184; 
 Thu, 09 Oct 2025 00:19:34 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 4fb4d7f45d1cf-639f69c4f81sm1367819a12.31.2025.10.09.00.19.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:19:33 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 09/12] util/grub-editenv: wire list_variables to optional
 fs_envblk
Date: Thu,  9 Oct 2025 15:18:42 +0800
Message-ID: <20251009071845.318828-10-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=mchang@suse.com; helo=mail-ed1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

VGhpcyBwYXRjaCB1cGRhdGVzIGxpc3RfdmFyaWFibGVzKCkgc28gdGhhdCBpdCBhbHNvIHByaW50
cyBlbnRyaWVzIGZyb20KdGhlIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIHdoZW4gb25lIGlz
IHByZXNlbnQuIFRoZSBmdW5jdGlvbiBmaXJzdApsaXN0cyBhbGwgdmFyaWFibGVzIGZyb20gdGhl
IGZpbGUgYmFzZWQgZW52YmxrLCB0aGVuIGl0ZXJhdGVzIG92ZXIgdGhlCmV4dGVybmFsIGVudmJs
ayBhbmQgcHJpbnRzIHRob3NlIGFzIHdlbGwuCgpUaGUgb3V0cHV0IGZvcm1hdCByZW1haW5zIHRo
ZSBzYW1lIGFzIGJlZm9yZS4gVGhlIGNoYW5nZSBtYWtlcyBpdApwb3NzaWJsZSB0byBpbnNwZWN0
IHZhcmlhYmxlcyByZWdhcmRsZXNzIG9mIHdoZXRoZXIgdGhleSBhcmUgc3RvcmVkIGluCnRoZSBm
aWxlIGVudmJsayBvciBpbiB0aGUgcmVzZXJ2ZWQgYmxvY2suCgpTaWduZWQtb2ZmLWJ5OiBNaWNo
YWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29t
cGExM0BnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4
LmlibS5jb20+Ci0tLQogdXRpbC9ncnViLWVkaXRlbnYuYyB8IDcgKysrKysrKwogMSBmaWxlIGNo
YW5nZWQsIDcgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMg
Yi91dGlsL2dydWItZWRpdGVudi5jCmluZGV4IDQ1NWJiMjc1Ny4uZTllZTMxNzE1IDEwMDY0NAot
LS0gYS91dGlsL2dydWItZWRpdGVudi5jCisrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKQEAgLTM0
MywxMCArMzQzLDE3IEBAIHN0YXRpYyB2b2lkCiBsaXN0X3ZhcmlhYmxlcyAoY29uc3QgY2hhciAq
bmFtZSkKIHsKICAgZ3J1Yl9lbnZibGtfdCBlbnZibGs7CisgIGdydWJfZW52YmxrX3QgZW52Ymxr
X29uX2Jsb2NrID0gTlVMTDsKIAogICBlbnZibGsgPSBvcGVuX2VudmJsa19maWxlIChuYW1lKTsK
KyAgZ3J1Yl9lbnZibGtfaXRlcmF0ZSAoZW52YmxrLCAmZW52YmxrX29uX2Jsb2NrLCByZWFkX2Vu
dl9ibG9ja192YXIpOwogICBncnViX2VudmJsa19pdGVyYXRlIChlbnZibGssIE5VTEwsIHByaW50
X3Zhcik7CiAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGspOworICBpZiAoZW52YmxrX29uX2Js
b2NrICE9IE5VTEwpCisgICAgeworICAgICAgZ3J1Yl9lbnZibGtfaXRlcmF0ZSAoZW52YmxrX29u
X2Jsb2NrLCBOVUxMLCBwcmludF92YXIpOworICAgICAgZ3J1Yl9lbnZibGtfY2xvc2UgKGVudmJs
a19vbl9ibG9jayk7CisgICAgfQogfQogCiBzdGF0aWMgdm9pZAotLSAKMi41MS4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
