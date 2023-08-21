Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 290FDEE49A6
	for <grub-devel@archiver.kernel.org>; Mon, 21 Aug 2023 19:51:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYAw3-0004UL-Tq; Mon, 21 Aug 2023 15:51:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYAw1-0004UD-Ek
 for grub-devel@gnu.org; Mon, 21 Aug 2023 15:51:33 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYAvy-0007lu-Al
 for grub-devel@gnu.org; Mon, 21 Aug 2023 15:51:33 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-3feef504ccbso15135505e9.2
 for <grub-devel@gnu.org>; Mon, 21 Aug 2023 12:51:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692647487; x=1693252287;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=FoUMvwTw/UF+eg4RPGxS8pOxVtkbkS8Z7C2uETKcSCM=;
 b=qz4bpWdLK5lgr/lPpqgdfbf2+BTGJKi7FsJFdznSPuJvhf9Vo0xddNxOyWOWo26/BI
 STdFoK56Bvf5WdqC48/Rq9ZqcDm26Q0lljPEln74W2tJ7nuP9Od3kxI5PkNxJHSqE54a
 Kc3NhO2YWdvmlBAfT2Sv+lVWc5oIy0zhu3SpCPpcQhJUhkru8Tl51jXKzYxj9iBkiLgk
 XfjQN+1hz6REKYxQQ2i1u3qeEfWm8T8uen0llIboeouHvdbziTu5J79qyOwlaifK9wip
 JDhMa/Whb9rIkefjgJizu30U/ROICrDzeXmB8AiYFOPluwpZaeyBZOONptZHUwHzqDlG
 SSdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692647487; x=1693252287;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=FoUMvwTw/UF+eg4RPGxS8pOxVtkbkS8Z7C2uETKcSCM=;
 b=Hkf6VoX32737aBaO6HrTX2IgPAVHikfTUgc0fYk0FFROWQd/rDl1Jfms2N4XaLY/pt
 7PD0dLyFrg7M/JpVHurFLoZvqO2UI4XmcBE0mNwmfS0NBiSt0VV9iqu4Qc7zrReVcWNi
 F8U0SuqFpCNQcGEA0h/dTG7KBKLK8TsVuxZCFf/GcsZZZmkKeBQlDGHShuzikvEKir+m
 RWkzyvgHcTqZSgq21ttSI8sHsi7lCgosYXMnRYkv3mP0LN5ZRX3XzjegYxim6TOJvNph
 Qp8Y4AfsZ8gvHjUSnT/McgFV+JecMxsIYQNvtXARfSzRxbt4fXujnyxqht9o3AZ0I7X3
 0JnQ==
X-Gm-Message-State: AOJu0YyjDMQWSwh0y6b5d9L4KLli4/S8sMOGVjwgqGXnPkUqzE5IJkiz
 GEjTT9qZOVEkRKvlw41B7Oj+fIfoDRDRviLNRuKA5ffN7tU=
X-Google-Smtp-Source: AGHT+IFmn64pIQ22IKW3hNyTQovWc5sixf3Azz4e2uAd1sIy1shbwdB14JoS+7D6B+BnJQAVSz9U7vSn+kwY+UWbh4I=
X-Received: by 2002:a7b:c7d6:0:b0:3fe:46ea:62c6 with SMTP id
 z22-20020a7bc7d6000000b003fe46ea62c6mr5990521wmk.21.1692647486986; Mon, 21
 Aug 2023 12:51:26 -0700 (PDT)
MIME-Version: 1.0
References: <20230803132409.2259897-1-ardb@kernel.org>
 <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
In-Reply-To: <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 21 Aug 2023 21:51:13 +0200
Message-ID: <CAEaD8JPnHC+HkvqJww+97wEjFmb7_E2_sozDhH9LSPyv_GqfAA@mail.gmail.com>
Subject: Re: [PATCH] loader/i386/linux: Prefer entry in long mode when booting
 via EFI
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============4275929189853546223=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4275929189853546223==
Content-Type: multipart/alternative; boundary="000000000000311f960603743424"

