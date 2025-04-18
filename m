Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F309C369C9
	for <grub-devel@archiver.kernel.org>; Fri, 18 Apr 2025 09:30:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5i2o-00035j-Nt; Fri, 18 Apr 2025 05:29:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u5i2n-00035Z-1l
 for grub-devel@gnu.org; Fri, 18 Apr 2025 05:29:57 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u5i2k-0008P9-TV
 for grub-devel@gnu.org; Fri, 18 Apr 2025 05:29:56 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-43ea40a6e98so14268065e9.1
 for <grub-devel@gnu.org>; Fri, 18 Apr 2025 02:29:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744968592; x=1745573392; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=3jaO+Vu8Zt+y8hd7pDz+JnC8kJerxzTRv2qizwAMkWw=;
 b=LIJtBSN7l8H2C482w3M0ZwF5a//ZKNVSouTXmO+K6NA++UZ6zdH02LJGom/l8Is8mb
 4FjtuVAc3eW3RKfKCkSVkRjp9ngTeWofoosbJqLhJQUSXeNdttduDsf8gCRHkUa0IdYw
 4OEfILSt70+rpNRNRbY2+PDfwFAGWiwhCE9nYPMpIlfuXxqtOnXn+EEtNxYCNEOLbyPs
 ePUHsltOu6pxVxz6m1tJ/wsQDhqLhi9YK+7r19XNNMjcCohnrsxdi62lLpX91JhjJEDX
 ESDF6GP1DgHbZYv1jvMrEut0/U4OfvefGcqjWeVDi/DmBTNBH+Zwe9tSseEN2npBiK+n
 qiGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744968592; x=1745573392;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=3jaO+Vu8Zt+y8hd7pDz+JnC8kJerxzTRv2qizwAMkWw=;
 b=O2BKvIUqs7QaFjoPwH5FvvhXE892U9lLlX6OLxDwGxEtoaTRE+hACORFNgjGxLybX9
 e6FPEGXzgJL7KdyczMfxl/cxf8ZY0rJYse0bkLpuS+8Gu5bt29QQJCsve0FKOS2Tv7JB
 47R9tIfk5MHK4RQUJloBx9S3IkpdEaqQAiQgDnpg6W7+dtwNF6dSsxS3ak/rQUWayeb0
 F0idPt+YMmZoXWXC+OR35qxauvEi1HVYYGS5rq9hNFyXs8Ff1fT31CCEIk4ynAhDCNla
 2LMq1ub3bO7XZhHy3RLw+iS/ZSWePjsmv/xSP0n9v+/hpjlzdjq6zaCvKgsl+Ydq9IMx
 JsIA==
X-Gm-Message-State: AOJu0Yzm0S+IzKkP3B9hPk3g1u7Km/QfD55HZ9lEz9/D01+eWjZ3r5Qh
 jEayLIqsEf3FAMIKE2Fi/dhcnoreFggh9uoA49HwrzlfxbzfKOKPxlB06OntM18=
X-Gm-Gg: ASbGncuyNJ9cunhBUkqOJk1h78NcWGK12iU//NrRAAxRB8Kxxoo2Wdq/AOexSERKchq
 SZybzZA0T7XxLC92t5Isox5DIVu7DPVjvpGKSnfHbt3LAnf7ofozDe4x9Mp83oNC96t7EJGG4u+
 nhM/7vYlVB1eJrIQ9f5riQ8XnNzctSWsRwyON0lu82B2egp3yEj5iDPLZ7QugBuTEtxzL4GPHbl
 NG8J9k4VeRqjLhkAkHbMShV8ZMhv3R1t3jH5Mu1Cjra6lRAz1eCSHxOoRoOfSZgc9yYkm3MlI3l
 EZprcxuyMdiYRtP4qyWm3Ce4bue+bmnnK2cff/apDSSKlwRUrJnxtKlTSPYT4iJvGb76UTDn9yU
 vG0OS48o=
X-Google-Smtp-Source: AGHT+IGldaga2TRE2fYUXPVSbOj9LZs8N3gmU97CbZCuRwsYvObYR+M0D0HsxgX1aj4CJstCla3QpQ==
X-Received: by 2002:a5d:5849:0:b0:39a:c80b:8283 with SMTP id
 ffacd0b85a97d-39efba5b647mr1725139f8f.31.1744968591868; 
 Fri, 18 Apr 2025 02:29:51 -0700 (PDT)
