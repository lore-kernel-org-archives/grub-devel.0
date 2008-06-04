Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3qr9-0007e1-Ui
	for mharc-grub-devel@gnu.org; Wed, 04 Jun 2008 07:08:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3qr8-0007dK-FO
	for grub-devel@gnu.org; Wed, 04 Jun 2008 07:08:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3qr6-0007aS-0i
	for grub-devel@gnu.org; Wed, 04 Jun 2008 07:08:37 -0400
Received: from [199.232.76.173] (port=48016 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3qr5-0007aK-Rz
	for grub-devel@gnu.org; Wed, 04 Jun 2008 07:08:35 -0400
Received: from rv-out-0708.google.com ([209.85.198.246]:31664)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K3qr5-0002ji-7v
	for grub-devel@gnu.org; Wed, 04 Jun 2008 07:08:35 -0400
Received: by rv-out-0708.google.com with SMTP id k29so86177rvb.6
	for <grub-devel@gnu.org>; Wed, 04 Jun 2008 04:08:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ecreYl5VmbDKa3qmdZsIJYh8EooHw1B5HKOgsyJ/rNU=;
	b=gd/Fnt1jpztaIhKoODx2Yx7HB1Yv8L03kwdT62TBn+eHumZgxMNTB3EVCtghXXsc/f
	x7dIGrutrYxaAWPKITrvfudglofuzCWJKssdSDhAVdjSgMnG1b9/SrNefPLxQYNTdko3
	Ixi+/ktmcpHPGIPCYjBVRhEebBaZ7gNvGMLbE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=J2Xgn4bLyAB1kqA0XB/OtFRUZyl41SY7giH+9OiZpGDLX0PzcN1sdiZAY8xcfuvHWR
	yyuqfy6q+j0Kvb/0CanXRpUD5Xfwx0zvX7VEZmafeMP/iFaemhqUBEcnl3WYxarBFXAF
	0y9XGKqSwEgdwea5RMNniwRMqJWGx8fjfSlY0=
Received: by 10.140.131.11 with SMTP id e11mr6041643rvd.234.1212577713114;
	Wed, 04 Jun 2008 04:08:33 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Wed, 4 Jun 2008 04:08:33 -0700 (PDT)
Message-ID: <ca0f59980806040408v47d389dfr4993b11f1958fde3@mail.gmail.com>
Date: Wed, 4 Jun 2008 19:08:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48467600.9090203@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4840123A.5020003@isaac.cedarswampstudios.org>
	<48406B3F.1070704@isaac.cedarswampstudios.org>
	<20080531093501.GA6619@thorin>
	<48419F91.3070408@isaac.cedarswampstudios.org>
	<20080531192640.GA25920@thorin>
	<4841C728.5070008@isaac.cedarswampstudios.org>
	<ca0f59980806022306s18ce9fc2y32aff0f645aea128@mail.gmail.com>
	<48457141.3020405@isaac.cedarswampstudios.org>
	<ca0f59980806031128q3753f536s72bf3cb3d90ac1a5@mail.gmail.com>
	<48467600.9090203@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Wed, 04 Jun 2008 11:08:38 -0000

On Wed, Jun 4, 2008 at 7:01 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> how do you apply this patch?  With `patch -p1` I'm getting:
> 2 out of 4 hunks FAILED -- saving rejects to file
> loader/i386/efi/linux.c.rej
>
> any more infos needed?

There maybe some code mixups, try this one:

BTW, are you using a customized kernel ? Some people reports that efi
booting don't work. They have 32-bit firmware just like yours, but
hangs even without the initrd.


diff --git a/loader/i386/efi/linux.c b/loader/i386/efi/linux.c
index ee3fb99..5ace7c0 100644
--- a/loader/i386/efi/linux.c
+++ b/loader/i386/efi/linux.c
@@ -601,7 +601,7 @@ grub_rescue_cmd_initrd (int argc, char *argv[])

   lh = (struct linux_kernel_header *) real_mode_mem;

-  addr_max = grub_cpu_to_le32 (lh->initrd_addr_max);
+  addr_max = (grub_cpu_to_le32 (lh->initrd_addr_max) << 10);
   if (linux_mem_size != 0 && linux_mem_size < addr_max)
     addr_max = linux_mem_size;

@@ -612,7 +612,8 @@ grub_rescue_cmd_initrd (int argc, char *argv[])
   addr_max -= 0x10000;

   /* Usually, the compression ratio is about 50%.  */
-  addr_min = (grub_addr_t) prot_mode_mem + ((prot_mode_pages * 3) << 12);
+  addr_min = (grub_addr_t) prot_mode_mem + ((prot_mode_pages * 3) << 12)
+             + page_align (size);

   /* Find the highest address to put the initrd.  */
   mmap_size = find_mmap_size ();
@@ -625,8 +626,6 @@ grub_rescue_cmd_initrd (int argc, char *argv[])
        desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
     {
       if (desc->type == GRUB_EFI_CONVENTIONAL_MEMORY
-	  && desc->physical_start >= addr_min
-	  && desc->physical_start + size < addr_max
 	  && desc->num_pages >= initrd_pages)
 	{
 	  grub_efi_physical_address_t physical_end;
@@ -635,6 +634,9 @@ grub_rescue_cmd_initrd (int argc, char *argv[])
 	  if (physical_end > addr_max)
 	    physical_end = addr_max;

+          if (physical_end < addr_min)
+            continue;
+
 	  if (physical_end > addr)
 	    addr = physical_end - page_align (size);
 	}


-- 
Bean


