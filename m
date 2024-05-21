Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5736CC25B75
	for <grub-devel@archiver.kernel.org>; Tue, 21 May 2024 07:33:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s9JzF-0007ij-97; Tue, 21 May 2024 03:32:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s9JzD-0007iO-S3
 for grub-devel@gnu.org; Tue, 21 May 2024 03:32:39 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s9JzB-0003fh-N9
 for grub-devel@gnu.org; Tue, 21 May 2024 03:32:39 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-51f45104ef0so4554254e87.3
 for <grub-devel@gnu.org>; Tue, 21 May 2024 00:32:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1716276754; x=1716881554; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=nRfuzlWg+Oqv/44Ut6PnhBm627S/RyowtAovvnwtIN8=;
 b=XrwbzVge4f0cUBTXf7LxPlhf89Yq2dn/X7//W7FC0xakXBtcM0bAkIOLtHwVC8j7KV
 nt+7RUbFI9KnSWv4URlY8/kQf1cBD8w1ZnBNB5J3v05zoxswIx6ZwGkbvcV9UCz4p2pq
 TwVsoTo+d4pwWYwtmdoudSN+oOPYoh0YrsyRidHVfAim7BdKFoxMEe9IauJx8cSsG4oy
 ekYng1Tzs47Jqij9iVsMbdQ+s2ph7HGGnURnEZEF8HWtKWLuXcirbcmaaoozWeQ/MxDo
 ROV+HXYza2GEibs8jUwjPdKrU6Ur8n0zVjJvSmmkl2JrlJvVHvK/i1h2QiqngQzbUrtj
 6K1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716276754; x=1716881554;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=nRfuzlWg+Oqv/44Ut6PnhBm627S/RyowtAovvnwtIN8=;
 b=A14hBsNlyRP+UzS9xioEs7LXPiKFyQkxWe7CrgrqT9B1YLmvfdZWRjsAKrP0J16wst
 5gKMzN3EsNQpcmzmZFaHtsu+5gj5Bpe+4/EYyqm0HwkIaYsOL1kIo3ofu2O0MniTZTEp
 RntiZ0NznjW+3rV67fC/QkR6Tu3FA8PwEC0+ta+JpAAjLwWUs7UA8m1Rdw5YlJ7LXd1g
 F1/IaZAjfT8m9tH4Z+d5s2LlCg1Yam+FG0dORzeW+e6ECLinCl2meQxfpXGYKArrzag7
 1wi16N5fosx1wSv2Y7iD2EiVfb0M/S2vz2agL/9uvVqmOgFvDDwQ3UfATnRtHMn+9j86
 dj8A==
X-Gm-Message-State: AOJu0YwwFI5jSPhvTprc09HX39hHM4IlTFEilBum+7ms0hnIBgtCcmae
 mtSByaVPx6nGVTGNSsTfzEL0wtlvOn7uc/3194cBa6ubD8udNng2MKtPjdeQu84n7+yiiOnscoI
 A
X-Google-Smtp-Source: AGHT+IFhBPPXjlOp+dG9hi9wr2RLIUblVl7TRXxIkiP4LW+vrXW8H6+MFPFRwgjPHpe5THBGC7aQ0g==
X-Received: by 2002:a05:6512:b07:b0:51f:51a6:eea8 with SMTP id
 2adb3069b0e04-5220fa71dc5mr24138583e87.7.1716276753952; 
 Tue, 21 May 2024 00:32:33 -0700 (PDT)
Received: from GaryLaptop (111-240-150-31.dynamic-ip.hinet.net.
 [111.240.150.31]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-65bdb181aefsm7958246a12.43.2024.05.21.00.32.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 May 2024 00:32:33 -0700 (PDT)
Date: Tue, 21 May 2024 15:32:30 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/3] Import libgcrypt 1.10.3
Message-ID: <20240521073230.gcfdsya6uyitbmdx@GaryLaptop>
References: <20240516182743.2350-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240516182743.2350-1-phcoder@gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::136;
 envelope-from=glin@suse.com; helo=mail-lf1-x136.google.com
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
Cc: Gary Lin <glin@suse.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgVmxhZGltaXIsCgpPcmlnaW5hbGx5LCB0aGVyZSBhcmUgb25seSBjaXBoZXIsIG1waSwgYW5k
IHNyYyBpbiB0aGUgbGliZ2NyeXB0CmRpcmVjdG9yeSwgYnV0IHRoZSB1bm5lY2Vzc2FyeSBzdHVm
ZiwgZS5nLiBBVVRIT1JTLCBDT1BZSU5HLCBidWlsZC1hdXgsCnRlc3RzLCBldGMuLCB3YXMgYWRk
ZWQgYW5kIGJsb2F0ZWQgdGhlIHNpemUgb2YgdGhlIHBhdGNoLiBDb3VsZCB5b3UKcmVtb3ZlIHRo
ZW0gYW5kIG9ubHkga2VlcCB0aGUgbmVjZXNzYXJ5IGZpbGVzPwoKVGhhbmtzLAoKR2FyeSBMaW4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
