Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C6E5BC7114A
	for <grub-devel@archiver.kernel.org>; Sat, 14 Jun 2025 17:29:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQUg8-0008KU-6W; Sat, 14 Jun 2025 13:28:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1uQUg7-0008KH-1M
 for grub-devel@gnu.org; Sat, 14 Jun 2025 13:28:27 -0400
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1uQUg4-0003XS-9E
 for grub-devel@gnu.org; Sat, 14 Jun 2025 13:28:26 -0400
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-236470b2dceso27614555ad.0
 for <grub-devel@gnu.org>; Sat, 14 Jun 2025 10:28:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749922102; x=1750526902; darn=gnu.org;
 h=mime-version:user-agent:message-id:date:references:in-reply-to
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=CZpwk2MIbCvSsR6eGbsQi1FW4wxxh9/nZ4h7jHUiFC0=;
 b=QDFLjiSrEDUs5rnSY3aXUmjulKOwk+pA8829v80xRBODlgtcOfuwOSde22sXRTguft
 zv7gSk8kpCKjp0jywgBKXOvKsA5ZZYC7DFu1CEOCF5Q7KqRPr2XGmPDAKxU7bO7gUzm2
 1oeQWtH8aZRDMS03qVdlI6upaZaOgXp43LkrR9rqTShNunaHUVjoKt3BVmkqZNicC19e
 02fCVnu1e9JOx6DHQMBEgQqOTXMRvXsjnZdyckbLsKGENawiKDl23R7JxXgyZJb+svFD
 nRbdFD6d2ur/Cyh6ezv+HEzRq+1IatZ4tZNR/V0dyKb5cl8zvZpDMouEd33ND4HSJeGR
 9BPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749922102; x=1750526902;
 h=mime-version:user-agent:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CZpwk2MIbCvSsR6eGbsQi1FW4wxxh9/nZ4h7jHUiFC0=;
 b=XBLEV6bkHQR/0PnhHiScxJjXrcfm4yS1CXMMqansNncNU2bTlKZ1RsBTiFv0649Nvx
 WNWvOB7MfUHSwqCBDV7daqfeaOWKBK5Qk6qBGmjazZVl7DT7pE15C4I7UXz6WC14sF9m
 54hP7EIqFOEBWyoD1tCYNpc+J766/hAM+ziqAF+q7KQc5nAhHaV3D5BuC2kR4duAfgld
 Sl1imyQvH6S5fA5jFslLdMUADYdlRdViuaD8VKkASGHoJApSvkskie3SoHDSeZvJMgB8
 Y2wC3syugnLOE6Ab4nzKWzOZJkbzZas9Ygd0A/5+R6qA2si5KWahI/EEvw/UhjsclP5J
 PwPg==
X-Gm-Message-State: AOJu0Yw/yJTleU1xrTqBQB1e9p505rly47BOcd4no00XS43wcAjyp5k6
 dEpoGJ/VkAD+d+xtks7nlAh6fOx0dj+r17JHIUfCA2zYd2prUWgaNpVzpZhnkQ==
X-Gm-Gg: ASbGnct+zMByUSgRtuSJvFWX2/moAw9zRXHZqOrSYYjM0ghlZfV48VYlLVHdUrStuZ2
 KyMvUG9xROhKkDlBnIlgtB4aLXDzYLaXkIs/7aLN5UOwV6+g7Sws9Y1T4XsNkHFJ2WIwqGcjHn2
 LDNlgby64yRzdZvfnY211UskghvdFu29C4qCa5Ad3f8bFqdHILF6zcPOkeaw1jf11UsJ/9IhTLg
 nbUai6zZHtfNLYZnvd+gjZHDgTsze5DhveDoBDvuqEwkyaZFnqG2a9+ME+8cZvdBmONdjLdHJAX
 47aSD44KD+9gef2pIqVOT+CPj+yKFXDK9cBftzjNXw==
X-Google-Smtp-Source: AGHT+IHwfILWYhLeDfEbqPQEGoOE6QvMtCJrih856s2b5yFs0RDok0D3QarP8Tb1lSJdgkK6PQPP8Q==
X-Received: by 2002:a17:902:ce07:b0:234:9375:e081 with SMTP id
 d9443c01a7336-2366b3c3d7amr50896595ad.42.1749922102413; 
 Sat, 14 Jun 2025 10:28:22 -0700 (PDT)
Received: from fedora ([2601:646:8081:3770::f55])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2365d88bf0esm32648225ad.31.2025.06.14.10.28.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 14 Jun 2025 10:28:22 -0700 (PDT)
From: Collin Funk <collin.funk1@gmail.com>
To: Alec Brown via Grub-devel <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,  daniel.kiper@oracle.com
Subject: Re: [PATCH 0/2] Fix resource leaks in gnulib
In-Reply-To: <20250610151945.2533808-1-alec.r.brown@oracle.com>
References: <20250610151945.2533808-1-alec.r.brown@oracle.com>
Date: Sat, 14 Jun 2025 10:28:21 -0700
Message-ID: <87y0tui66i.fsf@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=collin.funk1@gmail.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

SGkgQWxlYywKCkFsZWMgQnJvd24gdmlhIEdydWItZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZz4g
d3JpdGVzOgoKPiBDb3Zlcml0eSBmb3VuZCBhIGNvdXBsZSByZXNvdXJjZSBsZWFrcyBpbiBnbnVs
aWIgY29kZSB0aGF0IHRoZSBHUlVCIGlzIHVzaW5nLgo+IFRoZXNlIGZpeGVzIGhhdmUgYmVlbiBt
YWRlIGluIHRoZSBsYXRlc3QgdmVyc2lvbiBvZiBnbnVsaWIgYW5kIEkndmUgYmFja3BvcnRlZAo+
IHRoZXNlIGNoYW5nZXMgdG8gbWFpbnRhaW4gY29uc2lzdGVuY3kuCgpUaGFua3MgZm9yIGZpeGlu
ZyB0aGVzZSBpbiBHbnVsaWIuCgpUaGVyZSB3YXMgYSBsZWZ0IHNoaWZ0IG92ZXJmbG93IGNvcGll
ZCBmcm9tIEJpbnV0aWxzIHRoYXQgd2FzIGZpeGVkCnRoZXJlIHllYXJzIGFnby4gSSBzZW50IGEg
cGF0Y2ggYSB3aGlsZSBhZ28gdGhhdCBnb3QgbG9zdCBpbiB0aGUgbm9pc2UKWzFdLiBGaWd1cmVk
IHlvdSBtYXkgd2FudCB0byByZXZpZXcgaXQgc2luY2UgaXQgaXMgc2ltcGxlLgoKQ29sbGluCgpb
MV0gaHR0cHM6Ly9saXN0cy5ub25nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUt
MDUvbXNnMDAwMjcuaHRtbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
