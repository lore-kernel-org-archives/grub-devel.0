Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMNOo-0005rM-F2
	for mharc-grub-devel@gnu.org; Fri, 12 Aug 2022 01:39:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59030)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1oMNOm-0005pY-O7
 for grub-devel@gnu.org; Fri, 12 Aug 2022 01:39:56 -0400
Received: from mail-yb1-xb2d.google.com ([2607:f8b0:4864:20::b2d]:33735)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1oMNOk-0004L4-Ta
 for grub-devel@gnu.org; Fri, 12 Aug 2022 01:39:56 -0400
Received: by mail-yb1-xb2d.google.com with SMTP id 7so5518ybw.0
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 22:39:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc;
 bh=fVAdi2BjIVhxzwcrIhYHYg1FkfFoOorOB+dn0z/wAvA=;
 b=j5GyFtKwvvBUvmBFI/NIzN1tNQxkRI4HMdimi4z/JPquI/vhShM6iFvieU5Ti5f6WU
 UREHlakYJGLM5RDEBisYNzgItgtzspUK/D6y66eGSmNg3TZRkV0frGStw/tkYLDukK7Q
 L0I6x4R8xHjciTSa6S5Fo4A4qAu6R7AG1w45nO1onmA88CBLN8z1pR5qZf+wLgX/KBzA
 /qjTcEkVhRag0n9Qh4t9XIMWlr5LYddbZuTaYSPBN1hLtWnE8o2xJ/AAsZ1D7ZTNv6nG
 DPGCxSJ1CpO85fcuWCWyvscVZv4tH8dgYK9Dtp42aGCGD3g8jNJ5YzI8f3wZBd273d8L
 PZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc;
 bh=fVAdi2BjIVhxzwcrIhYHYg1FkfFoOorOB+dn0z/wAvA=;
 b=ZgDVMdtaVB6adTwF+jd0+sQXoM7yTYqu7dGPQVyUaVqjESAe9Aduhpn70rUdn2WBIP
 sKKQd7NYkK1ULXuWA2DgtoeqaZBMfQpxVbd7I9/dywUFpiEFleFVhbXeQr8F65FEjXc2
 OkKJm7+nPGfCRY8j7Bp0q5J6wQt7MYed+AYA2H+WoLjh48s/9RABvWfOvY2C5IAdzV+q
 xjQSu8RhN0d73yMrFhGN4QYG/iSORIsZLj/RgniAomV5wz6fOMbeFoBbfmAiT6GN8D3x
 3aSoPvW6lNwqEJQ55HMF4TtO6sUmWDhJWxXiVW3eN0LuO//rfJDoYmslcC2YQx8n34er
 zvOQ==
X-Gm-Message-State: ACgBeo2g65UJdGGq5eLlxJU6Hu8P+LqiT6IWxJBjfPVvrMWtctS/eB+B
 PF2TqhYXsQlye+nQDFE/rGJviMIEcHgtBCLt0Zw=
X-Google-Smtp-Source: AA6agR7UdSbSlsawutdipT0/eHUJfKPRPCi5nObLnmXTNXk9BRyboV484Qe1wrRRMsl9TzklawkhN8/aTs7DnsmjKzA=
X-Received: by 2002:a25:f201:0:b0:683:d3df:792b with SMTP id
 i1-20020a25f201000000b00683d3df792bmr77761ybe.576.1660282793375; Thu, 11 Aug
 2022 22:39:53 -0700 (PDT)
MIME-Version: 1.0
References: <20220723112042.43157-1-zhangweilst@126.com>
 <20220803153305.heiwfxtmv74wwme2@tomti.i.net-space.pl>
 <CAOWMExzqWrJnRYGanTqAXeRbAQXD6PfzF5jUM-PdaqDJcc=37w@mail.gmail.com>
 <20220811171828.bvozp7vsoiqj2d2x@tomti.i.net-space.pl>
In-Reply-To: <20220811171828.bvozp7vsoiqj2d2x@tomti.i.net-space.pl>
From: Wei Zhang <zhangweilst@gmail.com>
Date: Fri, 12 Aug 2022 13:39:42 +0800
Message-ID: <CAOWMExwKMQ8pXKDDH0gtvAPD+o=t79dFBAHpqWbjRfo3s=e6uA@mail.gmail.com>
Subject: Re: [PATCH V2] i386: Using 64-bit boot protocol for 64-bit linux
 kernel
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Wei Zhang <zhangweilst@126.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2d;
 envelope-from=zhangweilst@gmail.com; helo=mail-yb1-xb2d.google.com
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
X-List-Received-Date: Fri, 12 Aug 2022 05:39:57 -0000

On Fri, Aug 12, 2022 at 1:18 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Thu, Aug 04, 2022 at 11:07:30PM +0800, Wei Zhang wrote:
> > On Wed, Aug 3, 2022 at 11:33 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> > >
> > > On Sat, Jul 23, 2022 at 07:20:43PM +0800, Wei Zhang wrote:
> > > > From: Wei Zhang <zhangweilst@gmail.com>
> > > >
> > > > Currently GRUB boots linux with 32-bit protocol for 64 bit kernel.
> > > > Thus if both GRUB and linux kernel are in 64-bit, we'll have to go
> > > > through 64-bit grub -> 32-bit boot protocol -> 64-bit kernel
> > > > transitions, and extra instructions have to be executed in the kernel.
> > > >
> > > > Since linux has long ago supported 64-bit boot protocol, we can take
> > > > advantage of that to directly boot to 64-bit kernel.
> > > >
> > > > To do this, first we determine whether the kernel is 64-bit by
> > > > xloadflags (since linux boot protocol 2.12), then we build the
> > > > identity-mapped page table required by the 64-bit kernel, and that's
> > > > it. The memory needed by the page table is allocated after the
> > > > protected kernel image proper.
> > > >
> > > > So if we're in 32-bit GRUB to boot a 64-bit kernel, the transition
> > > > will happen before handing over to the kernel, and if we're in 64-bit
> > > > GRUB, we don't have to go down to 32-bit and back to 64-bit. The
> > > > 32-bit kernel boot process will not be affected.
> > > >
> > > > Tested on my 64-bit machine and QEMU.
> > >
> > > Could you tell us what target and platform you configure for the GRUB?
> > > Or send us full GRUB configure command you use?
> >
> > Sure, I mainly focused on x86, and my configure command is:
> > ./configure --target=x86_64 --with-platform=efi
>
> This is what I expected. I appreciate your work. Sadly this is not
> a direction which we are heading. So, I have to NAK your patch.

That's OK. This is just a random thought I had when I was going
through the kernel boot code, and I'm happy that you took a look.

> However,
> if you want to improve the EFI boot protocol in the GRUB please take
> a look at [1] and my comments starting at [2]. I would really want to
> see the patch set at [1] updated and at some point merged into the GRUB
> upstream.

I haven't looked into it, but I'll take it if it's not too far beyond my scope:)

>
> If you have any questions please drop us a line.
>
> Daniel
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2021-10/msg00209.html
> [2] https://lists.gnu.org/archive/html/grub-devel/2021-11/msg00084.html

Wei Zhang

