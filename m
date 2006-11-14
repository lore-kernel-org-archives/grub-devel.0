Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GjpAC-00004u-Sq
	for mharc-grub-devel@gnu.org; Mon, 13 Nov 2006 22:40:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GjpAB-0008VY-7i
	for grub-devel@gnu.org; Mon, 13 Nov 2006 22:40:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GjpAA-0008V2-7q
	for grub-devel@gnu.org; Mon, 13 Nov 2006 22:40:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GjpA9-0008Um-SI
	for grub-devel@gnu.org; Mon, 13 Nov 2006 22:40:42 -0500
Received: from [207.69.195.69] (helo=pop-savannah.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GjpA9-0002j7-Ah
	for grub-devel@gnu.org; Mon, 13 Nov 2006 22:40:41 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-savannah.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GjpA8-0002YS-00
	for grub-devel@gnu.org; Mon, 13 Nov 2006 22:40:40 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <e4843e530611060107v23a5499fo5b11593ce3924c3f@mail.gmail.com>
References: <e4843e530611060107v23a5499fo5b11593ce3924c3f@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 13 Nov 2006 21:40:39 -0600
Message-Id: <1163475639.30879.25.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: does disk geometry depend on partition table?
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
X-List-Received-Date: Tue, 14 Nov 2006 03:40:44 -0000

On Mon, 2006-11-06 at 17:07 +0800, Zhixu Liu wrote:
> Hi, all, 
> 
> We encounter a strange problem recently. In short, following is the
> output of geometry of
> hd0 in situation with correct partition in disk and without partition
> in disk.
> When with correct partition table in disk hd0:
> 
>     grub> geometry (hd0)
>     drive 0x80: C/H/S = 500/16/32, The number of sectors = 256000, LBA
>
> When without partition table in disk hd0:
>     grub> geometry (hd0)
>     drive 0x80: C/H/S = 126/32/63, The number of sectors = 256000, LBA
> 
> The former is correct! However, it's strange that the disk geometry
> depend on the partition table?!
> Maybe this is due to a buggy BIOS implementation. We also check the
> code in disk/i386/pc/biosdisk.c
> or (stage2/bios.c) for grub-0.97, and for code in function
> grub_biosdisk_open (or get_diskinfo in grub-0.97), 
> there is a standard int13 check of disk after check with ext int13, 
> 
>   if(drive & 0x80) {
>      ...
>     version = grub_biosdisk_check_int13_extension(); 
>       if(version) {
>          grub_biosdisk_get_diskinfo_int13_extensions();
>       }
>    }
> 
>    grub_biosdisk_get_diskinfo_standard()
> 
> We're wondering does it really need to call
> grub_biosdisk_get_diskinfo_standard() again if we have get the
> necessary information 
> from ext int13? I think we call the later only if ext int13 failed for
> some reason. Especially in our case the code should be . 
> 
>   if(drive & 0x80) {
>      ...
>     version = grub_biosdisk_check_int13_extension();
>       if(version) {
>          grub_biosdisk_get_diskinfo_int13_extensions();
>       } else {
>          grub_biosdisk_get_diskinfo_standard()
>       }
>    }
> 
> and it do works!

Thanks for your report, Zhixu. Does this patch work?

Index: disk/i386/pc/biosdisk.c
===================================================================
RCS file: /cvsroot/grub/grub2/disk/i386/pc/biosdisk.c,v
retrieving revision 1.9
diff -u -p -r1.9 biosdisk.c
--- disk/i386/pc/biosdisk.c     29 Jul 2006 10:11:01 -0000      1.9
+++ disk/i386/pc/biosdisk.c     14 Nov 2006 03:39:47 -0000
@@ -133,21 +133,24 @@ grub_biosdisk_open (const char *name, gr
        }
     }

-  if (grub_biosdisk_get_diskinfo_standard (drive,
-                                          &data->cylinders,
-                                          &data->heads,
-                                          &data->sectors) != 0)
+  if (! total_sectors)
     {
-      grub_free (data);
-      return grub_error (GRUB_ERR_BAD_DEVICE, "cannot get C/H/S values");
-    }
+      /* FDD, or HDD without int13 extensions.  */
+      if (grub_biosdisk_get_diskinfo_standard (drive,
+                                              &data->cylinders,
+                                              &data->heads,
+                                              &data->sectors) != 0)
+       {
+         grub_free (data);
+         return grub_error (GRUB_ERR_BAD_DEVICE, "cannot get C/H/S values");
+       }

-  if (! total_sectors)
-    total_sectors = data->cylinders * data->heads * data->sectors;
+      total_sectors = data->cylinders * data->heads * data->sectors;
+    }

   disk->total_sectors = total_sectors;
   disk->data = data;
-
+
   return GRUB_ERR_NONE;
 }


-Hollis



