Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p83Lh-0006Hk-2x
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 12:57:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p83Lf-0006Bq-38
 for grub-devel@gnu.org; Wed, 21 Dec 2022 12:57:47 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p83Lc-0003Wz-PH
 for grub-devel@gnu.org; Wed, 21 Dec 2022 12:57:46 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 u4-20020a17090a518400b00223f7eba2c4so2806757pjh.5
 for <grub-devel@gnu.org>; Wed, 21 Dec 2022 09:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=t4P+0K/ghyt596LwSDM4+L7CTFCPrrdY4Krkf10XJFE=;
 b=aK3PJq2MQT69d390wubv6qN5j6xFp5qF5ePoqBtmRviAM1UR+Mo9E/4CbjsEdHJys0
 ZW3GJyeq8em+NWpFW4Jo0OXxVf/C9ErzoI1wze/WgzhU8E4rHW6mJXLKD+kcic/Sp5xZ
 63N04ZYZfTzgzp8Oi6EoYmsz7oMdTmvIJmsDUGsL5PNK6umhvHYzMHYa/TPUz8sGcyT/
 56HQZ+QpTu6lkrRdLQkNfeneLyNZHXII9NKKmOuC6tdOftV+ArRo4sFgP0aP4A9tWuio
 Glskp/G+hqbEjHUD+63fewmztFkmk1DNHMX9EJLxYli+U3SjEEBqvMvbgvVmrQH/ZRDj
 LukQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=t4P+0K/ghyt596LwSDM4+L7CTFCPrrdY4Krkf10XJFE=;
 b=022urrSrnA85dbRakUHtFEV2a79renkCQW9gOSrrrWMD7kbBtp+8uOaivZZnpbMiDj
 eF2KBdUOEjiyqmxyyb6oSapz2hOhPWHAaxkC/kiWSmWafGoXIRwWxKrJlM5E/+bGrbMg
 OWOxiFVjZy7yGvhTTjBC7ZR9cMhaSmd42NRhzv+fuKLGJVrkojlDNA8yUUAWbYNopTxr
 nb/BgwUxGVFqRJQCAEy8HVevLcb8Puk8nOMI+2QXRLxQeXyfvVFcz73oIWIO2x4O1G95
 uLfyj8CuTsjQbuIU5AYZuxAOnVMN74z1fVFlMlxeTXu6DWVyHSuN3KDfwtjJ6w0RHEnN
 SG2g==
X-Gm-Message-State: AFqh2kq7/mc1sfTwL/T8uXzdI0f5/gZmrYXXYnBLuIDvYYahdUznfbVU
 MbzgRK/hMbesJtzOgcTS24QyyKjZykunfQ1D
X-Google-Smtp-Source: AMrXdXt0wKv3jP9brr3gDxneStu+b/XboRMbQve42FzvyLZLqTSkeCxVamp+CB0H7f+o7CmhGcXs1w==
X-Received: by 2002:a17:902:a406:b0:189:6ab3:9e75 with SMTP id
 p6-20020a170902a40600b001896ab39e75mr3038297plq.15.1671645462785; 
 Wed, 21 Dec 2022 09:57:42 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([204.13.164.84])
 by smtp.gmail.com with ESMTPSA id
 u4-20020a17090341c400b00187033cac81sm11737895ple.145.2022.12.21.09.57.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 Dec 2022 09:57:42 -0800 (PST)
Date: Wed, 21 Dec 2022 11:57:33 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>, Robbie Harwood
 <rharwood@redhat.com>
Subject: Re: [PATCH v4 08/15] gdb: If enabled, print line used to load EFI
 kernel symbols when using gdb_grub script
Message-ID: <20221221115733.2a377eb1@crass-HP-ZBook-15-G2>
In-Reply-To: <20221221152017.hkvput2nhshdgqtm@tomti.i.net-space.pl>
References: <20221216052938.224564-1-development@efficientek.com>
 <20221216052938.224564-9-development@efficientek.com>
 <20221221152017.hkvput2nhshdgqtm@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102b.google.com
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
X-List-Received-Date: Wed, 21 Dec 2022 17:57:47 -0000

On Wed, 21 Dec 2022 16:20:17 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> Adding Robbie...
> 
> Please CC him next time when you post these patches. I would want to
> hear his opinion too. Or at least he is aware what is happening
> here...

Sure, I CC'd him and Peter on the first couple of ones. But there was
never had a response in the 4 months since then, so I figured they
didn't care.

> 
> On Thu, Dec 15, 2022 at 11:29:31PM -0600, Glenn Washburn wrote:
> > If the macro PRINT_GDB_SYM_LOAD_CMD is non-zero, compile code which
> > will print the command needed to load symbols for the GRUB EFI
> > kernel. This is needed because EFI firmware determines where to
> > load the GRUB EFI at runtime, and so the relevant addresses are not
> > known ahead of time.
> >
> > The command is a custom command defined in the gdb_grub GDB script.
> > So GDB should be started with the script as an argument to the -x
> > option or sourced into an active GDB session before running the
> > outputted command.
> 
> I think this functionality should be disabled when lockdown is
> enforced, e.g. on UEFI platforms with Secure Boot enabled.

