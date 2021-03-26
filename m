Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lPrk7-0003oM-3I
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2021 15:03:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44128)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lPrk5-0003mv-75
 for grub-devel@gnu.org; Fri, 26 Mar 2021 15:03:33 -0400
Received: from air.basealt.ru ([194.107.17.39]:57508)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lPrk2-00068C-Vx
 for grub-devel@gnu.org; Fri, 26 Mar 2021 15:03:32 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id 97B30589441; Fri, 26 Mar 2021 19:03:27 +0000 (UTC)
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com
 [209.85.167.51])
 by air.basealt.ru (Postfix) with ESMTPSA id 6E83E589425
 for <grub-devel@gnu.org>; Fri, 26 Mar 2021 19:03:25 +0000 (UTC)
Received: by mail-lf1-f51.google.com with SMTP id b4so9168701lfi.6
 for <grub-devel@gnu.org>; Fri, 26 Mar 2021 12:03:25 -0700 (PDT)
X-Gm-Message-State: AOAM532NthSpEJMSLbEk7QGZgKVAMpAdoce6jWD8plpkvgRe2LMuRRLR
 egD8cTCJnoTqFe5Vj3v2itbql5gvvMc/BrxYB4s=
X-Google-Smtp-Source: ABdhPJz/GY6LAjT5ulTTWGg10vYVqV2I4OXRM6RtScmI09qS+3Y3sdu7d0tEQ9EJhv106t4dtOSrmvTHcSFhQNwkFPA=
X-Received: by 2002:a19:7402:: with SMTP id v2mr8793530lfe.58.1616785405114;
 Fri, 26 Mar 2021 12:03:25 -0700 (PDT)
MIME-Version: 1.0
References: <20210324145028.2867714-1-arei@altlinux.org>
 <20210326170708.4x6ssymu6hpglm4f@tomti.i.net-space.pl>
In-Reply-To: <20210326170708.4x6ssymu6hpglm4f@tomti.i.net-space.pl>
From: Nikita Ermakov <arei@altlinux.org>
Date: Fri, 26 Mar 2021 22:02:49 +0300
X-Gmail-Original-Message-ID: <CANA1cBKEHKLeOxK_V_Ag0j-9EuNZNw7HJmFf5T9HP08YcvUtog@mail.gmail.com>
Message-ID: <CANA1cBKEHKLeOxK_V_Ag0j-9EuNZNw7HJmFf5T9HP08YcvUtog@mail.gmail.com>
Subject: Re: [PATCH 0/2] Linux loader for riscv64
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 26 Mar 2021 19:03:33 -0000

Hi Daniel,

On Fri, 26 Mar 2021 at 20:07, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> Hi Nikita,
>
> On Wed, Mar 24, 2021 at 05:50:26PM +0300, Nikita Ermakov wrote:
> > Hello.
> >
> > In this patch series I would like to add a possibility to load Linux kernel
> > with a EFI stub on riscv64 platform.
>
> Thank you for your patches. Sadly we are in code freeze stage before
> release. So, your patch set does not count as a release material at this
> point. I will take a look at it after release. Sorry for the inconvenience.
>

No problem. Thanks for the answer!

-- 
Thanks,
Nikita
B8 00 4C CD 21

