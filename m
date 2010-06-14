Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OOCkn-0006gA-FJ
	for mharc-grub-devel@gnu.org; Mon, 14 Jun 2010 12:43:17 -0400
Received: from [140.186.70.92] (port=38350 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OOCkl-0006fD-F6
	for grub-devel@gnu.org; Mon, 14 Jun 2010 12:43:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OOCkj-0005PX-TH
	for grub-devel@gnu.org; Mon, 14 Jun 2010 12:43:15 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:40388)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OOCkj-0005PH-JZ
	for grub-devel@gnu.org; Mon, 14 Jun 2010 12:43:13 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OOCkh-00047W-8S
	for grub-devel@gnu.org; Mon, 14 Jun 2010 16:43:11 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OOCkg-0005uR-00; Mon, 14 Jun 2010 17:43:10 +0100
Date: Mon, 14 Jun 2010 17:43:10 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100614164310.GQ21862@riva.ucam.org>
References: <4C0BE2C7.4020407@gmail.com> <4C0D5AAE.6070504@gmail.com>
	<4C13B6A8.7060102@gmail.com> <4C13C33B.4090302@gmail.com>
	<4C15044D.9050608@gmail.com> <20100614113702.GN21862@riva.ucam.org>
	<AANLkTinXsnLZJrIZfaFPtt5JmKPwWPoi6cIw5s8do8T3@mail.gmail.com>
	<20100614132536.GO21862@riva.ucam.org>
	<20100614150251.GA19053@riva.ucam.org> <4C1651BF.9010306@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4C1651BF.9010306@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Which partitioning schemes should be supported by GRUB?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 Jun 2010 16:43:16 -0000

On Mon, Jun 14, 2010 at 05:58:55PM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 06/14/2010 05:02 PM, Colin Watson wrote:
> > 2010-06-14  Colin Watson  <cjwatson@ubuntu.com>
> >
> > 	Fix i386-pc prefix handling with nested partitions (Debian bug
> > 	#585068).
> >
> > 	* kern/i386/pc/init.c (make_install_device): If the prefix starts
> > 	with "(,", fill the boot drive in between those two characters, but
> > 	expect that a full partition specification including partition map
> > 	names will follow.
> > 	* util/i386/pc/grub-setup.c (setup): Unless an explicit prefix was
> > 	specified, write a prefix without the drive name but including a
> > 	full partition specification.
> 
> That makes a regression for multiboot loading of image if it was moved
> from one partition to another.

Do you have any suggestions on how to deal with that?  I'm not familiar
with multiboot and need guidance.

> > === modified file 'kern/i386/pc/init.c'
> > --- kern/i386/pc/init.c	2010-05-21 18:08:48 +0000
> > +++ kern/i386/pc/init.c	2010-06-14 14:44:13 +0000
> > @@ -83,6 +83,14 @@ make_install_device (void)
> >        grub_snprintf (ptr, sizeof (dev) - (ptr - dev), ")%s", grub_prefix);
> >        grub_strcpy (grub_prefix, dev);
> >      }
> > +  else if (grub_prefix[1] == ',')
> > +    {
> > +      /* We have a prefix, but still need to fill in the boot drive.  */
> > +      grub_snprintf (dev, sizeof (dev),
> > +		     "(%cd%u%s", (grub_boot_drive & 0x80) ? 'h' : 'f',
> > +		     grub_boot_drive & 0x7f, grub_prefix + 1);
> > +      grub_strcpy (grub_prefix, dev);
> > +    }
> 
> Or grub_prefix[1] == ')' to allow ()/boot/grub syntax for unpartitioned
> devices

Makes sense.  I've updated my local tree.

> > +	  if (root_part->parent)
> >   	    {
> > -	      if (root_dev->disk->partition->parent->parent)
> > +	      if (root_part->parent->parent)
> >  		grub_util_error ("Installing on doubly nested partitions is "
> >  				 "not supported");
> >   
> 
> This error must go away with that new syntax.

I agree, but how should kern/i386/pc/startup.S:multiboot_trampoline
cope?  I left this there because I didn't know a straightforward way to
deal with that.

> > -	      dos_part = root_dev->disk->partition->parent->number;
> > -	      bsd_part = root_dev->disk->partition->number;
> > +	      dos_part = root_part->parent->number;
> > +	      bsd_part = root_part->number;
> > +
> > +	      if (prefix[0] != '(')
> > +		{
> > +		  new_prefix = xasprintf ("(,%s%d,%s%d)%s",
> > +					  root_part->parent->partmap->name,
> > +					  root_part->parent->number + 1,
> > +					  root_part->partmap->name,
> > +					  root_part->number + 1,
> > +					  prefix);
> > +		  strcpy (prefix, new_prefix);
> > +		}
> >   
> 
> Please use grub_partition_get_name. It will greatly simplify this part.

Done, thanks.  (I had a memory leak too.)

Updated patch follows; same ChangeLog.

=== modified file 'kern/i386/pc/init.c'
--- kern/i386/pc/init.c	2010-05-21 18:08:48 +0000
+++ kern/i386/pc/init.c	2010-06-14 16:21:53 +0000
@@ -83,6 +83,14 @@ make_install_device (void)
       grub_snprintf (ptr, sizeof (dev) - (ptr - dev), ")%s", grub_prefix);
       grub_strcpy (grub_prefix, dev);
     }
+  else if (grub_prefix[1] == ',' || grub_prefix[1] == ')')
+    {
+      /* We have a prefix, but still need to fill in the boot drive.  */
+      grub_snprintf (dev, sizeof (dev),
+		     "(%cd%u%s", (grub_boot_drive & 0x80) ? 'h' : 'f',
+		     grub_boot_drive & 0x7f, grub_prefix + 1);
+      grub_strcpy (grub_prefix, dev);
+    }
 
   return grub_prefix;
 }

=== modified file 'util/i386/pc/grub-setup.c'
--- util/i386/pc/grub-setup.c	2010-06-11 20:31:16 +0000
+++ util/i386/pc/grub-setup.c	2010-06-14 16:29:54 +0000
@@ -99,6 +99,7 @@ setup (const char *dir,
   struct grub_boot_blocklist *first_block, *block;
   grub_int32_t *install_dos_part, *install_bsd_part;
   grub_int32_t dos_part, bsd_part;
+  char *prefix;
   char *tmp_img;
   int i;
   grub_disk_addr_t first_sector;
@@ -230,6 +231,8 @@ setup (const char *dir,
 				       + GRUB_KERNEL_MACHINE_INSTALL_DOS_PART);
   install_bsd_part = (grub_int32_t *) (core_img + GRUB_DISK_SECTOR_SIZE
 				       + GRUB_KERNEL_MACHINE_INSTALL_BSD_PART);
+  prefix = (char *) (core_img + GRUB_DISK_SECTOR_SIZE +
+		     GRUB_KERNEL_MACHINE_PREFIX);
 
   /* Open the root device and the destination device.  */
   root_dev = grub_device_open (root);
@@ -305,6 +308,18 @@ setup (const char *dir,
 	      dos_part = root_dev->disk->partition->number;
  	      bsd_part = -1;
  	    }
+
+	  if (prefix[0] != '(')
+	    {
+	      char *root_part_name, *new_prefix;
+
+	      root_part_name =
+		grub_partition_get_name (root_dev->disk->partition);
+	      new_prefix = xasprintf ("(,%s)%s", root_part_name, prefix);
+	      strcpy (prefix, new_prefix);
+	      free (new_prefix);
+	      free (root_part_name);
+	    }
 	}
       else
 	dos_part = bsd_part = -1;

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

