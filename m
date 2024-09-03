Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EFEC8CD37AB
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 18:01:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slXqL-0001Tl-Pu; Tue, 03 Sep 2024 14:01:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXqH-0001NZ-9y
 for grub-devel@gnu.org; Tue, 03 Sep 2024 14:01:25 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1slXqF-00008O-Ly
 for grub-devel@gnu.org; Tue, 03 Sep 2024 14:01:25 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2f3fea6a0a9so49591831fa.0
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 11:01:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725386481; x=1725991281; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=EO+zMylJrfB03wRnvjY216pIZQS8+FTc/lT7i4j4dpQ=;
 b=ZDtCnHnKe2u41fF2U+LtdyURpxv+edCD+C32TOm+20tiIccS25JKUQfC4MBjPuebsZ
 IdaejgaB3Kn1y7Ae2L0KdztJvr4Jx5oVzG7xQfySfp47GU9tw2Rd7sff5eowWK8tWY9V
 zoCZcq1pLkouj73ynLEoOZlg+xUkU5XLMUJ3faVuP3fQSY0zgkytRiEm96Y73rH3/l8W
 Fc7cxXpbALM778L80YFrZAOJFNqruej+29IhjmP9silKnMlsNh8IR5a0MP00Tt/RylJJ
 kONVTKboalAJKWBN65pl51GeNyE9rIRC55ud34gcUT5anFlXQFHQJyxOufZEhiMewgg/
 UX9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725386481; x=1725991281;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=EO+zMylJrfB03wRnvjY216pIZQS8+FTc/lT7i4j4dpQ=;
 b=GC3hZzkpMMWgpBSfjNWmoVkgB4lYh9cs8YbhoFh/iYh/Kiz3m5xxvhd7IICNlHxGFy
 4G/bNifD5L+N6OooH0B/N9XOfQ6v8j100ROEOMOCyZEmlJ+wmnQNB+mpev7XUOkzWlhi
 eUaqUTX37kMvCz5LoFAGc3BARZ1tglhrWjLPfO1JaXwBFcxJVRWvq4fBBE3iaQoJDlqa
 gwCfldyqEX1aReneTTEbhOqDq1VIEoN3wQpXvqdYeVwDBNuLj8c9YxvmpcwG1CmiYzwM
 2SF9NUQiUJk/dof2IxRH9cY3nU6IW1mKVlK/nZWeFr5pehoMxh4mLk+otHU4hv59etXw
 EOlg==
X-Gm-Message-State: AOJu0Yze7t8RKJPeDmNPtEaMIrGL9uS4gfYbx8fH8XGJllMEIR2bYCuX
 dTP1H53ZSwNaqG0Nro0rZmrTQt0ZTTMudG8aWTsOvcW5RlM0ILq/uv4Peog86fI4raUiq2VeANm
 345m5cS6+mMn72Wp50sy92cDCpHZfVmgTtms=
X-Google-Smtp-Source: AGHT+IHN57CLUZg5aoiPz4KmNeuSy/jmj58OhgRVglt6m7I04HP1xMYtTssJOJHVFYPUQk/e6CBykBI4FdnbOaq2+20=
X-Received: by 2002:a2e:bc83:0:b0:2f0:2026:3f71 with SMTP id
 38308e7fff4ca-2f6129abaebmr59656651fa.8.1725386481070; Tue, 03 Sep 2024
 11:01:21 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 3 Sep 2024 21:01:08 +0300
Message-ID: <CAEaD8JO=1CL3eXBFFAddQ3Kg2agDrVw0e=RATucxxOo3Ep6b3A@mail.gmail.com>
Subject: [PATCH v2 0/7] Fix Yeeloong 2F support
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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

djI6IENoYW5nZWQgaG93IEkgZml4IG1vZHVsZSBzZWFyY2g6IGluc3RlYWQgb2YgbWF0Y2hpbmcg
YWxpZ25tZW50LApjb21wdXRlIHRoZSBtb2R1bGUgcG9zaXRpb24gZXhwbGljaXRseQoKLS0gClJl
Z2FyZHMKVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
