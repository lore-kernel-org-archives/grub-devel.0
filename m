Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7D6CC3DA7F
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 06:24:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seTuP-0006J4-9T; Thu, 15 Aug 2024 02:24:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1seTuN-0006Im-GG
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:24:27 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1seTuL-0002jE-TB
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:24:27 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2f032cb782dso5162401fa.3
 for <grub-devel@gnu.org>; Wed, 14 Aug 2024 23:24:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1723703064; x=1724307864; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=zxFnejdnbUmN8EbgvnN4pBN+CibhbvCQfcsN5Ll1TqE=;
 b=IVxTdym9HR0E1smoZj5+c3cgygbSdKAvLUi8GYmtMBvqJ/VosTY7eOSvLpW+XU2BKf
 tL5hGbeuU+ogA2vppKxvTPuP9e+NVGTyANMZxFWFpwG4E+EHm3FEVuN5SZYdLPP8YgJ5
 tSX5XMcr2s0fU2htFdmfrHPeLppxD0BtCgr8OFLKiT7MWJ0u4SkZJiDgiczq6jzjO4ag
 4ctfs3blsLbHyKkdO/1HYiq/aTdfqrhgOKEslYk7rbqauMvIWvDTIZoGAV/lRoJ/5iET
 o31UGO5/NcxwH7d1c+xZjVqk4s1yWbCLLf7l1ElJDZvNhBMpBIwo92kEmV9Cwr6Kdm/X
 TFGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723703064; x=1724307864;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zxFnejdnbUmN8EbgvnN4pBN+CibhbvCQfcsN5Ll1TqE=;
 b=JEoN0sn4etXedD466BYYUXaRDCXq17DM5C9wAJVKvUfMaraQAE0vHXXVmb7HsF1tPK
 b3JtNdAW08xBHTgRuHdiGMjuhc9J8k98ZLlqfyLwPNiPWNsl2dqLJADZ9taaXo2x3A++
 3tIc2FAUkepeOxV7FWuFqRIvFamn51N4H7wV5VFFtJ5uz3TB9lyoKmpJsw7dqLL5xqhd
 gf6HF4klypJZVz299hCl9eR2lf2/80Vj+CW9/sPQrFYDZY10sqFhKfz57YbkR3YtW2qr
 HumIKr84/cYUqiWJJRHgGyB1UDOImiOY1Y85o/Y+0ZRm9ub8LhIlh79Vux9mmGofedON
 HNCA==
X-Gm-Message-State: AOJu0Yw8qNrBLdKuZ+OBYib/YJiGNDkcJqAC1UQSZ++xFCf+TkzQ8O4w
 GI7fYAydH5PxUP7XWLixy9dSYWdpNWqTe/zn6yx82Ph5IF6uqV7BuWSTk8e0w8o=
X-Google-Smtp-Source: AGHT+IH5tc8VTA0GvgaqD5zkrEAYWUCbiWYqHBeXpn7/v6Uui0GyLka2PBPgtiIHHpaNHJaom8bKGg==
X-Received: by 2002:a2e:5109:0:b0:2ee:88d8:e807 with SMTP id
 38308e7fff4ca-2f3aa1b742amr27125571fa.16.1723703063403; 
 Wed, 14 Aug 2024 23:24:23 -0700 (PDT)
Received: from GaryLaptop (111-240-141-84.dynamic-ip.hinet.net.
 [111.240.141.84]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7127ae738e2sm498328b3a.96.2024.08.14.23.24.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 14 Aug 2024 23:24:22 -0700 (PDT)
Date: Thu, 15 Aug 2024 14:24:18 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 05/25] libtasn1: adjust the header paths in libtasn1.h
Message-ID: <20240815062418.hh2yhe4crvn7rzez@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-6-glin@suse.com>
 <20240814154135.eqtrkozd3xqesjgk@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240814154135.eqtrkozd3xqesjgk@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=glin@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBBdWcgMTQsIDIwMjQgYXQgMDU6NDE6MzVQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE4OjQ4UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gVXNlIHRoZSBncnViIGhlYWRlcnMgaW5zdGVhZCBv
ZiB0aGUgc3RhbmRhcmQgUE9TSVggaGVhZGVycy4KPiAKPiBBZ2Fpbiwgd2h5Pwo+IAoibGlidGFz
bjEuaCIgaXMgdG8gYmUgaW5jbHVkZWQgYnkgdXNlcnMsIG5vdCBvbmx5IHRoZSBsaWJyYXJ5LiBJ
ZiB0aGUKUE9TSVggaGVhZGVycyBhcmUgdXNlZCBoZXJlLCB0aGVuIHRoZSB1c2VycyBoYXZlIHRv
IGFkZCBDUFBGTEFHU19QT1NJWApiZWZvcmUgdXNpbmcgdGhlIGxpYnJhcnksIGFuZCBJIGZlZWwg
aXQncyBub3QgbmVjZXNzYXJ5LgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
