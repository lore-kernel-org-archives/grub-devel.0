Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lSylQ-0006nl-Jk
	for mharc-grub-devel@gnu.org; Sun, 04 Apr 2021 05:09:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50252)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lSylN-0006nZ-Qd
 for grub-devel@gnu.org; Sun, 04 Apr 2021 05:09:46 -0400
Received: from air.basealt.ru ([194.107.17.39]:38520)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lSylK-0007Y3-Ol
 for grub-devel@gnu.org; Sun, 04 Apr 2021 05:09:45 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id 2869558951E; Sun,  4 Apr 2021 09:09:36 +0000 (UTC)
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com
 [209.85.208.173])
 by air.basealt.ru (Postfix) with ESMTPSA id 3E03C589425
 for <grub-devel@gnu.org>; Sun,  4 Apr 2021 09:09:31 +0000 (UTC)
Received: by mail-lj1-f173.google.com with SMTP id z8so9806662ljm.12
 for <grub-devel@gnu.org>; Sun, 04 Apr 2021 02:09:31 -0700 (PDT)
X-Gm-Message-State: AOAM530NWdM4NF2orQCZcm0HWR3l5t4zvf1+FuTwAnlptMXvp+d2njqP
 h4GFV1biR5S8Omi57xw7MMhk1FwqwIAdj1z1OQc=
X-Google-Smtp-Source: ABdhPJw8IOyksy/kNcCbkY+j4+18sP4J8TKH7tod0DQZdDWt+TIbeyUGz/m1h8Le6NOmsEQ8adKKVD1M0At9Wh0xq1Y=
X-Received: by 2002:a2e:b54b:: with SMTP id a11mr12771902ljn.240.1617527370997; 
 Sun, 04 Apr 2021 02:09:30 -0700 (PDT)
MIME-Version: 1.0
References: <2b4e5ee2-397e-e96e-0072-be2556827879@gmx.de>
In-Reply-To: <2b4e5ee2-397e-e96e-0072-be2556827879@gmx.de>
From: Nikita Ermakov <arei@altlinux.org>
Date: Sun, 4 Apr 2021 12:08:55 +0300
X-Gmail-Original-Message-ID: <CANA1cBJ+HeY+i3c4VJsd1J4P5XNR6Y_OfE+QBvLCVnK8UxuVTw@mail.gmail.com>
Message-ID: <CANA1cBJ+HeY+i3c4VJsd1J4P5XNR6Y_OfE+QBvLCVnK8UxuVTw@mail.gmail.com>
Subject: Re: GRUB loader support for RISC-V Linux
To: Heinrich Schuchardt <xypron.glpk@gmx.de>, Atish Patra <atish.patra@wdc.com>
Cc: GRUB development mailing list <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=194.107.17.39; envelope-from=arei@altlinux.org;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 04 Apr 2021 09:09:46 -0000

Hello!

On Fri, 2 Apr 2021 at 18:06, Heinrich Schuchardt <xypron.glpk@gmx.de> wrote:
>
> I have seen these alternative patch series implementing launching Linux
> via the RISC-V EFI stub.
>
> Nikita Ermakov, 2021/03/24
> [PATCH 0/2] Linux loader for riscv64
> https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00343.html
>
> Atish Patra, 2020/04/26
> [PATCH RFC/RFT 0/3] Add grub loader support for RISC-V Linux
> https://lists.gnu.org/archive/html/grub-devel/2020-04/msg00203.html
>

I'm sorry, I overlooked the patch series by Atish and the discussion thread.
I guess the series by Atish is better than mine because it uses the
single loader (efi/linux.c) for arm and riscv.
Also, I didn't implement the suggestions from this thread:
https://lists.gnu.org/archive/html/grub-devel/2020-04/msg00203.html

-- 
Thanks,
Nikita
B8 00 4C CD 21