Received: from GaryLaptop (111-240-154-223.dynamic-ip.hinet.net.
 [111.240.154.223]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-73dbfaac278sm1193071b3a.128.2025.04.18.02.29.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Apr 2025 02:29:51 -0700 (PDT)
Date: Fri, 18 Apr 2025 17:29:47 +0800
To: Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v12 10/13] libgcrypt: Import blake family of hashes
Message-ID: <lv4a7efrzylxye5cwztigxodu6md75bptldtqfefd2hgrvjnxl@b55vkgklh3pz>
References: <20250415225914.361036-1-phcoder@gmail.com>
 <20250415225914.361036-11-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250415225914.361036-11-phcoder@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=glin@suse.com; helo=mail-wm1-x332.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBcHIgMTUsIDIwMjUgYXQgMTA6NTc6MDVQTSArMDAwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KPiAtLS0KCi0tLS0tPjgtLS0tLQoKPiBAQCAtMjgxLDcgKzI4Myw3IEBAIGZv
ciBjaXBoZXJfZmlsZSBpbiBjaXBoZXJfZmlsZXM6Cj4gICAgICAgICAgICAgICAgICBob2xkID0g
RmFsc2UKPiAgICAgICAgICAgICAgICAgICMgV2UncmUgb3B0aW1pc2luZyBmb3Igc2l6ZSBhbmQg
ZXhjbHVkZSBhbnl0aGluZyBuZWVkaW5nIGdvb2QKPiAgICAgICAgICAgICAgICAgICMgcmFuZG9t
bmVzcy4KPiAtICAgICAgICAgICAgICAgIGlmIHJlLm1hdGNoICgiKF9nY3J5X2hhc2hfc2VsZnRl
c3RfY2hlY2tfb25lfGJ1bGtfc2VsZnRlc3Rfc2V0a2V5fHJ1bl9zZWxmdGVzdHN8ZG9fdHJpcGxl
ZGVzX3NldF9leHRyYV9pbmZvfHNlbGZ0ZXN0fHNtNF9zZWxmdGVzdHxfZ2NyeV9bYS16MC05X10q
X2hhc2hfYnVmZmVyc3xfZ2NyeV9zaGExX2hhc2hfYnVmZmVyfHRyaXBsZWRlc19zZXQya2V5c3xf
Z2NyeV9ybWQxNjBfbWl4YmxvY2t8c2VycGVudF90ZXN0fGRzYV9nZW5lcmF0ZV9leHR8dGVzdF9r
ZXlzfGdlbl9rfHNpZ258Z2VuX3g5MzFfcGFybV94cHxnZW5lcmF0ZV94OTMxfGdlbmVyYXRlX2tl
eXxkc2FfZ2VuZXJhdGV8ZHNhX3NpZ258ZWNjX3NpZ258Z2VuZXJhdGV8Z2VuZXJhdGVfZmlwczE4
NnxfZ2NyeV9yZWdpc3Rlcl9wa19kc2FfcHJvZ3Jlc3N8X2djcnlfcmVnaXN0ZXJfcGtfZWNjX3By
b2dyZXNzfHByb2dyZXNzfHNjYW52YWx8ZWMyb3N8ZWNjX2dlbmVyYXRlX2V4dHxlY2NfZ2VuZXJh
dGV8ZWNjX2dldF9wYXJhbXxfZ2NyeV9yZWdpc3Rlcl9wa19kc2FfcHJvZ3Jlc3N8Z2VuX3g5MzFf
cGFybV94cHxnZW5feDkzMV9wYXJtX3hpfHJzYV9kZWNyeXB0fHJzYV9zaWdufHJzYV9nZW5lcmF0
ZV9leHR8cnNhX2dlbmVyYXRlfHNlY3JldHxjaGVja19leHBvbmVudHxyc2FfYmxpbmR8cnNhX3Vu
YmxpbmR8ZXh0cmFjdF9hX2Zyb21fc2V4cHxjdXJ2ZV9mcmVlfGN1cnZlX2NvcHl8cG9pbnRfc2V0
fF9nY3J5X2RzYV9nZW5fcmZjNjk3OV9rfGJpdHMyb2N0ZXRzfGludDJvY3RldHN8X2djcnlfbWRf
ZGVidWd8X2djcnlfbWRfc2VsZnRlc3R8X2djcnlfbWRfaXNfZW5hYmxlZHxfZ2NyeV9tZF9pc19z
ZWN1cmV8X2djcnlfbWRfaW5pdHxfZ2NyeV9tZF9pbmZvfG1kX2dldF9hbGdvfG1kX2V4dHJhY3R8
X2djcnlfbWRfZ2V0IHxfZ2NyeV9tZF9nZXRfYWxnbyB8X2djcnlfbWRfZXh0cmFjdHxfZ2NyeV9t
ZF9zZXRrZXl8bWRfc2V0a2V5fHByZXBhcmVfbWFjcGFkc3xfZ2NyeV9tZF9hbGdvX25hbWV8c2Vh
cmNoX29pZHxzcGVjX2Zyb21fb2lkfHNwZWNfZnJvbV9uYW1lfHNwZWNfZnJvbV9hbGdvfG1hcF9h
bGdvfGNzaGFrZV9oYXNoX2J1ZmZlcnMpIiwgbGluZSkgaXMgbm90IE5vbmU6Cj4gKyAgICAgICAg
ICAgICAgICBpZiByZS5tYXRjaCAoIihfZ2NyeV9oYXNoX3NlbGZ0ZXN0X2NoZWNrX29uZXxidWxr
X3NlbGZ0ZXN0X3NldGtleXxydW5fc2VsZnRlc3RzfGRvX3RyaXBsZWRlc19zZXRfZXh0cmFfaW5m
b3xzZWxmdGVzdHxzbTRfc2VsZnRlc3R8X2djcnlfW2EtejAtOV9dKl9oYXNoX2J1ZmZlcnN8X2dj
cnlfc2hhMV9oYXNoX2J1ZmZlcnx0cmlwbGVkZXNfc2V0MmtleXN8X2djcnlfcm1kMTYwX21peGJs
b2NrfHNlcnBlbnRfdGVzdHxkc2FfZ2VuZXJhdGVfZXh0fHRlc3Rfa2V5c3xnZW5fa3xzaWdufGdl
bl94OTMxX3Bhcm1feHB8Z2VuZXJhdGVfeDkzMXxnZW5lcmF0ZV9rZXl8ZHNhX2dlbmVyYXRlfGRz
YV9zaWdufGVjY19zaWdufGdlbmVyYXRlfGdlbmVyYXRlX2ZpcHMxODZ8X2djcnlfcmVnaXN0ZXJf
cGtfZHNhX3Byb2dyZXNzfF9nY3J5X3JlZ2lzdGVyX3BrX2VjY19wcm9ncmVzc3xwcm9ncmVzc3xz
Y2FudmFsfGVjMm9zfGVjY19nZW5lcmF0ZV9leHR8ZWNjX2dlbmVyYXRlfGVjY19nZXRfcGFyYW18
X2djcnlfcmVnaXN0ZXJfcGtfZHNhX3Byb2dyZXNzfGdlbl94OTMxX3Bhcm1feHB8Z2VuX3g5MzFf
cGFybV94aXxyc2FfZGVjcnlwdHxyc2Ffc2lnbnxyc2FfZ2VuZXJhdGVfZXh0fHJzYV9nZW5lcmF0
ZXxzZWNyZXR8Y2hlY2tfZXhwb25lbnR8cnNhX2JsaW5kfHJzYV91bmJsaW5kfGV4dHJhY3RfYV9m
cm9tX3NleHB8Y3VydmVfZnJlZXxjdXJ2ZV9jb3B5fHBvaW50X3NldHxfZ2NyeV9kc2FfZ2VuX3Jm
YzY5Nzlfa3xiaXRzMm9jdGV0c3xpbnQyb2N0ZXRzfF9nY3J5X21kX2RlYnVnfF9nY3J5X21kX3Nl
bGZ0ZXN0fF9nY3J5X21kX2lzX2VuYWJsZWR8X2djcnlfbWRfaXNfc2VjdXJlfF9nY3J5X21kX2lu
aXR8X2djcnlfbWRfaW5mb3xtZF9nZXRfYWxnb3xtZF9leHRyYWN0fF9nY3J5X21kX2dldCB8X2dj
cnlfbWRfZ2V0X2FsZ28gfF9nY3J5X21kX2V4dHJhY3R8X2djcnlfbWRfc2V0a2V5fG1kX3NldGtl
eXxwcmVwYXJlX21hY3BhZHN8X2djcnlfbWRfYWxnb19uYW1lfHNlYXJjaF9vaWR8c3BlY19mcm9t
X29pZHxzcGVjX2Zyb21fbmFtZXxzcGVjX2Zyb21fYWxnb3xtYXBfYWxnb3xjc2hha2VfaGFzaF9i
dWZmZXJzfGJsYWtlMmJfdmxfaGFzaHxzZWxmdGVzdF9zZXEpIiwgbGluZSkgaXMgbm90IE5vbmU6
Cj4gIApXZSBwcm9iYWJseSB3aWxsIG5lZWQgJ2JsYWtlMmJfdmxfaGFzaCgpJyB0byBzdXBwb3J0
IEFyZ29uMi4gU2luY2UKcmFuZG9tbmVzcyBpcyBub3QgcmVxdWlyZWQgaW4gdGhlIGZ1bmN0aW9u
LCBJIHN1Z2dlc3QgdG8gcmVtb3ZlIGl0IGZyb20KdGhlIGxpc3QuCgpHYXJ5IExpbgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
