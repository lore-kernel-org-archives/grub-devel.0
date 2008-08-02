Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KPFA5-0005dW-0F
	for mharc-grub-devel@gnu.org; Sat, 02 Aug 2008 07:20:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KPFA3-0005am-7d
	for grub-devel@gnu.org; Sat, 02 Aug 2008 07:20:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KPFA2-0005Y3-Dn
	for grub-devel@gnu.org; Sat, 02 Aug 2008 07:20:34 -0400
Received: from [199.232.76.173] (port=52945 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KPFA1-0005Xt-Qj
	for grub-devel@gnu.org; Sat, 02 Aug 2008 07:20:33 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:53157)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KPFA1-0000Ej-71
	for grub-devel@gnu.org; Sat, 02 Aug 2008 07:20:33 -0400
Received: by ti-out-0910.google.com with SMTP id u5so327752tia.10
	for <grub-devel@gnu.org>; Sat, 02 Aug 2008 04:20:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=8lkIBuAsYl28SuSUUlI9Gqy+6yVSaIoRywtQrGBiv1A=;
	b=Tc9NT/suqy4PfnyIiBmyWrMHgeDTiiaBO0w7d+gIbmJZ/C/eNp4ff0Q0LYkdxfSMkb
	xI/ETWCYa8LlX2hHq4XXJJHBpzbSRT3vu9M2nMU14VGRrcxcuvCqPM7zSWUdGpZLUMp9
	qgwWOo1cS1Ns06xzOwSPP5M+1lmlzjmphxZN4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=kJvAn2sI5j3tMduhgwdjGq2AoUgA20wEt4kLr0LQEfjZMEquqQNDwrV8W43ePsNSxt
	mWB/8DoWAh1iILeq/C3S/BDrpN7Lm6qh9Y10DAWDnaf/m+wmMh+1CZLxTmBc/2hgkmSW
	4vE7DjAvEc6rFiIbc4aByLFkNkguPPo32Viw0=
Received: by 10.110.15.9 with SMTP id 9mr8795867tio.44.1217676031585;
	Sat, 02 Aug 2008 04:20:31 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 2 Aug 2008 04:20:31 -0700 (PDT)
Message-ID: <ca0f59980808020420q7ec26c69t8f1523f2d507c7b1@mail.gmail.com>
Date: Sat, 2 Aug 2008 19:20:31 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080802104828.GA11358@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807300950t5e155c9dw29ab517bab9bdab0@mail.gmail.com>
	<20080802104828.GA11358@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PXE support for grub2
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
X-List-Received-Date: Sat, 02 Aug 2008 11:20:35 -0000

On Sat, Aug 2, 2008 at 6:48 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Jul 31, 2008 at 12:50:22AM +0800, Bean wrote:
>> +#if 1
>> +#define GRUB_PXE_BOOTP_DHCPVEND      1024    /* DHCP extended vendor field size */
>> +#else
>> +#define GRUB_PXE_BOOTP_DHCPVEND      312     /* DHCP standard vendor field size */
>> +#endif
>
> A comment would be helpful to explain the 'if 1' option.
>
>> --- a/kern/i386/pc/init.c
>> +++ b/kern/i386/pc/init.c
>> @@ -71,14 +71,19 @@ make_install_device (void)
>>        if (grub_root_drive == 0xFF)
>>          grub_root_drive = grub_boot_drive;
>>
>> -      grub_sprintf (dev, "(%cd%u", (grub_root_drive & 0x80) ? 'h' : 'f',
>> -                    grub_root_drive & 0x7f);
>> +      if (grub_root_drive == 0x7F)
>> +        grub_strcpy (dev, "(pxe");
>> +      else
>> +        {
>> +          grub_sprintf (dev, "(%cd%u", (grub_root_drive & 0x80) ? 'h' : 'f',
>> +                        grub_root_drive & 0x7f);
>>
>> -      if (grub_install_dos_part >= 0)
>> -     grub_sprintf (dev + grub_strlen (dev), ",%u", grub_install_dos_part + 1);
>> +          if (grub_install_dos_part >= 0)
>> +         grub_sprintf (dev + grub_strlen (dev), ",%u", grub_install_dos_part + 1);
>>
>> -      if (grub_install_bsd_part >= 0)
>> -     grub_sprintf (dev + grub_strlen (dev), ",%c", grub_install_bsd_part + 'a');
>> +          if (grub_install_bsd_part >= 0)
>> +         grub_sprintf (dev + grub_strlen (dev), ",%c", grub_install_bsd_part + 'a');
>> +     }
>>
>>        grub_sprintf (dev + grub_strlen (dev), ")%s", grub_prefix);
>>        grub_strcpy (grub_prefix, dev);
>
> Can we avoid this?  I wish make_install_device() was reduced and eventually
> disappeared.
>
> Since we already know at install time that the boot drive will be 0x7f, why not
> just set the drive via grub-mkimage --prefix?

Hi,

Yes, we can set this in grub-mkimage.

>
>> --- a/kern/i386/pc/startup.S
>> +++ b/kern/i386/pc/startup.S
>> @@ -2053,3 +2053,102 @@ FUNCTION(grub_vbe_bios_set_palette_data)
>>       popl    %ebx
>>       popl    %ebp
>>       ret
>> +
>> +
>> +pxe_rm_entry:
>> +     .long   0
>> +
>> +/*
>> + * struct grub_pxenv *grub_pxe_scan (void);
>> + */
>> +FUNCTION(grub_pxe_scan)
>
> Could these go in a module?  If they're only used by disk/i386/pc/pxe.c,
> maybe they could be merged with that?

The problem is that they need to call real mode function provided by
the pxe rom, so this code must be loaded under 1m. We can solve this
with real mode stub or the patch suggested by daChaac, but it's not
there yet. So we need to keep it in startup.S for some time.

-- 
Bean


