Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nZSg9-0005Lp-Ox
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2022 03:23:42 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58906)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1nZSg3-0005Jx-FM
 for grub-devel@gnu.org; Wed, 30 Mar 2022 03:23:37 -0400
Received: from dfw.source.kernel.org ([139.178.84.217]:34138)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1nZSg1-0006DU-DV
 for grub-devel@gnu.org; Wed, 30 Mar 2022 03:23:34 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 9ECFA61797
 for <grub-devel@gnu.org>; Wed, 30 Mar 2022 07:23:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C98C36AE2
 for <grub-devel@gnu.org>; Wed, 30 Mar 2022 07:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1648625009;
 bh=R/T3aArnlfnflrQnUboyFDwT5H72naKb57OFEjZvwXY=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=pYgUsZCZMzg7mgWSVuaElaVir7+gwCfkNU4yxoIlbZzU0XX2DCCkKzvnskfofb8p+
 sP2xpKB8J+sEzTtGcDmMJd07m90nAs/b/eKyy+c5VOmoCe+ASxUbsiX5IYnAQ/EHug
 jc+VZDuJE5lnhm8zu0NElEVrC5nUm5QZ5hIXw86CqdPjvrv0BM//avG9GRkKvIMQTu
 IdLKh/uStmSwtjc8H9WWuecZirkRfx/tfUjKgFRsSLJH9CLjdWm3NVZ1d6MpQcQSn4
 zwdzhk6cJa5qFy2/iBBAvVoTx0bW1FiZwwYlunYQKaJICGG7iwM3FYie7PfDTeevSC
 UMdwFEnRX7QmA==
Received: by mail-oi1-f178.google.com with SMTP id z8so21279416oix.3
 for <grub-devel@gnu.org>; Wed, 30 Mar 2022 00:23:29 -0700 (PDT)
X-Gm-Message-State: AOAM533ovfpv5tUrFdNZYFo1EyLerfJJeewa7iKAjotwpqlHxUtlORot
 ObdNTBNC5+1yKLSXIoRDQ1hzx58XQNLvYsRSLMA=
X-Google-Smtp-Source: ABdhPJyDL6KJdy5vGqVb+2rxElgdip3XqfStt1O8bFFMxdGbREHYsnQCKndJhNt08PYL76Hra1F5wz1zTTVlRefmbDw=
X-Received: by 2002:aca:674c:0:b0:2d9:c460:707c with SMTP id
 b12-20020aca674c000000b002d9c460707cmr1276853oiy.126.1648625008413; Wed, 30
 Mar 2022 00:23:28 -0700 (PDT)
MIME-Version: 1.0
References: <20220329174057.GA17778@srcf.ucam.org>
 <CAMj1kXE-7yPTBgQQKXRnQbdvLMv6D7=CowtQ38PdpPVa3SW-Ag@mail.gmail.com>
 <20220330071103.GA809@srcf.ucam.org>
 <CAMj1kXE9WrBOUG6MRQ90cMH_NvvCw_jVCar5Dsj+gkZr1AA0MQ@mail.gmail.com>
 <20220330071859.GA992@srcf.ucam.org>
In-Reply-To: <20220330071859.GA992@srcf.ucam.org>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 30 Mar 2022 09:23:17 +0200
X-Gmail-Original-Message-ID: <CAMj1kXHfw75GphiewQzbA-swsMD3AGunyhc9HSue_xqrHt9GhQ@mail.gmail.com>
Message-ID: <CAMj1kXHfw75GphiewQzbA-swsMD3AGunyhc9HSue_xqrHt9GhQ@mail.gmail.com>
Subject: Re: Linux DRTM on UEFI platforms
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Alec Brown <alec.r.brown@oracle.com>, 
 Kanth Ghatraju <kanth.ghatraju@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 "dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>, 
 "piotr.krol@3mdeb.com" <piotr.krol@3mdeb.com>, 
 "krystian.hebel@3mdeb.com" <krystian.hebel@3mdeb.com>,
 "persaur@gmail.com" <persaur@gmail.com>, 
 "Yoder, Stuart" <stuart.yoder@arm.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 "michal.zygowski@3mdeb.com" <michal.zygowski@3mdeb.com>, 
 James Bottomley <James.Bottomley@hansenpartnership.com>, 
 "lukasz@hawrylko.pl" <lukasz@hawrylko.pl>,
 linux-efi <linux-efi@vger.kernel.org>, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Kees Cook <keescook@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -71
X-Spam_score: -7.2
X-Spam_bar: -------
X-Spam_report: (-7.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 30 Mar 2022 07:23:39 -0000

On Wed, 30 Mar 2022 at 09:19, Matthew Garrett <mjg59@srcf.ucam.org> wrote:
>
> On Wed, Mar 30, 2022 at 09:12:19AM +0200, Ard Biesheuvel wrote:
> > On Wed, 30 Mar 2022 at 09:11, Matthew Garrett <mjg59@srcf.ucam.org> wrote:
> > > The EFI stub carries out a bunch of actions that have meaningful
> > > security impact, and that's material that should be measured. Having the
> > > secure launch kernel execute the stub without awareness of what it does
> > > means it would need to measure the code without measuring the state,
> > > while the goal of DRTM solutions is to measure state rather than the
> > > code.
> >
> > But how is that any different from the early kernel code?
>
> From a conceptual perspective we've thought of the EFI stub as being
> logically part of the bootloader rather than the early kernel, and the
> bootloader is a point where the line is drawn. My guy feeling is that
> jumping into the secure kernel environment before EBS has been called is
> likely to end badly.

If you jump back into the system firmware, sure.

But the point I was trying to make is that you can replace that with
your own minimal implementation of EFI that just exposes a memory map
and some protocols and nothing else, and then the secure launch kernel
would be entirely in charge of the execution environment.

In fact, I have been experimenting with running the EFI stub
unprivileged on arm64, which would give the secure launch kernel very
tight control over what goes on between the stub entry and
ExitBootServices(). I would be happy to entertain patches that remove
any issues that complicate running the stub unprivileged for x86 or
other architectures.

