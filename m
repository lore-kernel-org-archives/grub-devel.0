Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6303CC87FCB
	for <grub-devel@archiver.kernel.org>; Thu, 31 Jul 2025 00:37:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhHIU-0006hs-JH; Wed, 30 Jul 2025 20:37:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gregg.drwho8@gmail.com>)
 id 1uhFHW-0001oE-86
 for Grub-devel@gnu.org; Wed, 30 Jul 2025 18:28:18 -0400
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gregg.drwho8@gmail.com>)
 id 1uhFHU-00069z-Kt
 for Grub-devel@gnu.org; Wed, 30 Jul 2025 18:28:17 -0400
Received: by mail-qt1-x830.google.com with SMTP id
 d75a77b69052e-4ab5e2ae630so3883881cf.3
 for <Grub-devel@gnu.org>; Wed, 30 Jul 2025 15:28:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1753914494; x=1754519294; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=T93Kwg41lH7pujGe/fER7K3oAFrXehjna89njvKel2k=;
 b=hEdhJ5c7v1nexg3GLVFGe2qPQ+6uV8NtxDCZYAb+PLhGzYuj2xcKkDykcGD7RKwv9t
 OsPQfCfESndF8GwAEPScb4iHvnhQjxhKuJb3109hxH3Ni545iAfKryRyhG/7K/rEwx/Y
 CIvoI1N6vDiF/+0IeISjqgCARGtwBYrPHT2oEmOXHvmrU34i4xEKIhm9PQsbPw5M5QBZ
 GACSAYPtT4J6RMgiVwHTeHJ+IcfVgGNP46yU/X2QIUtMz/uVsM+He17tPH1ff49CjQ3M
 1Twzewy1TJXxEEB5TWGFY76H+peZkWOi/S41ar1k4fwO+wyHq42WTKFWhoAIkCE1PItB
 HQMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753914494; x=1754519294;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=T93Kwg41lH7pujGe/fER7K3oAFrXehjna89njvKel2k=;
 b=Tz3PD4DT/8IYeQ/PfZMxxK2SrM3mOEZYHwLBkL28rO3XJmVgFByj4jkOINBx9lb0L3
 sPOb69NsGX3Gw048P5n91BHmXI53GhSuxFrrVfyJgEmrZU8i9soKk6xyJKrz8aqIIPMN
 uV/STfQY8QMz698VTOrv9vIiJUuWh1Z/C2OphVSgocWyl/T7x4ekkUsVBZmpmWsijhrk
 ZIT8xUcX9NGh9B9T3cUMsCBBt47jCfWf0zsNXKAWRB3pwXBWmBX51rfc0TgKwZlWUzbc
 HaI5eenUPOMe8ACgECovQzWWf68s2RCznzg74h/oKpQDNm+QDMpD3fFWZMF/FMH6lGqx
 WE0A==
X-Gm-Message-State: AOJu0YxeIbYny+K4wOPkL4JXHHzS1y01Ze46wv/C20qVxoBAkj7bgU5b
 YON8zlmvjbxautVMHHJJmVqkP63GW9ksGY4xeZ2Rsw/3S/Qq+qoT+n5PFIvmZlLXHDCb4c6IsCz
 6VCnnr9bS/xsea1HIcDNaDCJ545J1sC49KvtY
X-Gm-Gg: ASbGncv5715km+UNDTmclN+WApy+MwYke8GYij79UYdaf95MfqZLUuhcqTUxTSv429P
 I4QmPrHqmqDRl2q33VKs5F3///3p1qXf8y2PV7I33ySkErGI0jMZNwmsdjcFWSagnPZMKeVsQqa
 4c6WXsdJW2dmi+rUS8dcqnqi7ZXDAo2oN8jhzFN8Yr3dlPYVHD9xONG5OfipFYZdBlCFn3ujyCE
 17wU5nkKTmCnLDZ7ZFjBBqmDHUWxOk0vWRwb2Yhqu1Gtzy8fldS
X-Google-Smtp-Source: AGHT+IG35gD5nxvSBmL5kWAMBHuxkNloXvK1bwSrYvwma27aamP4akCx8oPFPPd7hvMAMLdZIDgPLwLCDUP/oRAls00=
X-Received: by 2002:a05:622a:1803:b0:4ab:6c5a:1fe7 with SMTP id
 d75a77b69052e-4aedbc88d46mr74014751cf.52.1753914494393; Wed, 30 Jul 2025
 15:28:14 -0700 (PDT)
MIME-Version: 1.0
From: Gregg Levine <gregg.drwho8@gmail.com>
Date: Wed, 30 Jul 2025 18:27:38 -0400
X-Gm-Features: Ac12FXx4ukVPiuxzbj7cMP-9LtztHTvOi-hYUSz53UwbF_EvEbbBL59-CzUHN9g
Message-ID: <CAC5iaNEck2wOSoqG8L4nKitQY2ufw3Ag+W5g0XJVAKT4zx8obg@mail.gmail.com>
Subject: Would the list-Owner do me a favor?
To: The development of GRUB <Grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=gregg.drwho8@gmail.com; helo=mail-qt1-x830.google.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, FREEMAIL_REPLY=1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 30 Jul 2025 20:37:22 -0400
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

SGVsbG8hCldvdWxkIHRoZSBsaXN0LU93bmVyIHBsZWFzZSBkbyBtZSBhIGZhdm9yPwpJIG5lZWQg
dG8gaGF2ZSBteSBzdWJzY3JpcHRpb24gdG8gdGhlIGxpc3QgZm9yIGhhbnNvbG9mYWxjb25AYXR0
Lm5ldCBjYW5jZWxsZWQuCkl0IHNlZW1zIHRoYXQgbXkgSVNQIGZvciB0aGF0IGFkZHJlc3MgaGFz
IHN1ZGRlbmx5IHN0YXJ0ZWQgYmxvY2tpbmcKdGhlIGRlbGl2ZXJ5IG9mIGFsbCBlbWFpbCBmcm9t
IHRoZSBHTlUgZG9tYWluIGFuZCBJIGNhbid0IGV2ZW4gZ2V0IHRoZQpzaXRlIHRoZXJlIHRvIHNl
bmQgbWUgdGhlIHBhcnRpY3VsYXJzIHRvIGRvIHNvIHRoYXQgd2F5Li4KLS0tLS0KR3JlZ2cgQyBM
ZXZpbmUgZ3JlZ2cuZHJ3aG84QGdtYWlsLmNvbQoiVGhpcyBzaWduYXR1cmUgd2FzIHN0aWxsIGZp
Z2h0aW5nIHRoZSB0aW1ld2FycywgVGltZSBhbmQgYWdhaW4uIgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
