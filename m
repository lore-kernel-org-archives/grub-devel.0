Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3Pep-00077j-P4
	for mharc-grub-devel@gnu.org; Tue, 03 Jun 2008 02:06:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3Pen-000770-SX
	for grub-devel@gnu.org; Tue, 03 Jun 2008 02:06:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3Pel-00073y-Qq
	for grub-devel@gnu.org; Tue, 03 Jun 2008 02:06:05 -0400
Received: from [199.232.76.173] (port=54366 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3Pel-00073g-Mb
	for grub-devel@gnu.org; Tue, 03 Jun 2008 02:06:03 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:3244)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K3Pek-00026z-T9
	for grub-devel@gnu.org; Tue, 03 Jun 2008 02:06:03 -0400
Received: by ti-out-0910.google.com with SMTP id u5so514716tia.10
	for <grub-devel@gnu.org>; Mon, 02 Jun 2008 23:06:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=43Pl3rfvs8xIOcFHERDIE1jBEW8SPc4kLuvcHw1k9IM=;
	b=hUQpbDrFvNAiFTxEfmVPE8BdFGe84BRtvwfGJfN/MpAILaHpzNA+I5HvXM4n2OEG8aM6hXx7wD9U8NIiM/rpIYvtfFx7oGgqdt4vcoCNOrZKmeQQ6UFVodCETLlb4oKc1BsDIGcOnog3k/brAEMKnLYcaMFWfNDTIaJ1KY70pSI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=q00aKsIv1jx2XGpKsKCBdiwwGCEG0LayeuWp3cscSO7THoCQa+xmhOV+wP32vmERVyeSdTrby0aUSvKAU82Bbsv4bIEan58gRObJH3T3yMkAlM8vTqSp87OCicsKv5YYkMOlV7di3XMfQhWdS6ALjUxSydkjDEq4KM2P2mgBUWU=
Received: by 10.110.37.3 with SMTP id k3mr1583377tik.29.1212473161221;
	Mon, 02 Jun 2008 23:06:01 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 2 Jun 2008 23:06:01 -0700 (PDT)
Message-ID: <ca0f59980806022306s18ce9fc2y32aff0f645aea128@mail.gmail.com>
Date: Tue, 3 Jun 2008 14:06:01 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4841C728.5070008@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4840123A.5020003@isaac.cedarswampstudios.org>
	<48402600.8090805@isaac.cedarswampstudios.org>
	<ca0f59980805300917n69ec5010s5c89dd30bf15b9e9@mail.gmail.com>
	<48402B87.6060201@isaac.cedarswampstudios.org>
	<20080530192626.GA29768@thorin>
	<48406B3F.1070704@isaac.cedarswampstudios.org>
	<20080531093501.GA6619@thorin>
	<48419F91.3070408@isaac.cedarswampstudios.org>
	<20080531192640.GA25920@thorin>
	<4841C728.5070008@isaac.cedarswampstudios.org>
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
X-List-Received-Date: Tue, 03 Jun 2008 06:06:06 -0000

Hi,

The problem with initrd is that it can't allocate enough memory.
Please try the following patch, it will show some info that could be
be useful in debugging.

diff --git a/loader/i386/efi/linux.c b/loader/i386/efi/linux.c
index ee3fb99..327fcaf 100644
--- a/loader/i386/efi/linux.c
+++ b/loader/i386/efi/linux.c
@@ -619,6 +619,7 @@ grub_rescue_cmd_initrd (int argc, char *argv[])
   if (grub_efi_get_memory_map (&mmap_size, mmap_buf, 0, &desc_size, 0) <= 0)
     grub_fatal ("cannot get memory map");

+  grub_printf ("%x %x %x\n", addr_min, addr_max, initrd_pages);
   addr = 0;
   for (desc = mmap_buf;
        desc < NEXT_MEMORY_DESCRIPTOR (mmap_buf, mmap_size);

-- 
Bean


