Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8tJ5-0001DL-K0
	for mharc-grub-devel@gnu.org; Fri, 23 Dec 2022 20:26:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p8tJ0-0001Ce-4r
 for grub-devel@gnu.org; Fri, 23 Dec 2022 20:26:30 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p8tIx-0002G2-Ka
 for grub-devel@gnu.org; Fri, 23 Dec 2022 20:26:29 -0500
Received: by mail-pl1-x62c.google.com with SMTP id w20so6278599ply.12
 for <grub-devel@gnu.org>; Fri, 23 Dec 2022 17:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=+6CfRIbdMXD3xg6+JMlA/pskSnsJr7+ByS+eniP+YJA=;
 b=eoYM6RQ07f6mrfB8XMgnak1sYriONcuHFDrKcAhp12gesH8Lqdo64x7rWcktxAYUqh
 Ams4kedm/FjFhPAwZU5phWAfge7245Z0oNV2Y0DwNSnODjwJKgcrzmyMgZ+vmfNOP2rP
 qinuOZEIRIgd/pSLKkj5uhGNZLubvIcRfkvV+I0fkKnrRzzqb4V9Wj95YE3Bq5lX+d0h
 t3rgg1H5EXoQ+rIYhRl2cYfKRTa4nkEm7K5U7iduqPg/bk9/S9eE1oF803Pc6ZQ2h/hy
 qTxMj2DGsMYsmfVmc4/+AkuIhxOzTjHeGP8wewskzmQlQ+on3TE19FiU5SHPMKcds0gM
 LNZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=+6CfRIbdMXD3xg6+JMlA/pskSnsJr7+ByS+eniP+YJA=;
 b=xf3PSX/YSlOdq5z7bYo68ZBgWji523vaKMJDBOHOysRySUj7dLa7LSJ/EX/Cfuxlo2
 CTjwyYAkHJZS/8Nru1M0r8oNvf73DEQ+FKdtdNZNkKWVvoMvKOhk+GkRjM17W5uCl1c3
 G7hblNSj3ccKOXXF9NX0BhFtuqqFPCqWyuJKwh2LKW+IL9yKCfNSTuCZ6A2mqMhPcEdI
 mnNy4jPsJfipug6GMvk6V4Mufri/G1KrVRvZKAcSMw0gp0B88JSCN6twGEU3aIqdWpgm
 TNruXUOVKu8kEE4E4acbiMEFalTGvpJZg37Pob5rAHzyCg5HQBds8AGW1tsYVUxxqS32
 4B1w==
X-Gm-Message-State: AFqh2koCwLHNZoMiLLh1j8PjFhK5Xd7SDSMF5T2GFgWHeJj8jSru4wVs
 /dLrryrmTYp4CMnYpjpfYR4jQA==
X-Google-Smtp-Source: AMrXdXsixT9sscHzEAF9lVYQ8kIWEyaAaZwoRb+xSIi8rWqPFn33/U6DY4l9U30MQuU+g5WWkkBs5A==
X-Received: by 2002:a17:902:6b07:b0:191:c01:f92f with SMTP id
 o7-20020a1709026b0700b001910c01f92fmr10767581plk.51.1671845184255; 
 Fri, 23 Dec 2022 17:26:24 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([204.13.164.84])
 by smtp.gmail.com with ESMTPSA id
 w1-20020a170902a70100b001873aa85e1fsm2878647plq.305.2022.12.23.17.26.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 23 Dec 2022 17:26:23 -0800 (PST)
Date: Fri, 23 Dec 2022 19:26:20 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>, Robbie Harwood
 <rharwood@redhat.com>
Subject: Re: [PATCH v4 08/15] gdb: If enabled, print line used to load EFI
 kernel symbols when using gdb_grub script