--000000000000311f960603743424
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I think we need to start having options to specify which entry to use. E.g
linux --no-efi-stub /vmlinuz
This is probably needed to support other users of Linux protocol


Le lun. 21 ao=C3=BBt 2023, 20:12, Ard Biesheuvel <ardb@kernel.org> a =C3=A9=
crit :

> On Thu, 3 Aug 2023 at 15:24, Ard Biesheuvel <ardb@kernel.org> wrote:
> >
> > The x86_64 Linux kernel can be booted in 32-bit mode, in which case the
> > startup code creates a set of preliminary page tables that map the firs=
t
> > 1GiB of physical memory 1:1, and enables paging. This is a prerequisite
> > for 64-bit execution, and can therefore only be implemented in 32-bit
> > code.
> >
> > The x86_64 Linux kernel can also be booted in 64-bit mode directly: thi=
s
> > implies that paging is already enabled, and it is the responsibility of
> > the bootloader to ensure that the the active page tables cover the
> > entire loaded image, including its BSS space, the size of which is
> > described in the image's setup header.
> >
> > Given that the EFI spec mandates execution in long mode for x86_64, and
> > stipulates that all system memory is mapped 1:1, the Linux/x86
> > requirements for 64-bit entry can be met trivially when booting on
> > x86_64 via EFI. So enter via the 64-bit entrypoint in this case.
> >
> > This involves inspecting the xloadflags field in the setup header to
> > check whether the 64-bit entrypoint is supported. This field was
> > introduced in Linux version v3.8 (early 2013)
> >
> > This change ensures that all EFI firmware tables and other assets passe=
d
> > by the firmware or bootloader in memory remain mapped and accessible
> > throughout the early startup code. (Note that Linux's 32-bit startup
> > code creates multiple shadow mappings of the first 1GiB of physical
> > memory up to the 4 GiB mark so anything that resides there becomes
> > inaccessible until the 64-bit startup code replaces the preliminary
> > mappings with more accurate ones)
> >
> > Avoiding the drop out of long mode will also be needed to support
> > upcoming CPU designs that no longer implement 32-bit mode at all (as
> > recently announced by Intel [0])
> >
> > [0]
> https://www.intel.com/content/www/us/en/developer/articles/technical/envi=
sioning-future-simplified-architecture.html
> >
> > Cc: Daniel Kiper <daniel.kiper@oracle.com>
> > Cc: Julian Andres Klode <julian.klode@canonical.com>
> > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
>
> Ping?
>
> > ---
> >  grub-core/loader/i386/linux.c | 12 ++++++++++++
> >  include/grub/i386/linux.h     | 15 +++++++++++++--
> >  2 files changed, 25 insertions(+), 2 deletions(-)
> >
> > diff --git a/grub-core/loader/i386/linux.c
> b/grub-core/loader/i386/linux.c
> > index 997647a33326eeb8..a83cc52a656d587b 100644
> > --- a/grub-core/loader/i386/linux.c
> > +++ b/grub-core/loader/i386/linux.c
> > @@ -624,6 +624,18 @@ grub_linux_boot (void)
> >    }
> >  #endif
> >
> > +#if defined (GRUB_MACHINE_EFI) && defined (__x86_64__)
> > +  if (grub_le_to_cpu16 (ctx.params->version) >=3D 0x020c &&
> > +      (linux_params.xloadflags & LINUX_X86_XLF_KERNEL_64) !=3D 0)
> > +    {
> > +      struct grub_relocator64_efi_state state64;
> > +
> > +      state64.rsi =3D ctx.real_mode_target;
> > +      state64.rip =3D ctx.params->code32_start +
> LINUX_X86_STARTUP64_OFFSET;
> > +      return grub_relocator64_efi_boot (relocator, state64);
> > +    }
> > +#endif
> > +
> >    /* FIXME.  */
> >    /*  asm volatile ("lidt %0" : : "m" (idt_desc)); */
> >    state.ebp =3D state.edi =3D state.ebx =3D 0;
> > diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
> > index 0fd6e1212fd2fa86..d4b550869534e255 100644
> > --- a/include/grub/i386/linux.h
> > +++ b/include/grub/i386/linux.h
> > @@ -69,6 +69,16 @@
> >  #define GRUB_LINUX_OFW_SIGNATURE       \
> >    (' ' << 24 | 'W' << 16 | 'F' << 8 | 'O')
> >
> > +#define LINUX_X86_XLF_KERNEL_64                        (1<<0)
> > +#define LINUX_X86_XLF_CAN_BE_LOADED_ABOVE_4G   (1<<1)
> > +#define LINUX_X86_XLF_EFI_HANDOVER_32          (1<<2)
> > +#define LINUX_X86_XLF_EFI_HANDOVER_64          (1<<3)
> > +#define LINUX_X86_XLF_EFI_KEXEC                        (1<<4)
> > +#define LINUX_X86_XLF_5LEVEL                   (1<<5)
> > +#define LINUX_X86_XLF_5LEVEL_ENABLED           (1<<6)
> > +
> > +#define LINUX_X86_STARTUP64_OFFSET             0x200
> > +
> >  #ifndef ASM_FILE
> >
> >  #define GRUB_E820_RAM        1
> > @@ -138,7 +148,7 @@ struct linux_i386_kernel_header
> >    grub_uint32_t kernel_alignment;
> >    grub_uint8_t relocatable;
> >    grub_uint8_t min_alignment;
> > -  grub_uint8_t pad[2];
> > +  grub_uint16_t xloadflags;
> >    grub_uint32_t cmdline_size;
> >    grub_uint32_t hardware_subarch;
> >    grub_uint64_t hardware_subarch_data;
> > @@ -315,7 +325,8 @@ struct linux_kernel_params
> >    grub_uint32_t initrd_addr_max;       /* Maximum initrd address */
> >    grub_uint32_t kernel_alignment;      /* Alignment of the kernel */
> >    grub_uint8_t relocatable_kernel;     /* Is the kernel relocatable */
> > -  grub_uint8_t pad1[3];
> > +  grub_uint8_t min_alignment;
> > +  grub_uint16_t xloadflags;
> >    grub_uint32_t cmdline_size;          /* Size of the kernel command
> line */
> >    grub_uint32_t hardware_subarch;
> >    grub_uint64_t hardware_subarch_data;
> > --
> > 2.39.2
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000311f960603743424
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I think we need to start having options to specify which =
entry to use. E.g<div dir=3D"auto">linux --no-efi-stub /vmlinuz</div><div d=
ir=3D"auto">This is probably needed to support other users of Linux protoco=
l</div><div dir=3D"auto"><br></div></div><br><div class=3D"gmail_quote"><di=
v dir=3D"ltr" class=3D"gmail_attr">Le lun. 21 ao=C3=BBt 2023, 20:12, Ard Bi=
esheuvel &lt;<a href=3D"mailto:ardb@kernel.org">ardb@kernel.org</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, 3 Aug 202=
3 at 15:24, Ard Biesheuvel &lt;<a href=3D"mailto:ardb@kernel.org" target=3D=
"_blank" rel=3D"noreferrer">ardb@kernel.org</a>&gt; wrote:<br>
&gt;<br>
&gt; The x86_64 Linux kernel can be booted in 32-bit mode, in which case th=
e<br>
&gt; startup code creates a set of preliminary page tables that map the fir=
st<br>
&gt; 1GiB of physical memory 1:1, and enables paging. This is a prerequisit=
e<br>
&gt; for 64-bit execution, and can therefore only be implemented in 32-bit<=
br>
&gt; code.<br>
&gt;<br>
&gt; The x86_64 Linux kernel can also be booted in 64-bit mode directly: th=
is<br>
&gt; implies that paging is already enabled, and it is the responsibility o=
f<br>
&gt; the bootloader to ensure that the the active page tables cover the<br>
&gt; entire loaded image, including its BSS space, the size of which is<br>
&gt; described in the image&#39;s setup header.<br>
&gt;<br>
&gt; Given that the EFI spec mandates execution in long mode for x86_64, an=
d<br>
&gt; stipulates that all system memory is mapped 1:1, the Linux/x86<br>
&gt; requirements for 64-bit entry can be met trivially when booting on<br>
&gt; x86_64 via EFI. So enter via the 64-bit entrypoint in this case.<br>
&gt;<br>
&gt; This involves inspecting the xloadflags field in the setup header to<b=
r>
&gt; check whether the 64-bit entrypoint is supported. This field was<br>
&gt; introduced in Linux version v3.8 (early 2013)<br>
&gt;<br>
&gt; This change ensures that all EFI firmware tables and other assets pass=
ed<br>
&gt; by the firmware or bootloader in memory remain mapped and accessible<b=
r>
&gt; throughout the early startup code. (Note that Linux&#39;s 32-bit start=
up<br>
&gt; code creates multiple shadow mappings of the first 1GiB of physical<br=
>
&gt; memory up to the 4 GiB mark so anything that resides there becomes<br>
&gt; inaccessible until the 64-bit startup code replaces the preliminary<br=
>
&gt; mappings with more accurate ones)<br>
&gt;<br>
&gt; Avoiding the drop out of long mode will also be needed to support<br>
&gt; upcoming CPU designs that no longer implement 32-bit mode at all (as<b=
r>
&gt; recently announced by Intel [0])<br>
&gt;<br>
&gt; [0] <a href=3D"https://www.intel.com/content/www/us/en/developer/artic=
les/technical/envisioning-future-simplified-architecture.html" rel=3D"noref=
errer noreferrer" target=3D"_blank">https://www.intel.com/content/www/us/en=
/developer/articles/technical/envisioning-future-simplified-architecture.ht=
ml</a><br>
&gt;<br>
&gt; Cc: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" target=
=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
&gt; Cc: Julian Andres Klode &lt;<a href=3D"mailto:julian.klode@canonical.c=
om" target=3D"_blank" rel=3D"noreferrer">julian.klode@canonical.com</a>&gt;=
<br>
&gt; Signed-off-by: Ard Biesheuvel &lt;<a href=3D"mailto:ardb@kernel.org" t=
arget=3D"_blank" rel=3D"noreferrer">ardb@kernel.org</a>&gt;<br>
<br>
Ping?<br>
<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/loader/i386/linux.c | 12 ++++++++++++<br>
&gt;=C2=A0 include/grub/i386/linux.h=C2=A0 =C2=A0 =C2=A0| 15 +++++++++++++-=
-<br>
&gt;=C2=A0 2 files changed, 25 insertions(+), 2 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/lin=
ux.c<br>
&gt; index 997647a33326eeb8..a83cc52a656d587b 100644<br>
&gt; --- a/grub-core/loader/i386/linux.c<br>
&gt; +++ b/grub-core/loader/i386/linux.c<br>
&gt; @@ -624,6 +624,18 @@ grub_linux_boot (void)<br>
&gt;=C2=A0 =C2=A0 }<br>
&gt;=C2=A0 #endif<br>
&gt;<br>
&gt; +#if defined (GRUB_MACHINE_EFI) &amp;&amp; defined (__x86_64__)<br>
&gt; +=C2=A0 if (grub_le_to_cpu16 (ctx.params-&gt;version) &gt;=3D 0x020c &=
amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 (linux_params.xloadflags &amp; LINUX_X86_XLF_KER=
NEL_64) !=3D 0)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 struct grub_relocator64_efi_state state64;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 state64.rsi =3D ctx.real_mode_target;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 state64.rip =3D ctx.params-&gt;code32_start + LI=
NUX_X86_STARTUP64_OFFSET;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return grub_relocator64_efi_boot (relocator, sta=
te64);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +#endif<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 /* FIXME.=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 /*=C2=A0 asm volatile (&quot;lidt %0&quot; : : &quot;m&qu=
ot; (idt_desc)); */<br>
&gt;=C2=A0 =C2=A0 state.ebp =3D state.edi =3D state.ebx =3D 0;<br>
&gt; diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h<br>
&gt; index 0fd6e1212fd2fa86..d4b550869534e255 100644<br>
&gt; --- a/include/grub/i386/linux.h<br>
&gt; +++ b/include/grub/i386/linux.h<br>
&gt; @@ -69,6 +69,16 @@<br>
&gt;=C2=A0 #define GRUB_LINUX_OFW_SIGNATURE=C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0 (&#39; &#39; &lt;&lt; 24 | &#39;W&#39; &lt;&lt; 16 | &#39=
;F&#39; &lt;&lt; 8 | &#39;O&#39;)<br>
&gt;<br>
&gt; +#define LINUX_X86_XLF_KERNEL_64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (1&lt;&lt;0)<br>
&gt; +#define LINUX_X86_XLF_CAN_BE_LOADED_ABOVE_4G=C2=A0 =C2=A0(1&lt;&lt;1)=
<br>
&gt; +#define LINUX_X86_XLF_EFI_HANDOVER_32=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (1&lt;&lt;2)<br>
&gt; +#define LINUX_X86_XLF_EFI_HANDOVER_64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (1&lt;&lt;3)<br>
&gt; +#define LINUX_X86_XLF_EFI_KEXEC=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (1&lt;&lt;4)<br>
&gt; +#define LINUX_X86_XLF_5LEVEL=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0(1&lt;&lt;5)<br>
&gt; +#define LINUX_X86_XLF_5LEVEL_ENABLED=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0(1&lt;&lt;6)<br>
&gt; +<br>
&gt; +#define LINUX_X86_STARTUP64_OFFSET=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A00x200<br>
&gt; +<br>
&gt;=C2=A0 #ifndef ASM_FILE<br>
&gt;<br>
&gt;=C2=A0 #define GRUB_E820_RAM=C2=A0 =C2=A0 =C2=A0 =C2=A0 1<br>
&gt; @@ -138,7 +148,7 @@ struct linux_i386_kernel_header<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t kernel_alignment;<br>
&gt;=C2=A0 =C2=A0 grub_uint8_t relocatable;<br>
&gt;=C2=A0 =C2=A0 grub_uint8_t min_alignment;<br>
&gt; -=C2=A0 grub_uint8_t pad[2];<br>
&gt; +=C2=A0 grub_uint16_t xloadflags;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t cmdline_size;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t hardware_subarch;<br>
&gt;=C2=A0 =C2=A0 grub_uint64_t hardware_subarch_data;<br>
&gt; @@ -315,7 +325,8 @@ struct linux_kernel_params<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t initrd_addr_max;=C2=A0 =C2=A0 =C2=A0 =C2=A0=
/* Maximum initrd address */<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t kernel_alignment;=C2=A0 =C2=A0 =C2=A0 /* Al=
ignment of the kernel */<br>
&gt;=C2=A0 =C2=A0 grub_uint8_t relocatable_kernel;=C2=A0 =C2=A0 =C2=A0/* Is=
 the kernel relocatable */<br>
&gt; -=C2=A0 grub_uint8_t pad1[3];<br>
&gt; +=C2=A0 grub_uint8_t min_alignment;<br>
&gt; +=C2=A0 grub_uint16_t xloadflags;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t cmdline_size;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 /* Size of the kernel command line */<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t hardware_subarch;<br>
&gt;=C2=A0 =C2=A0 grub_uint64_t hardware_subarch_data;<br>
&gt; --<br>
&gt; 2.39.2<br>
&gt;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000311f960603743424--


--===============4275929189853546223==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4275929189853546223==--

