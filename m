Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41850CD8CAC
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 17:49:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqGqS-0003un-BZ; Tue, 10 Oct 2023 13:48:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qqGqQ-0003uL-IZ
 for grub-devel@gnu.org; Tue, 10 Oct 2023 13:48:34 -0400
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qqGqO-0001JJ-N7
 for grub-devel@gnu.org; Tue, 10 Oct 2023 13:48:34 -0400
Received: by mail-vk1-xa34.google.com with SMTP id
 71dfb90a1353d-4a18f724d47so664041e0c.3
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 10:48:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696960111;
 x=1697564911; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=7NJgXv0GhjLv2sEjhruXzvbojnRusGMhgN4idWSznRY=;
 b=Ta8gtOjNxG8D2+ukNJ25DF9ibjjAAyiA1QEmu/D0oOLb/fBJ54zQOBcLNzFGDH23fE
 +uqqUIacE4azoOEYM81O5pfbbwPXknfQa4sHa/yhKoWHLRX6sURRZfEKv61QUlrv4Xjf
 t32RmQFo2UDhyKtzYi3Q+JSLE5+FvQOaprWemo+hR+t/9u2vj1ULN98/6XRwzBWSsWbZ
 LaMbueXWDmQLkyj7xdqemPkMV6OkqDyAm+2EDL6x9pbX4vtlL/3bK+3zqnQ0lEjyXSM6
 daahIJpAkyMpkRKJK1Exkrit4XkmRuf993Cda/2fK08rVJviBINuW8lA6eHQYllyS6fY
 K0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696960111; x=1697564911;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7NJgXv0GhjLv2sEjhruXzvbojnRusGMhgN4idWSznRY=;
 b=ucJ8+NMuDeelrJYbd00bTjUbCExubXUetcEX3DSIpS5vAsIEjEaS/CzGMD2EZO4T1x
 t6WTst8hVyTVo3hJlHT7WBRfPE/hMG97sQ1rq3gbO4EYt3LvW2MlJYoXkRQ0psT1p0+p
 RrkzesAF1kVL/G+iP+nwkw16WydoT9NEXdeuFt/Ik2jfyeQyrZN6xdMs0ZjB4Qau8oaD
 JklAkRnwFaC16wRU9sHEI7nXaeSJc0s0BbWaY0kMBdGf/sg32o8fV/GXXWc8RFWN1G4P
 xoGNHUfhMEZLxaj7L9XtCkCZnTdwVRxSFnOD+njbF1GDrrDhaTHWvyFQPtZwQSDStDZL
 EUyg==
X-Gm-Message-State: AOJu0Yw7Jz+oeBkuNjYqM73yQk3QTus+vN09tLiSB6R1WEaIDk/fy7nz
 lhuM0egKIwMHIIkdxuWCYaI82Q==
X-Google-Smtp-Source: AGHT+IGiR7HZ6otmLYPQejJih8UlcyVtxHS5HNNCSczxavm4OIIYIow4GxiWjiyRZyuoHdEePMnfWw==
X-Received: by 2002:a1f:e143:0:b0:4a0:6fa5:b08a with SMTP id
 y64-20020a1fe143000000b004a06fa5b08amr4388511vkg.8.1696960111093; 
 Tue, 10 Oct 2023 10:48:31 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 h3-20020a05612200c300b004997b237391sm2173653vkc.38.2023.10.10.10.48.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Oct 2023 10:48:30 -0700 (PDT)
Date: Tue, 10 Oct 2023 12:48:23 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 09/13] autogen: Accept python3.10 as a python alternative
Message-ID: <20231010124823.049609be@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JOXm+OYOkzNdrhoufPH9vZ1VvhkuM6oEoPyY0ZdDf953Q@mail.gmail.com>
References: <CAEaD8JOXm+OYOkzNdrhoufPH9vZ1VvhkuM6oEoPyY0ZdDf953Q@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a34;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa34.google.com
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

T24gU3VuLCA4IE9jdCAyMDIzIDE2OjAxOjEwICswMjAwCiJWbGFkaW1pciAncGhjb2RlcicgU2Vy
YmluZW5rbyIgPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKCj4gCgpXb3VsZCBiZSBuaWNlIHRv
IGhhdmUgdGhpcyBtb3JlIGdlbmVyaWMuIE90aGVyd2lzZSwgdGhpcyB3aWxsIGJlCmFub3RoZXIg
dGhpbmcgdG8gY29udGludWFsbHkgdXBkYXRlIGFuZCBtaWdodCBub3Qgd29yayBmb3Igb2xkZXIK
TmV0QlNEcy4gUGVyaGFwcyBzb21ldGhpbmcgbGlrZToKCiAgZm9yIGkgaW4gcHl0aG9uMyBgc2Vx
IC1mICdweXRob24zLiVnJyAyMCAtMSAxYCBweXRob247IGRvCgpHbGVubgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
