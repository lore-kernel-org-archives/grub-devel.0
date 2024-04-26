Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 82381C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 26 Apr 2024 23:27:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0UyY-00055j-RS; Fri, 26 Apr 2024 19:27:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0UyW-00055Y-LI
 for grub-devel@gnu.org; Fri, 26 Apr 2024 19:27:29 -0400
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0UyU-0001fw-Qf
 for grub-devel@gnu.org; Fri, 26 Apr 2024 19:27:28 -0400
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-617cd7bd929so28759487b3.3
 for <grub-devel@gnu.org>; Fri, 26 Apr 2024 16:27:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1714174045;
 x=1714778845; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Nwx/40GzvU6gYbAqINtL2ZMvULc+Vdi/FnBJL4xqOlE=;
 b=T/jLT8ZhiziwKzzoU8Waz1D3EjiFowGTbuvWhW3nzVQQAlEb3H6o/6QB9jHzlXiTfc
 lsMrPmYzv8CF/rHWQa4MF9Asn5TTScSriHrOrv5MO7ofj9Wqwry2DEf2734OajNqhj8e
 BverBuLeKbzX16/KiXT6mBBT8J+A7w5Sz5zHnaLnkLHDqHwRYdBS/vTCsi+gl/oDy5Vt
 lSXMLGs445K8r6cmDhCwSbzHKClSZmEHF/0yNugeul07W9K/caRhWwaqQZzmm2iVt7do
 ZiYTDK/UbHolvomT9kWyrILAHyWKRw7z/sFXcZximFelRA6EKx4s0T4J91WYxJqxELns
 An/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714174045; x=1714778845;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Nwx/40GzvU6gYbAqINtL2ZMvULc+Vdi/FnBJL4xqOlE=;
 b=aGTgnueXxfVpxKw9b/TybhTnoHPEXpS6m/pMet17lp2oP9zceRApldQuJMIoJZFb5q
 NyZ8aTvH8DCLGVxqU0qT1lRHT6p2Vjaz8KR/hphvw/2X5Tv9s3EGzgmSSDGp7dMmmKrB
 QqDZ76AFPdkFoOHOPDsusHwY1kA3YKxuiltcugMUvYsJhdjrzOjUmCShxDPDJGFKexgC
 GdRb8Z49w3t4qsYrqNguZl6jMIj2MuToVoeELQFCrFo8U9XGuMq0m5st/ONLT8plSZF9
 /zbM706OJZocCYLeWLQCsZa6mOIXMwkdrJK0jJ40k4Ib+zvuSu52++JY6rgMpI8SZEWQ
 RVVw==
X-Gm-Message-State: AOJu0Yx+nnaJT7NDcdD6k9LmSK02BhX/1MpTmQtw2DVv7rbTIWO4QOGg
 5Vz6T5warAlvVQvl2ja7ixRdakPQUxLEVh74mEK8yraOgqC5kfbTsLC/z/xW2mHBgSYCLTd8F2U
 =
X-Google-Smtp-Source: AGHT+IHoLaVgPUwup8eUVTX3PCYCT4tqJfEh/SCj2J28cUgeXMAdgcTePq1r/9qSlgNZIK5mIPV1FA==
X-Received: by 2002:a05:690c:3610:b0:611:191e:1de8 with SMTP id
 ft16-20020a05690c361000b00611191e1de8mr5875348ywb.18.1714174045387; 
 Fri, 26 Apr 2024 16:27:25 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 t80-20020a818353000000b0061af451371esm4333039ywf.30.2024.04.26.16.27.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 26 Apr 2024 16:27:25 -0700 (PDT)
Date: Fri, 26 Apr 2024 18:27:19 -0500
From: Glenn Washburn <development@efficientek.com>
To: Horst Prote <prote@fmi.uni-stuttgart.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: bug #61620: Grub2 fails to detect LVM volumes with: error: disk
 `lvmid/*/*' not found
Message-ID: <20240426182719.5d2d7a1f@crass-HP-ZBook-15-G2>
In-Reply-To: <20240403102359.3904b63c@fmi.uni-stuttgart.de>
References: <20240403102359.3904b63c@fmi.uni-stuttgart.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=development@efficientek.com; helo=mail-yw1-x1130.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gV2VkLCAzIEFwciAyMDI0IDEwOjIzOjU5ICswMjAwCkhvcnN0IFByb3RlIDxwcm90ZUBmbWku
dW5pLXN0dXR0Z2FydC5kZT4gd3JvdGU6Cgo+IEhpLAo+IAo+IGNvdWxkIHRoZSBwYXRjaCBzdXBw
bGllZCBpbiBidWcgIzYxNjIwCj4gKGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz9mdW5j
PWRldGFpbGl0ZW0maXRlbV9pZD02MTYyMCkgcGxlYXNlIGJlCj4gcmV2aWV3ZWQgYW5kIGFwcGxp
ZWQuCgpVbmZvcnR1bmF0ZWx5LCB0aGUgaXNzdWVzIHRyYWNrZXIgaXMgbW9zdGx5IHVudXNlZC4g
UGF0Y2hlcyBhcmUKZXhjbHVzaXZlbHkgcmV2aWV3ZWQgb24gdGhpcyBsaXN0LiBJdCB3b3VsZCBi
ZSBuaWNlIGlmIHBhdGNoZXMKc3VibWl0dGVkIG9uIHRoZSBpc3N1ZSB0cmFja2VyIHdlcmUgYXV0
b21hdGljYWxseSBzdWJtaXR0ZWQgdG8gdGhpcwpsaXN0LCBidXQgYWxhcyB0aGV5IGFyZSBub3Qu
IFRoZXJlIHNob3VsZCBiZSByZWFsbHkgYW5ub3lpbmcgYmxpbmtpbmcKdGV4dCBvbiB0aGUgaXNz
dWUgdHJhY2tlciBzYXlpbmcgdGhhdCBwYXRjaGVzIHdpbGwgbm90IGJlIGxvb2tlZCBhdAp1bmxl
c3MgdGhleSBhcmUgc2VudCB0byB0aGlzIGxpc3QgZm9yIHJldmlldy4KCldvdWxkIHlvdSBiZSB3
aWxsaW5nIHRvIHN1Ym1pdCB0aGUgcGF0Y2ggdG8gdGhlIGxpc3Qgc28gaXQgY2FuIGJlCnJldmll
d2VkPwoKR2xlbm4KCj4gCj4gVGhhbmtzLAo+IEhvcnN0IFByb3RlCj4gCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
