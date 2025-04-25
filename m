Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 887D2C369C2
	for <grub-devel@archiver.kernel.org>; Fri, 25 Apr 2025 16:20:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u8LmM-0005qM-1K; Fri, 25 Apr 2025 12:19:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8LmH-0005nn-82
 for grub-devel@gnu.org; Fri, 25 Apr 2025 12:19:50 -0400
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8LmF-0002Vu-KI
 for grub-devel@gnu.org; Fri, 25 Apr 2025 12:19:48 -0400
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-5e8be1bdb7bso3946764a12.0
 for <grub-devel@gnu.org>; Fri, 25 Apr 2025 09:19:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745597986; x=1746202786; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=8rtjzRLfMcSwfm0msdfvW6BJMRhxVdWW9iDgYEaB0iQ=;
 b=htaAribsUjEYuY75cU32oisS+vGVYY/NDW/Ha2G6lODkb9soT2tjqs/BWvUZ71DyQq
 V7TMhOJYzgmNS7RzHtUQbIRIeePTOicX0Ie3t2kSzSEhy5McM/TK82/4ZgP8lc9IkTOO
 Fj1bcbHM6+k1M6w8jpOMxf14mwe9J6npccYc5axdh14zPn5/53Q46QS4GBXvGM9b82bJ
 tKSKdpmhCyMU79EzafEQUAc4oPp97pPVBRBR5xxnk6yiLxpKXHnK1c47QtzJHyQ0o/if
 kJ7W4WeHwPDbaoOAkk1HLaq2V0UAxEX/lsoKjNzJ+vyr8Iniq6faEKOFAFsgJX2sdWza
 cVKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745597986; x=1746202786;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=8rtjzRLfMcSwfm0msdfvW6BJMRhxVdWW9iDgYEaB0iQ=;
 b=pUBfyYBYciADo93bGdQDCWKpWZ05sigTQrZ0x9zuWtGF7AkzQ9HCNfD2p785uoQOYU
 vRBeax0bN57wVw5h3l28I+3tWM9huERUDo/dJ7T0wRAHl7VbxA/9Nx6i7W4c/F596l8o
 a6bADefLnrICIKT8S412ejtOICYTdFqyxh/94M948/unhaSL9hMr6zNuhP0VttEWImrY
 T8cPjZLfA8w/3HbZiry2MbUMEXzwhlMRfCo4jQfQGUKaVt6pvl2XU1MJ/HN1jSETJmBv
 NiiOIBOw2kjzXjyVDaI3VIhF3rw2zb6+7A/FbZ8D/WV9OctUtUZPGv3hduyCTAml8iL2
 SFQQ==
X-Gm-Message-State: AOJu0YzAnR6Cdlqn+FTG1Xo4pKtTeS6mJIT0Xwn9IaEn8LZJZNgZSllZ
 pW1m1Aafiv74IS7qR1zexZTv/xz/jV7eJrgncUVKzPQV27bwRkzvuRQUfxvVmR2HLiXILmpXDRN
 KLsJ1UHyqqxRU5/NXK0ni3YQw6KFxIw==
X-Gm-Gg: ASbGncs9dFe0K9QWrLVG4YfvT1p6BG3H/p9IzhlKhySfMypdJAsRgdZlGBrNFBKGpmZ
 DaCu6gbzpmKbmAgPrRH3c6AreHyw/uw2rG4uPJ69KMOhCMhLQDUJZBUs8+wduZAIS5BZF5qtRRs
 0Z6iZRSjWODsop2fNQVxp9
X-Google-Smtp-Source: AGHT+IFH1OkVEFGhmhn872O75jNx7y5QR4+KZylDPppB16RbV9Jd4zL5ir42NA2uqOnP5qqYKGjULT49nZ/1Jq9DLAM=
X-Received: by 2002:a17:907:1c27:b0:aca:c49a:aec5 with SMTP id
 a640c23a62f3a-ace7104e389mr259799166b.8.1745597985465; Fri, 25 Apr 2025
 09:19:45 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Fri, 25 Apr 2025 19:19:34 +0300
X-Gm-Features: ATxdqUHB8uSplCR3lfFu-zkhSgFd2kykC0e6qm1zHwa5sILwHwXjXLJ5odJBOb0
Message-ID: <CADnyKV-EvQAe5jx=Yv=5ABMORyYREOS29cn688XyK-7JdVddRA@mail.gmail.com>
Subject: Re: [PATCH 0/1] loader/efi/chainloader: Enhance error message of
 chainloader
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ed1-x52e.google.com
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

VGhhbmtzICBmb3IgdGhlIHN1Z2dlc3Rpb24gb2YgdGV4dHVhbCByZXByZXNlbnRhdGlvbiBvZiBh
bGwgdWVmaSBlcnJvciBjb2Rlcy4KV2VsbCB0aGF0IHNlZW1zIGludGVyZXN0aW5nLCBob3dldmVy
IHRoaXMga2luZGEgZXJyb3IgaGFuZGxpbmcgSSBmb3VuZAppbiBhIGxvdCBvZiBwbGFjZXMgaW4g
dGhlIGdydWIgVUVGSSBwYXJ0LiBTbyBpIGRvbid0IHRoaW5rIGl0IGlzCmlkZWFsLCBpZiBpIGRv
IHRoZW4gdGhlcmUgbXVzdCBiZSBhIGxhcmdlIHNldCBvZiBtb2RpZmljYXRpb25zIGluIHRoZQpl
bnRpcmUgVUVGSSBwYXJ0LiBJIGRvbid0IGtub3cgdGhlIHBoaWxvc29waHkgb2YgZ3J1YiBjb2Rp
bmcgc3R5bGUKd2VsbCBidXQgaSBmb3VuZCBvdXQgZXJyb3IgbWVzc2FnZXMgaGFyZCBjb2RlZCBp
biBhIGxvdCBvZiBncnViIGNvZGUKc28gaXQgaXMgaW1wb3NzaWJsZSB0byBtYWludGFpbiBhIHRh
YmxlIG9mIHN0cmluZyBiZWNhdXNlIGlmIHdlIGRvCnRoZW4gZWFjaCBVRUZJIGNvbW1hbmQsIGRy
aXZlciBvciBhbnkgY29kZSByZWxhdGVkIHRvIHVlZmkgbXVzdCB1c2UKdGhhdCB0YWJsZSB3aGlj
aCBtYXkgcmVzdWx0IGEgbGFyZ2UgbW9kaWZpY2F0aW9uIGFuZCBkdXBsaWNhdGlvbi4KTGFyZ2Ug
bW9kaWZpY2F0aW9ucyBhbHdheXMgaGF2ZSBwcm9ibGVtcy4gU28gd2hhdCBkbyB5b3UgdGhpbms/
CgpSZWdhcmRzIGtoYWFsaWQuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