Message-ID: <20221223192620.74b3e6c6@crass-HP-ZBook-15-G2>
In-Reply-To: <20221222181731.s2jzxghfgyi6b5yg@tomti.i.net-space.pl>
References: <20221216052938.224564-1-development@efficientek.com>
 <20221216052938.224564-9-development@efficientek.com>
 <20221221152017.hkvput2nhshdgqtm@tomti.i.net-space.pl>
 <20221221115733.2a377eb1@crass-HP-ZBook-15-G2>
 <20221222181731.s2jzxghfgyi6b5yg@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62c.google.com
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
X-List-Received-Date: Sat, 24 Dec 2022 01:26:30 -0000

On Thu, 22 Dec 2022 19:17:31 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Wed, Dec 21, 2022 at 11:57:33AM -0600, Glenn Washburn wrote:
> > On Wed, 21 Dec 2022 16:20:17 +0100
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > > Adding Robbie...
> > >
> > > Please CC him next time when you post these patches. I would want
> > > to hear his opinion too. Or at least he is aware what is happening
> > > here...
> >
> > Sure, I CC'd him and Peter on the first couple of ones. But there
> > was
> 
> Thank you!
> 
> > never had a response in the 4 months since then, so I figured they
> > didn't care.
> 
> Until somebody ask you to not include themselves in the thread please
> CC them. AFAICT many people read emails often, like me, but jump into
> discussion when something really important for them is happening.
> 
> > > On Thu, Dec 15, 2022 at 11:29:31PM -0600, Glenn Washburn wrote:
> > > > If the macro PRINT_GDB_SYM_LOAD_CMD is non-zero, compile code
> > > > which
> 
> Why is this not a flag, like e.g. --enable-mm-debug, for the
> configure?

I had thought about it, and honestly, I was hoping someone would have a
better idea on the user interface. It feels clunky to me, so I wasn't
really wanting to advertise it. I think I'll add it in the next version.

> 
> > > > will print the command needed to load symbols for the GRUB EFI
> > > > kernel. This is needed because EFI firmware determines where to
> > > > load the GRUB EFI at runtime, and so the relevant addresses are
> > > > not known ahead of time.
> > > >
> > > > The command is a custom command defined in the gdb_grub GDB
> > > > script. So GDB should be started with the script as an argument
> > > > to the -x option or sourced into an active GDB session before
> > > > running the outputted command.
> > >
> > > I think this functionality should be disabled when lockdown is
> > > enforced, e.g. on UEFI platforms with Secure Boot enabled.
> >
> > Since this is off by default and must be enabled at build time,
> > then if the builder enabled it, they really did want it, regardless
> > of lockdown. What you're worried about seems highly improbable to
> > me (but then I don't know the inner workings of the distros). The
> > concern as I understand it, is that someone doing an official
> > release of a distro which will be secure boot ready will
> > accidentally have this build time macro enabled. That's almost
> > inconceivable to me, but I'm curious what the others have to say
> > (especially since Robbie posted a similar patch that always printed
> > this info as a debug message[1]). Or is it more about a regular
> > user signing with their own keys accidentally shooting themselves
> > in the foot by forgetting to disable this (after having already
> > enabled it) and then some physical attacker getting extra info to
> > do an evil maid attack?
> 
> I can imagine that a distro builds and signs GRUB with debug embedded
> and then somebody in the wild wants to enable this feature to debug a
> problem. Of course them cannot rebuild the GRUB image because it is
> signed. However, them can disable UEFI Secure Boot and enable
> debugging. Of course this probably will not work in all cases but
> should help solve most problems.

As I understand it then, the main downside is that debugging in lockdown
mode doesn't get any easier to debug. I guess I don't see that
affecting me terribly, so I'm not opposed to it.

Thinking about this more, I think I should add a command called
"gdbinfo" which also prints out this info on-demand by the user. I'll
have it disabled in lockdown mode too. I think this will make it nicer
for someone debugging issues with GRUB on real hardware and where the
issue is not in early boot. As it is now, I think the output would too
quickly disappear from the physical screen for it to be useful.

Glenn

