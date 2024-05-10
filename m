Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3EC68C25B10
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 07:43:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5KuA-0001OE-75; Fri, 10 May 2024 03:42:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1s5Ku5-0001Nx-Lv
 for grub-devel@gnu.org; Fri, 10 May 2024 03:42:54 -0400
Received: from d.mail.sonic.net ([64.142.111.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1s5Ku2-0000yR-IA
 for grub-devel@gnu.org; Fri, 10 May 2024 03:42:53 -0400
Received: from 192-184-189-121.static.sonic.net
 (192-184-189-121.static.sonic.net [192.184.189.121])
 (authenticated bits=0)
 by d.mail.sonic.net (8.16.1/8.16.1) with ESMTPA id 44A7gjkm027405;
 Fri, 10 May 2024 00:42:45 -0700
From: Forest <forestix@nom.one>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v5] cryptodisk: allow user to retry failed passphrase
Date: Fri, 10 May 2024 00:42:45 -0700
Message-ID: <rtjr3jdb3fic1qro8phq9hha4dmd5rl1vv@sonic.net>
References: <lnri3jlf7o577f0p3kug5idnjeoiqqpvp9@sonic.net>
 <ZjuVF8aqEZcnKbyY@tomti.i.net-space.pl>
In-Reply-To: <ZjuVF8aqEZcnKbyY@tomti.i.net-space.pl>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVbIJGBbGqeJjBQTpGaY2l1MqMK4zzZw36cIXvefSdZutNT7gWN6CakwrcfYY7NJ5ZdEo2sGT+RgVh1Je3D60mSK
X-Sonic-ID: C;OOH946AO7xGJXvSiZlNSvg== M;XmgZ5KAO7xGJXvSiZlNSvg==
X-Sonic-Spam-Details: 0.0/5.0 by cerberusd
Received-SPF: pass client-ip=64.142.111.50; envelope-from=forestix@nom.one;
 helo=d.mail.sonic.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

VGhhbmtzLCBEYW5pZWwuIFRoYW5rcywgR2xlbm4uCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
