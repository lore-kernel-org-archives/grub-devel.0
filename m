Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRQYW-0006QL-AL
	for mharc-grub-devel@gnu.org; Fri, 26 Aug 2022 00:02:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46862)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRQYP-0006Ov-7v
 for grub-devel@gnu.org; Fri, 26 Aug 2022 00:02:45 -0400
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732]:44928)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRQYM-0004jC-Qh
 for grub-devel@gnu.org; Fri, 26 Aug 2022 00:02:44 -0400
Received: by mail-qk1-x732.google.com with SMTP id g16so303944qkl.11
 for <grub-devel@gnu.org>; Thu, 25 Aug 2022 21:02:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=peJwZYVOHAsmU72Eu2vXnn021DW4BLSL5CXj58lSxTk=;
 b=TGKLwJfh35KXSs6NFjjOwI+bdoT2j9wOUR1YXBbXcOuEiHIgK7pIJi6fkfNr+k0eAN
 C8B0JP/YzlJRd8q9MW4RU+wD/2AMkl59O4Hrl/AP2a5X9defk5cb4VU5skeWGybmruiu
 7OQSIV5TlV2pforCAN72jHuRabmhdvEyUoRe4LW0CeOhRS5RJjTpj8EmJgjBpc0q76BO
 AKwCKoRbl3+PsSw9EMXzO2/ljOqTzHpzAtCPkqVh7QB6hEeEtu+MzZmzpoWBNotQQO5+
 58tiWm6qSPdiRq2tfvnUljkB6KW8seBQYrKFU8hxUzLDq+geqwazYAHVUHaAksvD1DHB
 11jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=peJwZYVOHAsmU72Eu2vXnn021DW4BLSL5CXj58lSxTk=;
 b=e3pgdZAQ4+DwTKB0TXpI6RMgGwuM1tl8wka0wIZNVZ+usRgrcX4YhmCmpcFfTyMVYc
 v5TmegUx7c9gEaLbRnMyN83UJzj4DwLtnirG3LrXNTcJW7JsqtK50a33uZG4VZRgA24O
 whL1rIzqDScMsrdBVJA1vPUZlYsIOqGQQCWj96oWGEjavN1B5bJ8URREocTV+tgVSC5w
 sFoselK5lgIP30f8o4uKmJyNzW2xA3d3ts5ct/G4EscR023XdPdp0/s4EEeNtios/99h
 9uZeA1+DxmQDJRoNdSHy5iurGFz3dX28ovX4G9dmfgT10M/Mgx/QmIjkV+EKiYEw7WJJ
 qijg==
X-Gm-Message-State: ACgBeo3frzkp957VKJ+lcmN9IOyBcw8PPgib9KZZJ5o4eCi2k+KGhpiE
 BCFZzGjfdjpmWJjmLky4G1yz5A==
X-Google-Smtp-Source: AA6agR5KSzRXHrOWRAVRgIuj6n97SpfJdVC+xAWakbQxQmq6rgzywJP/VqLZFxaq0ioINrzIxctLTw==
X-Received: by 2002:ae9:e709:0:b0:6bc:2dfd:5859 with SMTP id
 m9-20020ae9e709000000b006bc2dfd5859mr5302841qka.610.1661486561659; 
 Thu, 25 Aug 2022 21:02:41 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 bj6-20020a05620a190600b006b93ef659c3sm981504qkb.39.2022.08.25.21.02.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Aug 2022 21:02:41 -0700 (PDT)
Date: Thu, 25 Aug 2022 23:02:38 -0500
From: Glenn Washburn <development@efficientek.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] term/serial: Add support for PCI serial devices
Message-ID: <20220825230238.1399f041@crass-HP-ZBook-15-G2>
In-Reply-To: <YwfUharQEbykNhYp@worktop.programming.kicks-ass.net>
References: <YwYLQ0YUNq387CzN@worktop.programming.kicks-ass.net>
 <20220824151355.6312d89d@crass-HP-ZBook-15-G2>
 <YwaRovV+dHhXZB1M@worktop.programming.kicks-ass.net>
 <20220824183627.62abec4e@crass-HP-ZBook-15-G2>
 <YwcuhbNktRBM6sPT@worktop.programming.kicks-ass.net>
 <20220825142320.47e09095@crass-HP-ZBook-15-G2>
 <YwfUharQEbykNhYp@worktop.programming.kicks-ass.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 26 Aug 2022 04:02:45 -0000

On Thu, 25 Aug 2022 21:59:01 +0200
Peter Zijlstra <peterz@infradead.org> wrote:

> On Thu, Aug 25, 2022 at 02:23:34PM -0500, Glenn Washburn wrote:
> 
> > > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > > index 5212dfab1369..c0683da2353b 100644
> > > --- a/grub-core/Makefile.core.def
> > > +++ b/grub-core/Makefile.core.def
> > > @@ -224,12 +224,14 @@ kernel = {
> > >  
> > >    i386_efi = kern/i386/efi/init.c;
> > >    i386_efi = bus/pci.c;
> > > +  i386_efi_cppflags = '-DGRUB_HAS_PCI';
> > 
> > I imagine this should be enabled for all i386 and x86_64 targets, not
> > just the few that you have here. For instance, what about i386-pc,
> > which is the 32-bit BIOS target?
> 
> So what I did was put that _cppflags thing right next to all the
> 'bus/pci.c' instances I found, with exception of the pci module.
> 
> Where do i386-pc and friends get it from? IOW, what obvious place did I
> miss?

The main missed place is in the definition of the serial module in
Makefile.core.def. That module will not be built with -DGRUB_HAS_PCI
even on tagets, like i386-efi, in which you added -DGRUB_HAS_PCI in the
kernel. Because the CPPFLAGS for the kernel don't get used for the
modules.

Looking at this more and its worse than I thought. What we want is
for all pci enabled builds to get -DGRUB_HAS_PCI. You just added it for
C/C++ files used when building the kernel, but it should happen for all
C/C++ files on targets that GRUB supports PCI. It doesn't appear there
is a good way to do this right now.

So I've created a patch that I think is the RightWay(TM) to do it (see
patch titled "[PATCH] configure: Add -DGRUB_HAS_PCI when compiling
C/C++ files on targets that support PCI"). Using this patch you should
be able to use GRUB_HAS_PCI in the C files. The next patch version
should not include -DGRUB_HAS_PCI in the Makefile.core.def.

Also, the added lines:

  x86 = term/pci/serial.c;
  mips_loongson = term/pci/serial.c;

Should be instead be one line:

  pci = term/pci/serial.c;

Let me know if something doesn't work.

Glenn

