Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oJcRt-0001Mx-UD
	for mharc-grub-devel@gnu.org; Thu, 04 Aug 2022 11:07:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50056)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1oJcRs-0001Kc-IL
 for grub-devel@gnu.org; Thu, 04 Aug 2022 11:07:44 -0400
Received: from mail-yb1-xb2c.google.com ([2607:f8b0:4864:20::b2c]:38482)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1oJcRq-0004jv-VP
 for grub-devel@gnu.org; Thu, 04 Aug 2022 11:07:44 -0400
Received: by mail-yb1-xb2c.google.com with SMTP id i62so31667169yba.5
 for <grub-devel@gnu.org>; Thu, 04 Aug 2022 08:07:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=TUyL93kXOU0ZcEN+cSdBv1EsVsJnI/bB8i/t5fwRHms=;
 b=MdoH5Ez2ywjNDdB0a5mHGBx7MgIGO17S0+6qoz7F48nmR1PvtROyB98EdZMfmxvBos
 DB4Rs5FaFiYq7bCjH7V4SwQPQVta5cYceHm2Av5RmInk/1xXTFxdMVIDx9Ivd1oFc6A2
 znq15J8j7PMRc5o9ETw5e2rW9tPnkbSplJEsb3ukVxPb6t3r+19M7JW3fl6BcDMovSFj
 gsJZq646sXVtRTysIV8mBEUMSwVGAwrG7HaY4wF2vek40aeZCk6pH0M7Vu+oWKXRvuW+
 OGLXtbL42igaj/waWdONi/uQrXmHnlAL3Po3WJ3DqChyWQpdIeYs1XIoskM2fbzi8NfE
 +L/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=TUyL93kXOU0ZcEN+cSdBv1EsVsJnI/bB8i/t5fwRHms=;
 b=zjRMJJ+EKQUFDHfWqeVrdH34pWPubvM6nRXL1Gf2wkh63bzQcTVeBJXnHERTuR/4f9
 Fb4Q5MCx7xiSCNQOsuGQNa9VTD+cXILVQrVQqnhzjw82QRalSBG1nU19sdFLkKmSg44Q
 q/JzWx2sP76Tgv0yun9dJpwF1B1xKf7ArcmPGW5C1ONSt69t74MsplNc3NF0yJ8LdO9Q
 utNyivYj8j573TgaEVbqtPQkdlAvcvxQrDkEljYr2HzAC+sgEq+oHmwySVEpADATa44T
 GFBjSbmcSTjukxbuHkpHzuXhQGcmwY1+BVrgqkf9uVhxZmfbVdAl1hYWQRddPMo42HGN
 i1sg==
X-Gm-Message-State: ACgBeo11UxTM4AxBMYAPfVFVGMI83v/lzQGPVb6508ZHEOkIvaB2rW/w
 bveNJDi15TNbfVNvavbOTZXPaTmCXEzFBeXPy8s+bRB+ukg=
X-Google-Smtp-Source: AA6agR6lnZ8EfACK8Vb93/ovAhYXJMU5DPjFfVxaT+MQsitIWMuLW0YAH1MSJjCpFJURs13AznQEviuUo/F/Akh3VVo=
X-Received: by 2002:a25:3b8e:0:b0:678:4baf:561f with SMTP id
 i136-20020a253b8e000000b006784baf561fmr1735278yba.469.1659625661589; Thu, 04
 Aug 2022 08:07:41 -0700 (PDT)
MIME-Version: 1.0
References: <20220723112042.43157-1-zhangweilst@126.com>
 <20220803153305.heiwfxtmv74wwme2@tomti.i.net-space.pl>
In-Reply-To: <20220803153305.heiwfxtmv74wwme2@tomti.i.net-space.pl>
From: Wei Zhang <zhangweilst@gmail.com>
Date: Thu, 4 Aug 2022 23:07:30 +0800
Message-ID: <CAOWMExzqWrJnRYGanTqAXeRbAQXD6PfzF5jUM-PdaqDJcc=37w@mail.gmail.com>
Subject: Re: [PATCH V2] i386: Using 64-bit boot protocol for 64-bit linux
 kernel
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Wei Zhang <zhangweilst@126.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2c;
 envelope-from=zhangweilst@gmail.com; helo=mail-yb1-xb2c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-List-Received-Date: Thu, 04 Aug 2022 15:07:45 -0000

On Wed, Aug 3, 2022 at 11:33 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Sat, Jul 23, 2022 at 07:20:43PM +0800, Wei Zhang wrote:
> > From: Wei Zhang <zhangweilst@gmail.com>
> >
> > Currently GRUB boots linux with 32-bit protocol for 64 bit kernel.
> > Thus if both GRUB and linux kernel are in 64-bit, we'll have to go
> > through 64-bit grub -> 32-bit boot protocol -> 64-bit kernel
> > transitions, and extra instructions have to be executed in the kernel.
> >
> > Since linux has long ago supported 64-bit boot protocol, we can take
> > advantage of that to directly boot to 64-bit kernel.
> >
> > To do this, first we determine whether the kernel is 64-bit by
> > xloadflags (since linux boot protocol 2.12), then we build the
> > identity-mapped page table required by the 64-bit kernel, and that's
> > it. The memory needed by the page table is allocated after the
> > protected kernel image proper.
> >
> > So if we're in 32-bit GRUB to boot a 64-bit kernel, the transition
> > will happen before handing over to the kernel, and if we're in 64-bit
> > GRUB, we don't have to go down to 32-bit and back to 64-bit. The
> > 32-bit kernel boot process will not be affected.
> >
> > Tested on my 64-bit machine and QEMU.
>
> Could you tell us what target and platform you configure for the GRUB?
> Or send us full GRUB configure command you use?

Sure, I mainly focused on x86, and my configure command is:
./configure --target=x86_64 --with-platform=efi

I didn't examine other targets, e.g. arm64 and sparc64 etc. But if
there are similar issues on those targets too, I'll definitely like to
work on those too:)

Thanks for your reply.

Wei Zhang

