Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56745C3ABB0
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:11:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7xs-0006E9-Na; Sat, 03 May 2025 04:11:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7xr-0006E1-OU
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:15 -0400
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7xq-0001Jg-0U
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:15 -0400
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-54af20849bbso3162107e87.0
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259872; x=1746864672; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=0ZmRCowUBNBXoQ/zJIcXgl61tbEaiYyiYY6LJY3ra2I=;
 b=cPBrakLVJlsIdRyT9f0JxusjaA/i1ZHELsFoh83Ru19vX7WSxQZxeBcGUzEDfiNBrc
 ImDPiUVqBfQgpsGruRC3Y+nlbw3hf6KRBLrIEOyrsU+4Yq6wn4pfqNQkVUygT3whRUaN
 oAzE+N0KKabl+3mwyVnJgVkGq5nztP+nGSmMBFe9hVWY3YG8CGsTdN3Hmv+oNy6E57kJ
 hGIUACDfL7L5IQqE7O3wtxkoFqE5+YCeQUyTZ3vHFktcvJiDMHe0eHHpZfhnP+26K7c9
 r/lZ3IiT1bvFQnUb5BXSkOFPkFEY7Q35EhRmtVOkg/Rtr3tG8Eo3Ny4FvKEJQNgQ/EY9
 41jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259872; x=1746864672;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=0ZmRCowUBNBXoQ/zJIcXgl61tbEaiYyiYY6LJY3ra2I=;
 b=wtyMIFQ0djVMHfCd1yCwSpyJNKAmnXh0OTm+4AQznGglMmZULDVKtXdLRqn4LGHH19
 s4mYmPEDo4Nwkscv72MiV+E0mpkt8eGEby2iHdDoSeYFHv5oI3XxNlz5YdCTXsB6TS8v
 zVrxelQ16T+E3wqPymO6ahqupykN13IhUDO7U0MD9xGtSnTWr5LWUcjnkictFruvGBuj
 ZrtswQ03CANB31YY1QVZptGuZVT724LnnKupKGg3p+tK9wyhxG7pC1vgz2f0guyRkG6G
 A3cIOgQ3YGJ6CRaeVNVgl9S/t0nkMGnBcsDEIpA3wKxrWuaxYbzimE5RDN9s319hIs01
 SvdA==
X-Gm-Message-State: AOJu0YxmS/cgWPxiIOJHdgfjHsYG9qIVBCXJZwNvUwy8yH5D8tsYrvfg
 KcM8mgheXz4hDRGJuYOSf0yoj1QdGfNnEiOoanRCd75TKG4Lze1UDIyfzg==
X-Gm-Gg: ASbGncsERJlKY/keKDJvBQDVbhLy/s8u0sGcjoBNBlehS9eDuDHQ/gDBXyQDVysESxc
 BwWKmYjr7Q8Xo41XttiHzO2eSobDrpdk+LogDOnqNjdjaYEjgpG1kLgEl7UZJp2VzGTJAjyXpm7
 IRWO3S4HmV/sqNO5dUu73vaWsDNdI/8MkSxagI4J+hbv5M4xF6Nuibnth07f+/8Kjcl3NqyWHxe
 MMZBjD0dSAAirFNMVmtHxjjMIuNH/by46AxtTo6XBZnFm/cI3CVauLzxmuu/wUO0g0kVvkn3GSl
 112gv3lBnPOM1oD5oBznlmrLZmbtnNGDtw==
X-Google-Smtp-Source: AGHT+IFkagTtHIPCqCLuJoyeH1OZUjefRL+8dKhYOOhXOIjHxV0wkAgVqfcRVxBWCKHxGw9UnEFi8w==
X-Received: by 2002:a05:6512:1113:b0:549:7354:e4d1 with SMTP id
 2adb3069b0e04-54fa4f846e7mr105474e87.38.1746259871596; 
 Sat, 03 May 2025 01:11:11 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94ee6ccsm703616e87.122.2025.05.03.01.11.10
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:11 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 0/9] Fix compilation and installation on cygwin and mingw
Date: Sat,  3 May 2025 08:06:48 +0000
Message-ID: <20250503081104.13555-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12a;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12a.google.com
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

SSByZWNlbnRseSBib3JrZWQgbXkgR1JVQiBpbnN0YWxsLCBib3RoIG1haW4gYW5kIGZhbGxiYWNr
LiBJIGhhZCBubyBleHRlcm5hbAptZWRpYSBidXQgY291bGQgYm9vdCBpbnRvIHdpbmRvd3Mgdmlh
IEVGSSBtZW51LiBJIGRpc2NvdmVyZWQgdGhhdCBvdXIKY29tcGlsYXRpb24gYW5kIGluc3RhbGxh
dGlvbiBmcm9tIHdpbmRvd3MgaXMgYnJva2VuLiBIZXJlIGlzIHRoZSBzZXJpZXMgb2YKcGF0Y2hl
cyB0byBmaXggaXQKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
