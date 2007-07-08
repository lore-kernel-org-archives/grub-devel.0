Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I7S5N-00089A-AB
	for mharc-grub-devel@gnu.org; Sun, 08 Jul 2007 04:25:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I7S5L-000847-Tp
	for grub-devel@gnu.org; Sun, 08 Jul 2007 04:25:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I7S5K-000826-V7
	for grub-devel@gnu.org; Sun, 08 Jul 2007 04:25:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I7S5K-00081s-Rq
	for grub-devel@gnu.org; Sun, 08 Jul 2007 04:25:38 -0400
Received: from an-out-0708.google.com ([209.85.132.245])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1I7S5K-0005rU-D3
	for grub-devel@gnu.org; Sun, 08 Jul 2007 04:25:38 -0400
Received: by an-out-0708.google.com with SMTP id c25so87354ana
	for <grub-devel@gnu.org>; Sun, 08 Jul 2007 01:25:37 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ooWPsak8JtLVvdI8yUCWZgU5mk4lEwP7N44LEAQkiuqrk7Yg+NTQ7OTGYVIH9mF3hTZulSJBGOpe9LJ8ISsFfNOdec3vgspDhRjip8N38Z5wu12q1O/HZR2QZ5tYZ+Jy7qu2nngp8lgWI94sI/r/BcavDh7pNujbUj8vb5dYrP8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=PyfMHc+JitBmF/Ly7QPZXnQk0ECChOEGwFQ+dDiwlV+jfKadL6XKx3lIY9BU0TAAMAubw+ZJTFwICsUXRMMPE+A4f58m4ESxqMLJT6eOlhHtthFmckmJOnWl4KtY++DVj//t1gHsl1uYF4+/1NqiJg7cnxoyzChdu7jqtIPgDVc=
Received: by 10.100.190.8 with SMTP id n8mr1082242anf.1183883137805;
	Sun, 08 Jul 2007 01:25:37 -0700 (PDT)
Received: by 10.100.91.2 with HTTP; Sun, 8 Jul 2007 01:25:37 -0700 (PDT)
Message-ID: <9f50a7a00707080125x37f55b59t27300292bb085be7@mail.gmail.com>
Date: Sun, 8 Jul 2007 03:25:37 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87lkdsccco.fsf@lab.ossystems.com.br>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <9f50a7a00707070853i459cfe90h7f2c2c51d7123266@mail.gmail.com>
	<87lkdsccco.fsf@lab.ossystems.com.br>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: [RFC] [PATCH] Add multiboot 2 capabilities
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 08 Jul 2007 08:25:40 -0000

Will do the changes for the coding style (good point).

On 7/7/07, Otavio Salvador <otavio@debian.org> wrote:
> "Jerone Young" <jerone@gmail.com> writes:
>
> > diff -r b85dfdfcce16 conf/powerpc-ieee1275.rmk
> > --- a/conf/powerpc-ieee1275.rmk       Wed Jul 04 15:53:23 2007 -0500
> > +++ b/conf/powerpc-ieee1275.rmk       Thu Jul 05 08:04:34 2007 -0500
> > @@ -102,7 +102,9 @@ pkgdata_MODULES = halt.mod \
> >       linux.mod \
> >       normal.mod \
> >       reboot.mod \
> > -     suspend.mod
> > +     suspend.mod \
> > +        _multiboot.mod \
> > +        multiboot.mod
>
> Badly indented.
>
> >  # For _linux.mod.
> >  _linux_mod_SOURCES = loader/powerpc/ieee1275/linux.c
> > @@ -140,5 +142,18 @@ halt_mod_CFLAGS = $(COMMON_CFLAGS)
> >  halt_mod_CFLAGS = $(COMMON_CFLAGS)
> >  halt_mod_LDFLAGS = $(COMMON_LDFLAGS)
> >
> > +# For _multiboot.mod
> > +_multiboot_mod_SOURCES = loader/powerpc/ieee1275/multiboot2.c \
> > +                         loader/multiboot2.c \
> > +                         loader/multiboot_loader.c
> > +_multiboot_mod_CFLAGS = $(COMMON_CFLAGS)
> > +_multiboot_mod_LDFLAGS = $(COMMON_LDFLAGS)
> > +
> > +# For multiboot.mod
> > +multiboot_mod_SOURCES = loader/multiboot_loader_normal.c
> > +multiboot_mod_CFLAGS = $(COMMON_CFLAGS)
> > +multiboot_mod_LDFLAGS = $(COMMON_LDFLAGS)
> > +
> > +
> >  include $(srcdir)/conf/common.mk
> >
> > diff -r b85dfdfcce16 include/grub/i386/pc/loader.h
> > --- a/include/grub/i386/pc/loader.h   Wed Jul 04 15:53:23 2007 -0500
> > +++ b/include/grub/i386/pc/loader.h   Thu Jul 05 01:17:47 2007 -0500
> > @@ -22,11 +22,13 @@
> <...>
> >  void EXPORT_FUNC(grub_linux_boot_zimage) (void) __attribute__ ((noreturn));
> >  void EXPORT_FUNC(grub_linux_boot_bzimage) (void) __attribute__ ((noreturn));
> > @@ -34,16 +36,18 @@ void EXPORT_FUNC(grub_linux_boot_bzimage
> >  /* This is an asm part of the chainloader.  */
> >  void EXPORT_FUNC(grub_chainloader_real_boot) (int drive, void *part_addr) __attribute__ ((noreturn));
> >
> > +
>
> Useless change.

Hehe for this file .. yeah that is a pretty useless change :-) ...
it's just got caught in this raw patch.

>
> >  /* The asm part of the multiboot loader.  */
> >  void EXPORT_FUNC(grub_multiboot_real_boot) (grub_addr_t entry,
> >                                           struct grub_multiboot_info *mbi)
> > +     __attribute__ ((noreturn));
> > +void EXPORT_FUNC(grub_multiboot2_real_boot) (grub_addr_t entry,
> > +                                             struct grub_multiboot_info *mbi)
> >       __attribute__ ((noreturn));
>
> Use same codestyle, please.
>
> There are some other places where it's not following same codestyle
> and would be nice if it could be fixed, imho.

I'll go through and make sure that the coding style is for the rest of the code.


Thanks for the look over.

>
> Kind regards,
>
> --
>         O T A V I O    S A L V A D O R
> ---------------------------------------------
>  E-mail: otavio@debian.org      UIN: 5906116
>  GNU/Linux User: 239058     GPG ID: 49A5F855
>  Home Page: http://otavio.ossystems.com.br
> ---------------------------------------------
> "Microsoft sells you Windows ... Linux gives
>  you the whole house."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


