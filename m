Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUAR4-0007Do-Tt
	for mharc-grub-devel@gnu.org; Wed, 07 Apr 2021 11:49:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39914)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lUAR1-0007De-U9
 for grub-devel@gnu.org; Wed, 07 Apr 2021 11:49:41 -0400
Received: from air.basealt.ru ([194.107.17.39]:43824)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lUAQz-00056i-AI
 for grub-devel@gnu.org; Wed, 07 Apr 2021 11:49:39 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id C4B4B589849; Wed,  7 Apr 2021 15:49:32 +0000 (UTC)
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com
 [209.85.167.51])
 by air.basealt.ru (Postfix) with ESMTPSA id DCBB058951E
 for <grub-devel@gnu.org>; Wed,  7 Apr 2021 15:49:30 +0000 (UTC)
Received: by mail-lf1-f51.google.com with SMTP id n138so29326348lfa.3
 for <grub-devel@gnu.org>; Wed, 07 Apr 2021 08:49:30 -0700 (PDT)
X-Gm-Message-State: AOAM532TkQE3IXjrEo0OYNtSl9VzKPN0UWMtf/wdYef65GZ3qGZRz05p
 dCOURyo0NIQbU/MvUWdGuje9p4sWY7dJQgqY8bc=
X-Google-Smtp-Source: ABdhPJwTACQYBUGICO1L6glPrw6TOVIZtxgEBLzO/Q66VPo1LvoB+OWLvxNv4LXo+uQzJvCZqzJ+xL4tQI1Z+irJ9aM=
X-Received: by 2002:a19:850b:: with SMTP id h11mr2918394lfd.283.1617810570620; 
 Wed, 07 Apr 2021 08:49:30 -0700 (PDT)
MIME-Version: 1.0
References: <38C8B1A2-FCC0-4472-BE47-2A4AABD355F7@wdc.com>
In-Reply-To: <38C8B1A2-FCC0-4472-BE47-2A4AABD355F7@wdc.com>
From: Nikita Ermakov <arei@altlinux.org>
Date: Wed, 7 Apr 2021 18:48:54 +0300
X-Gmail-Original-Message-ID: <CANA1cB+8yO-T-GMU7naFf2PozZjoyM-0zzAQL+Bz1tZL8VjyWg@mail.gmail.com>
Message-ID: <CANA1cB+8yO-T-GMU7naFf2PozZjoyM-0zzAQL+Bz1tZL8VjyWg@mail.gmail.com>
Subject: Re: GRUB loader support for RISC-V Linux
To: Atish Patra <Atish.Patra@wdc.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 GRUB development mailing list <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Wed, 07 Apr 2021 15:49:41 -0000

Hi Atish,

Thank you for the answer.

On Sun, 4 Apr 2021 at 18:42, Atish Patra <Atish.Patra@wdc.com> wrote:
>
> Hi Nikita,
> Yes. It was discussed earlier that we should consolidate riscv & ARM64 im=
plementation as the ARM64 has a very generic implementation. RISC-V should =
also use LOAD_FILE2 always.
>
> However, I couldn=E2=80=99t get time to revise the patches. I am on leave=
 until May. Is it possible to revise your patch series based on above sugge=
stions ? You can takeover my patches if you want or just start from the scr=
atch.
>
Yes, I will try to implement these suggestions.

--=20
Thanks,
Nikita
B8 00 4C CD 21

