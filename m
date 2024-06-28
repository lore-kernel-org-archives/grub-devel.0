Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB304C2BD09
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 11:55:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sNAC5-0007no-R3; Fri, 28 Jun 2024 07:55:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sNAC4-0007ln-TB
 for grub-devel@gnu.org; Fri, 28 Jun 2024 07:55:08 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sNAC3-0001BB-B7
 for grub-devel@gnu.org; Fri, 28 Jun 2024 07:55:08 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2eabd22d3f4so4685591fa.1
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 04:55:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1719575705; x=1720180505; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=bOX0+2IvKFMl2tbKNpr2OxtZ/lF2urD25woxggSOtzw=;
 b=jVU+9N9pTvvx644PiT0tA08xDvDQTEivQlXj+C74IX5gqJ5iLH6TlBdwsoHcEe4Xna
 Kb2TdEdlHXY8ppCv/2cxz2miqLn6xbC+wmNzdRMPwZWxv1EaLUgXiIZ/NevtR5R+wbGP
 uRR509RNtqK4VQ3I/RWisVPNKa7xWADJA5GZsUpsoGhp8G7N5Ru7efgyyfZtfpzMXhQL
 Tsu4qUPFWoB5ED2vT7Sk+kQ1Vcklab1bFA24Kro5Jhn3a5fcASWDXPr6raP7+0ycvaGG
 IlnYShWANCetrqGem6EvESN4jkYsZD1lXsS9dOa1AzbPSyhhp2sr8XjEBmpiV8q7M6c+
 jYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719575705; x=1720180505;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=bOX0+2IvKFMl2tbKNpr2OxtZ/lF2urD25woxggSOtzw=;
 b=ocgB24/6yjBJI3wW7d91Om9o3C7PL/2eJom/Kjqc8ugNUZcOFvLuSUvMfJTSZSY8iV
 zR/zFH1FHMnjR91rermsH7ddWv5MKPVHUAhLyzPNR3xTJdjX4OZyIO/lXQFHEo2+reHN
 9fJgzjuQF84v6AJyUW8wKAnectHi2rak2Weq81K/Lz+PwwhU/HOLNcbECpl+tqiJrTOA
 y0a/cFUbvx9gDIp0Hp+29ep4xu6ec25wIh/ANEXs2EwEfpY50aWSwqTORFJVvUtmhTyP
 P5k/E2hHVLhvAXe5u0BNyCizTdnd6oQaLqMcPdIgTtCW2URNl14fKyePpDbmSlN08z0E
 5Njw==
X-Gm-Message-State: AOJu0YzPjXXQyDEVosHqE9EhII5/yXRQx4nAlmDu8rOANKyCfqXlmNlc
 Ykjvr0iD0EE5QyAoaYKXh6r/q9gVcAZN0U9y44MkfYxJ2As1/soHkNPz2EjPotIURAULV8xcAxC
 tDP5wOsJ1AIu9I8ITGP8ThIUv6Gw=
X-Google-Smtp-Source: AGHT+IFu/UI92bDhY7FFieuXp6OyHcTIpY2vi5U1QF6H4OkHyy4vMw+eoKfogZfACUuqSD62C/zRKRp0nh4PJySgtzg=
X-Received: by 2002:a05:651c:1046:b0:2ec:6756:e3ea with SMTP id
 38308e7fff4ca-2ec6756e4d7mr75904001fa.43.1719575704425; Fri, 28 Jun 2024
 04:55:04 -0700 (PDT)
MIME-Version: 1.0
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-13-glin@suse.com>
In-Reply-To: <20240628081908.32502-13-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 28 Jun 2024 14:54:53 +0300
Message-ID: <CAEaD8JN3AUO9wqNTsOGUnhjkOs-rV7GU+W8vOV3fUb52yLL3WQ@mail.gmail.com>
Subject: Re: [PATCH v18 12/25] key_protector: Add key protectors framework
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, 
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, 
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com, 
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com, 
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com, 
 Stefan Berger <stefanb@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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

PiArICBpZiAocHJvdGVjdG9yID09IE5VTEwgfHwgcHJvdGVjdG9yLT5uYW1lID09IE5VTEwgfHwg
Z3J1Yl9zdHJsZW4gKHByb3RlY3Rvci0+bmFtZSkgPT0gMCkKPiArICAgIHJldHVybiBHUlVCX0VS
Ul9CQURfQVJHVU1FTlQ7Cj4gKwpIZXJlIGFuZCBpbiB0aGUgb3RoZXIgcGxhY2VzIHlvdSBtaXNz
IGdydWJfZXJyb3IuIE5vdGUgdGhhdCB0aGUKbWVzc2FnZSBpbiBzdWNoIHRlY2huaWNhbCBjYXNl
cyBzaG91bGQgYmUgbGVmdCB1bnRyYW5zbGF0ZWQgKG5vIE5fCm1hcmspLgoKPiArICBpZiAocHJv
dGVjdG9yID09IE5VTEwgfHwgZ3J1Yl9zdHJsZW4gKHByb3RlY3RvcikgPT0gMCkKClJhdGhlciB0
aGFuIGNoZWNraW5nIHN0cmxlbiBqdXN0IGRvIHByb3RlY3RvclswXSA9PSAnXDAnCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