Since this is off by default and must be enabled at build time, then if
the builder enabled it, they really did want it, regardless of
lockdown. What you're worried about seems highly improbable to me (but
then I don't know the inner workings of the distros). The concern as I
understand it, is that someone doing an official release of a distro
which will be secure boot ready will accidentally have this build time
macro enabled. That's almost inconceivable to me, but I'm curious what
the others have to say (especially since Robbie posted a similar patch
that always printed this info as a debug message[1]). Or is it more
about a regular user signing with their own keys accidentally shooting
themselves in the foot by forgetting to disable this (after having
already enabled it) and then some physical attacker getting extra info
to do an evil maid attack?

Glenn

[1] https://lists.gnu.org/archive/html/grub-devel/2021-11/msg00008.html

> 
> > Co-developed-by: Peter Jones <pjones@redhat.com>
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  config.h.in               |  3 +++
> >  grub-core/kern/efi/efi.c  |  4 ++--
> >  grub-core/kern/efi/init.c | 19 ++++++++++++++++++-
> >  include/grub/efi/efi.h    |  2 +-
> >  4 files changed, 24 insertions(+), 4 deletions(-)
> >
> > diff --git a/config.h.in b/config.h.in
> > index 4d1e50eba7..c31eee1bca 100644
> > --- a/config.h.in
> > +++ b/config.h.in
> > @@ -13,6 +13,9 @@
> >  #define MM_DEBUG @MM_DEBUG@
> >  #endif
> >
> > +/* Define to 1 to enable printing of gdb command to load module
> > symbols.  */ +#define PRINT_GDB_SYM_LOAD_CMD 0
> > +
> >  /* Define to 1 to enable disk cache statistics.  */
> >  #define DISK_CACHE_STATS @DISK_CACHE_STATS@
> >  #define BOOT_TIME_STATS @BOOT_TIME_STATS@
> > diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> > index cf49d6357e..17bd06f7e6 100644
> > --- a/grub-core/kern/efi/efi.c
> > +++ b/grub-core/kern/efi/efi.c
> > @@ -299,7 +299,7 @@ grub_efi_get_variable (const char *var, const
> > grub_efi_guid_t *guid, /* Search the mods section from the
> > PE32/PE32+ image. This code uses a PE32 header, but should work
> > with PE32+ as well.  */ grub_addr_t
> > -grub_efi_modules_addr (void)
> > +grub_efi_section_addr (const char *section_name)
> >  {
> >    grub_efi_loaded_image_t *image;
> >    struct grub_msdos_image_header *header;
> > @@ -328,7 +328,7 @@ grub_efi_modules_addr (void)
> >         i < coff_header->num_sections;
> >         i++, section++)
> >      {
> > -      if (grub_strcmp (section->name, "mods") == 0)
> > +      if (grub_strcmp (section->name, section_name) == 0)
> >  	break;
> >      }
> >
> > diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
> > index b67bc73a1b..ed3d463c8f 100644
> > --- a/grub-core/kern/efi/init.c
> > +++ b/grub-core/kern/efi/init.c
> > @@ -101,10 +101,24 @@ stack_protector_init (void)
> >
> >  grub_addr_t grub_modbase;
> >
> > +#if PRINT_GDB_SYM_LOAD_CMD
> > +static void
> > +grub_efi_print_gdb_info (void)
> > +{
> > +  grub_addr_t text;
> > +
> > +  text = grub_efi_section_addr (".text");
> > +  if (!text)
> > +    return;
> > +
> > +  grub_printf ("dynamic_load_symbols %p\n", (void *)text);
> > +}
> > +#endif
> > +
> >  void
> >  grub_efi_init (void)
> >  {
> > -  grub_modbase = grub_efi_modules_addr ();
> > +  grub_modbase = grub_efi_section_addr ("mods");
> >    /* First of all, initialize the console so that GRUB can display
> >       messages.  */
> >    grub_console_init ();
> > @@ -127,6 +141,9 @@ grub_efi_init (void)
> >    efi_call_4
> > (grub_efi_system_table->boot_services->set_watchdog_timer, 0, 0, 0,
> > NULL);
> >
> > +#if PRINT_GDB_SYM_LOAD_CMD
> > +  grub_efi_print_gdb_info ();
> > +#endif
> >    grub_efidisk_init ();
> >  }
> >
> > diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> > index e61272de53..586ac856b5 100644
> > --- a/include/grub/efi/efi.h
> > +++ b/include/grub/efi/efi.h
> > @@ -109,7 +109,7 @@ grub_err_t
> > grub_arch_efi_linux_boot_image(grub_addr_t addr, grub_size_t size,
> > char *args); #endif
> >
> > -grub_addr_t grub_efi_modules_addr (void);
> > +grub_addr_t grub_efi_section_addr (const char *section);
> >
> >  void grub_efi_mm_init (void);
> >  void grub_efi_mm_fini (void);
> 
> Daniel

