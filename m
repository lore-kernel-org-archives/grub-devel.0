Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNoye-0004Yt-Po
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 07:38:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNoyc-0004Vn-P6
	for grub-devel@gnu.org; Sat, 09 Feb 2008 07:38:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNoyb-0004T0-CI
	for grub-devel@gnu.org; Sat, 09 Feb 2008 07:38:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNoyb-0004Sc-2R
	for grub-devel@gnu.org; Sat, 09 Feb 2008 07:38:37 -0500
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JNoya-0003C8-V2
	for grub-devel@gnu.org; Sat, 09 Feb 2008 07:38:37 -0500
Received: by ti-out-0910.google.com with SMTP id a20so165557tia.10
	for <grub-devel@gnu.org>; Sat, 09 Feb 2008 04:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=xA+UJCvXdK/TRS0yaH7hm2hMCqf2Hm81G8h0r5JAgfw=;
	b=WKKd44EhYcznS79GdZydupcZ3J6GdB9co+DRrT1R8Mx28+9Vb6nkC6xqmZ4DQjmDlHe3TvNGhZlA1phUJ20L34g3zFkxDeiwp6IQfzG7LBOs6F1F0ApXXp56RvHzKkQWZSdUp9eJnrFmCj0knE74Q6lFBcliyMgL3eXkCiOYZMY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=t605UZj/CHYXlg0AJoq/lPftkca/PHhAGA3XDqK9nUFFYlsHsqizBqnH7SiWCUpmIk799W9VmUNZWGkV1qHyeQbLgiFCrp6hDA645BDjZOFdvcXjdZQsRANf0+XZdbm7zEOXv9rOLnlH0zpA01OqIt4YAsvTPt5IldmiqKtRzok=
Received: by 10.110.41.17 with SMTP id o17mr7877461tio.29.1202560714588;
	Sat, 09 Feb 2008 04:38:34 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sat, 9 Feb 2008 04:38:34 -0800 (PST)
Message-ID: <ca0f59980802090438r77db4520x6750280d47dd1c63@mail.gmail.com>
Date: Sat, 9 Feb 2008 20:38:34 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080209123230.GB970@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47ACA35C.6080803@t-online.de> <20080208191743.GB24599@thorin>
	<47ACD19B.8040702@t-online.de> <20080208224510.GB12839@thorin>
	<ca0f59980802090356i2bcacd4ch91931f9e8d61b567@mail.gmail.com>
	<20080209123230.GB970@thorin>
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
X-List-Received-Date: Sat, 09 Feb 2008 12:38:39 -0000

On Feb 9, 2008 8:32 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Feb 09, 2008 at 07:56:16PM +0800, Bean wrote:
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
>
> I'm confused by this.  Did you mean the opposite?  I.e. when grub_root_drive
> is out of bounds, set dev to cd0.

in biosdisk, cdrom drive is probed from
GRUB_BIOSDISK_MACHINE_CDROM_START to GRUB_BIOSDISK_MACHINE_CDROM_END,
the first one found is treated as (cd0).

-- 
Bean


