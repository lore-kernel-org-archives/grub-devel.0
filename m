Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNtIb-00072s-Ee
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 12:15:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNtIZ-0006zN-V8
	for grub-devel@gnu.org; Sat, 09 Feb 2008 12:15:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNtIY-0006wg-CA
	for grub-devel@gnu.org; Sat, 09 Feb 2008 12:15:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNtIY-0006wQ-7r
	for grub-devel@gnu.org; Sat, 09 Feb 2008 12:15:30 -0500
Received: from ti-out-0910.google.com ([209.85.142.185])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JNtIX-0005nw-Lw
	for grub-devel@gnu.org; Sat, 09 Feb 2008 12:15:30 -0500
Received: by ti-out-0910.google.com with SMTP id a20so170185tia.10
	for <grub-devel@gnu.org>; Sat, 09 Feb 2008 09:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=vVz/hl7Rj1III/e6V/cqz+Lu5lLKfrXQ3r9YX2LTRM4=;
	b=ewQk1t9DINa+hjpgTQ8uVZMarSP1H5BZQC6xbrSlpBP9vKdDVxFEy1izU/OAgxmU6E7m3kIdHAC/2SgjSKAth7zpl1YdSC8FUn+TaQiJrbeuPlnQoiTyXDjUcJWAww035Yt435FKqSGE7cWexKPkNgI9Z5r+ajECAXDZieO5fOA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=vSYlaY3kUBjCWuhHOnsIcqOjnqVfJnAiiatMYay9nOom+AqptjtlAEQhIOivP1+pCz1NYyKubLCfYt6Pw2gbPUinxGmYj9JNWLaNZX5cG2ZZcjkDq8291NA1hosP5W5bz32qEWr6QqdpxbnVfqjoaZvontBCmqKLvHJiQbzC5qM=
Received: by 10.110.5.14 with SMTP id 14mr7897418tie.10.1202577327446;
	Sat, 09 Feb 2008 09:15:27 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sat, 9 Feb 2008 09:15:27 -0800 (PST)
Message-ID: <ca0f59980802090915w14eb069sae94f9ae0880d413@mail.gmail.com>
Date: Sun, 10 Feb 2008 01:15:27 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47ADDA78.5020602@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47ACA35C.6080803@t-online.de> <20080208191743.GB24599@thorin>
	<47ACD19B.8040702@t-online.de> <20080208224510.GB12839@thorin>
	<ca0f59980802090356i2bcacd4ch91931f9e8d61b567@mail.gmail.com>
	<47ADDA78.5020602@t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Create floppy emulation boot CD with grub-mkimage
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
X-List-Received-Date: Sat, 09 Feb 2008 17:15:32 -0000

On Feb 10, 2008 12:53 AM, Christian Franke <Christian.Franke@t-online.de> wrote:
> Bean wrote:
> >> ...
> >>
> >>> Now the CD boots, but the result is interesting:
> >>>
> >>> Real PC: escape to rescue mode, root=hd31, no (cd0) device, no modules.
> >>>
> >>> VMWare: same.
> >>>
> >>> VirtualPC: escape to rescue mode, root=cd15, (cd0) exists, normal mode
> >>> can be started manually.
> >>>
> >>> VirtualBox: Works as expected.
> >>>
> >
> > For VirtualPC, try the following patch:
> >
> > diff --git a/kern/i386/pc/init.c b/kern/i386/pc/init.c
> > index 7237492..5eb5484 100644
> > --- a/kern/i386/pc/init.c
> > +++ b/kern/i386/pc/init.c
> > @@ -77,9 +77,9 @@ make_install_device (void)
> >        if (grub_root_drive == 0xFF)
> >          grub_root_drive = grub_boot_drive;
> >
> > -      if (grub_root_drive >= GRUB_BIOSDISK_MACHINE_CDROM_START)
> > -        grub_sprintf (dev, "(cd%u",
> > -                   grub_root_drive - GRUB_BIOSDISK_MACHINE_CDROM_START);
> > +      if ((grub_root_drive >= GRUB_BIOSDISK_MACHINE_CDROM_START) &&
> > +          (grub_root_drive < GRUB_BIOSDISK_MACHINE_CDROM_END))
> > +     grub_strcpy (dev, "(cd0)");
> >        else
> >          grub_sprintf (dev, "(%cd%u",
> >                     (grub_root_drive & 0x80) ? 'h' : 'f',
> >
> >
>
> Thanks. This works, after changing "(cd0)" to "(cd0" :-)
>
>
> > For Real PC, you should be able to fix it by setting
> > GRUB_BIOSDISK_MACHINE_CDROM_START to 0x9F in
> > /include/grub/i386/pc/biosdisk.h, but i don't recommend using it as
> > default value.
> >
> >
>
> With this change, the rescue CD works also on the real PC (Asus MB with
> Phoenix Award BIOS) and VMware.
>
> I have added this to get diagnostic output of boot/root_drive:
>
> --- grub2.orig/kern/i386/pc/init.c    2008-02-03 20:29:53.125000000 +0100
> +++ grub2/kern/i386/pc/init.c    2008-02-09 17:01:17.093750000 +0100
> @@ -247,6 +247,12 @@
>  void
>  grub_machine_set_prefix (void)
>  {
> +  char val[20];
> +  grub_sprintf (val, "0x%02x", grub_boot_drive);
> +  grub_env_set ("drive_boot", val);
> +  grub_sprintf (val, "0x%02x", grub_root_drive);
> +  grub_env_set ("drive_root", val);
> +
>    /* Initialize the prefix.  */
>    grub_env_set ("prefix", make_install_device ());
>  }
>
>
> Results:
>
> PC: grub_boot_drive=0x9f, but INT13 Extensions reported for 0x9f
>
> VMware: grub_boot_drive=0x9f
>
> VirtualPC: grub_boot_drive=0xef
>
> VirtualBox: grub_boot_drive=0xe0
>
> GRUB_MOD_INIT(biosdisk) detects INT13 Extensions for 0x9f on the real
> PC, therefore "(cd0)" does not appear in "ls" output.
> Nevertheless, access to (cd0) and everthing else works as expected due
> to the default setting of
> biosdisk.c::cd_start = 0x9f.
>
> But this won't work with any other setting of
> GRUB_BIOSDISK_MACHINE_CDROM_START.
>
>
> Conclusions:
> - I like standards, because there are so many to choose from :-)
> - We probably should discuss boot CD drive detection in a new thread.
> - A floppy emulation rescue CD as a last resort makes sense ;-)
>
> Christian

I don't know which drive to start scanning for cdrom. 0x9F means at
most 31 hard drives, i think it's fine for the most time.

-- 
Bean


