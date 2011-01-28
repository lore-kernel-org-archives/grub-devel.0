Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PipPu-0003GD-Q0
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2011 09:35:14 -0500
Received: from [140.186.70.92] (port=52170 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PipPr-0003Fw-UE
	for grub-devel@gnu.org; Fri, 28 Jan 2011 09:35:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1PipPq-0000QW-Ue
	for grub-devel@gnu.org; Fri, 28 Jan 2011 09:35:11 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:44537)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1PipPq-0000QF-Oy
	for grub-devel@gnu.org; Fri, 28 Jan 2011 09:35:10 -0500
Received: by fxm12 with SMTP id 12so4063110fxm.0
	for <grub-devel@gnu.org>; Fri, 28 Jan 2011 06:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:date:from:x-x-sender:to:subject:message-id
	:mime-version:content-type;
	bh=GHkJxHzkjhPHwLO0EeCpwt59SX6fo6mdupnQu34FyJ8=;
	b=b3UOA+71Xwd33sc74XmNsTUgeqHMbmfyxDqpLcawJr+ALAFCHzccwy+eYVN5SNak9u
	oDC6iGbR/TjVLZoTUWGPpMZANkfR15y7NwyN13bovZX7PU1jgOxDnAjwApIDwhwlk4QM
	jQf8lZRPbcwL1ME6wY2NWSWCwCOdJE758feg4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:x-x-sender:to:subject:message-id:mime-version
	:content-type;
	b=wdaNlgF6p2mcu4MaLhpv03b+eAJRF5BYS08MyuTLau/78SnayVUloIvGTgJbjHtyAc
	ySMyCoPTBxSYm/PkJnQrnUrxfhZ8iQXKap4xYKum8CIBx7vsGNWZTlXKOU1xLzLq7Udx
	ZKTIGzfIqz+GsscmU7mVkH36JCnMWUkFOkOCo=
Received: by 10.223.79.1 with SMTP id n1mr1048442fak.36.1296225309125;
	Fri, 28 Jan 2011 06:35:09 -0800 (PST)
Received: from boston.corp.fedex.com (bb119-74-187-229.singnet.com.sg
	[119.74.187.229])
	by mx.google.com with ESMTPS id r24sm6444623fax.3.2011.01.28.06.35.06
	(version=SSLv3 cipher=RC4-MD5); Fri, 28 Jan 2011 06:35:08 -0800 (PST)
Date: Fri, 28 Jan 2011 22:35:04 +0800 (SGT)
From: Jeff Chua <jeff.chua.linux@gmail.com>
X-X-Sender: root@boston.corp.fedex.com
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <Pine.LNX.4.64.1101282233550.2966@boston.corp.fedex.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Subject: grub2 vga problem with [revno: 3054]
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
X-List-Received-Date: Fri, 28 Jan 2011 14:35:13 -0000


It seems after revno: 3504 is applied, booting linux with terminal_output 
gfxterm and background_image caused the screen to hang. Reverting the 
patch solves the problem.


Thanks,
Jeff

------------------------------------------------------------
revno: 3054
committer: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
branch nick: grub
timestamp: Tue 2011-01-11 00:02:01 +0100
message:
         Pass more appropriate video id to Linux.

         * grub-core/loader/i386/linux.c (grub_linux_setup_video): Use
         grub_video_get_driver_id and variable gfxpayloadforcelfb to
         fill have_vga.
         (grub_linux_boot): Rely on grub_linux_setup_video to fill have_vga and
         shift params->lfb_size.
         * include/grub/i386/linux.h: Make an enume out of have_vga values.
------------------------------------------------------------


--- grub2/grub-core/loader/i386/linux.c	2011-01-11 08:59:20.000000000 +0800
+++ grub2/grub-core/loader/i386/linux.c	2011-01-28 16:23:45.000000000 +0800
@@ -310,6 +310,13 @@
    struct grub_video_mode_info mode_info;
    void *framebuffer;
    grub_err_t err;
+  grub_video_driver_id_t driver_id;
+  char *gfxlfbvar = grub_env_get ("gfxpayloadforcelfb");
+
+  driver_id = grub_video_get_driver_id ();
+
+  if (driver_id == GRUB_VIDEO_DRIVER_NONE)
+    return 1;

    err = grub_video_get_info_and_fini (&mode_info, &framebuffer);

@@ -336,12 +343,40 @@
    params->reserved_mask_size = mode_info.reserved_mask_size;
    params->reserved_field_pos = mode_info.reserved_field_pos;

+  if (gfxlfbvar && (gfxlfbvar[0] == '1' || gfxlfbvar[0] == 'y'))
+    params->have_vga = GRUB_VIDEO_LINUX_TYPE_SIMPLE;
+  else
+    {
+      switch (driver_id)
+	{
+	case GRUB_VIDEO_DRIVER_VBE:
+	  params->lfb_size >>= 16;
+	  params->have_vga = GRUB_VIDEO_LINUX_TYPE_VESA;
+	  break;
+ 
+	case GRUB_VIDEO_DRIVER_EFI_UGA:
+	case GRUB_VIDEO_DRIVER_EFI_GOP:
+	  params->have_vga = GRUB_VIDEO_LINUX_TYPE_EFIFB;
+	  break;
+
+	  /* FIXME: check if better id is available.  */
+	case GRUB_VIDEO_DRIVER_SM712:
+	case GRUB_VIDEO_DRIVER_VGA:
+	case GRUB_VIDEO_DRIVER_CIRRUS:
+	case GRUB_VIDEO_DRIVER_BOCHS:
+	  /* Make gcc happy. */
+	case GRUB_VIDEO_DRIVER_SDL:
+	case GRUB_VIDEO_DRIVER_NONE:
+	  params->have_vga = GRUB_VIDEO_LINUX_TYPE_SIMPLE;
+	  break;
+	}
+    }

  #ifdef GRUB_MACHINE_PCBIOS
    /* VESA packed modes may come with zeroed mask sizes, which need
       to be set here according to DAC Palette width.  If we don't,
       this results in Linux displaying a black screen.  */
-  if (mode_info.bpp <= 8)
+  if (driver_id == GRUB_VIDEO_DRIVER_VBE && mode_info.bpp <= 8)
      {
        struct grub_vbe_info_block controller_info;
        int status;
@@ -454,15 +489,7 @@
        grub_errno = GRUB_ERR_NONE;
      }

-  if (! grub_linux_setup_video (params))
-    {
-      /* Use generic framebuffer unless VESA is known to be supported.  */
-      if (params->have_vga != GRUB_VIDEO_LINUX_TYPE_VESA)
-	params->have_vga = GRUB_VIDEO_LINUX_TYPE_SIMPLE;
-      else
-	params->lfb_size >>= 16;
-    }
-  else
+  if (grub_linux_setup_video (params))
      {
  #if defined (GRUB_MACHINE_PCBIOS) || defined (GRUB_MACHINE_COREBOOT) || defined (GRUB_MACHINE_QEMU)
        params->have_vga = GRUB_VIDEO_LINUX_TYPE_TEXT;
@@ -768,10 +795,6 @@
  		break;
  	      }

-	    /* We can't detect VESA, but user is implicitly telling us that it
-	       is built-in because `vga=' parameter was used.  */
-	    params->have_vga = GRUB_VIDEO_LINUX_TYPE_VESA;
-
  	    linux_mode = &grub_vesa_mode_table[vid_mode
  					       - GRUB_VESA_MODE_TABLE_START];


