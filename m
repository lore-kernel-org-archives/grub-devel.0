Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNoJj-0005nJ-5Z
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 06:56:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNoJh-0005lK-Up
	for grub-devel@gnu.org; Sat, 09 Feb 2008 06:56:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNoJg-0005iJ-4E
	for grub-devel@gnu.org; Sat, 09 Feb 2008 06:56:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNoJf-0005i4-TZ
	for grub-devel@gnu.org; Sat, 09 Feb 2008 06:56:19 -0500
Received: from ti-out-0910.google.com ([209.85.142.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JNoJf-0003K4-HB
	for grub-devel@gnu.org; Sat, 09 Feb 2008 06:56:19 -0500
Received: by ti-out-0910.google.com with SMTP id a20so164890tia.10
	for <grub-devel@gnu.org>; Sat, 09 Feb 2008 03:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=AX8lGoI6npWYqSwGFu2duFizw/52dhCq98hCf5gr19s=;
	b=NJK/uVeN8ze1Rs/1dslqLRhMGIo21yOPO1MKMe3IdBrG0QBLTsnMP61lD7w8/tFuhREjHQ1UmsP9I2jLGIRDjKwI3SIh+fTO1ud/XeKHhktj7FL95ebHs/afAz+2VnqIhFlAlVdSDtDWJIhxdepw44Ei1nZJMbLKdMGiYEd62g4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Ooth1FDBIJkz/psqx9NgSJp/90PRr41iGKIEZNhn3InvzPsyqUhI2hFIisFeWiS5TSJjaYrRyMjcFsosIpIxF3FetDwU9OO+1VL2Jz4wQqEmD3Qaepn+/GnDq+FglCpg/JkkrNbND3D9761NUmICHvJ/95+KIGMzW5eVLDirhBQ=
Received: by 10.110.32.9 with SMTP id f9mr7869129tif.33.1202558176290;
	Sat, 09 Feb 2008 03:56:16 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sat, 9 Feb 2008 03:56:16 -0800 (PST)
Message-ID: <ca0f59980802090356i2bcacd4ch91931f9e8d61b567@mail.gmail.com>
Date: Sat, 9 Feb 2008 19:56:16 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080208224510.GB12839@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47ACA35C.6080803@t-online.de> <20080208191743.GB24599@thorin>
	<47ACD19B.8040702@t-online.de> <20080208224510.GB12839@thorin>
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
X-List-Received-Date: Sat, 09 Feb 2008 11:56:22 -0000

On Feb 9, 2008 6:45 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Fri, Feb 08, 2008 at 11:03:07PM +0100, Christian Franke wrote:
> >
> > Yes, all of my boot CDs work :-)
> >
> > Meantime, I found the problem: cdboot.img was > 512 bytes. I forgot to
> > add the ld script necessary for the Cygwin build (-N does not work).
> > Should have checked this first, sorry.
>
> Is this a remaining patch that was needed for Cygwin?
>
> > Now the CD boots, but the result is interesting:
> >
> > Real PC: escape to rescue mode, root=hd31, no (cd0) device, no modules.
> >
> > VMWare: same.
> >
> > VirtualPC: escape to rescue mode, root=cd15, (cd0) exists, normal mode
> > can be started manually.
> >
> > VirtualBox: Works as expected.

For VirtualPC, try the following patch:

diff --git a/kern/i386/pc/init.c b/kern/i386/pc/init.c
index 7237492..5eb5484 100644
--- a/kern/i386/pc/init.c
+++ b/kern/i386/pc/init.c
@@ -77,9 +77,9 @@ make_install_device (void)
       if (grub_root_drive == 0xFF)
         grub_root_drive = grub_boot_drive;

-      if (grub_root_drive >= GRUB_BIOSDISK_MACHINE_CDROM_START)
-        grub_sprintf (dev, "(cd%u",
-		      grub_root_drive - GRUB_BIOSDISK_MACHINE_CDROM_START);
+      if ((grub_root_drive >= GRUB_BIOSDISK_MACHINE_CDROM_START) &&
+          (grub_root_drive < GRUB_BIOSDISK_MACHINE_CDROM_END))
+	grub_strcpy (dev, "(cd0)");
       else
         grub_sprintf (dev, "(%cd%u",
 		      (grub_root_drive & 0x80) ? 'h' : 'f',

For Real PC, you should be able to fix it by setting
GRUB_BIOSDISK_MACHINE_CDROM_START to 0x9F in
/include/grub/i386/pc/biosdisk.h, but i don't recommend using it as
default value.

-- 
Bean


