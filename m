Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JaG3M-0002ns-6w
	for mharc-grub-devel@gnu.org; Fri, 14 Mar 2008 15:58:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JaG3J-0002nL-B2
	for grub-devel@gnu.org; Fri, 14 Mar 2008 15:58:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JaG3H-0002mx-TY
	for grub-devel@gnu.org; Fri, 14 Mar 2008 15:58:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JaG3H-0002mu-OO
	for grub-devel@gnu.org; Fri, 14 Mar 2008 15:58:51 -0400
Received: from ti-out-0910.google.com ([209.85.142.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JaG3H-0002JR-3W
	for grub-devel@gnu.org; Fri, 14 Mar 2008 15:58:51 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1486245tia.10
	for <grub-devel@gnu.org>; Fri, 14 Mar 2008 12:58:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=4g1T7AY8RVIRVe+sBC2ioysiYaN45WmovVIHUNatJbw=;
	b=NOk2ZvnoPrWXeVm6YVLSc/w+gIGcOSZJ2ctgo+zLJuSMZulaCN3XDg4FVVMdbjq3+q7tFlDKCuGaEhy7jxmYGbPg2Pj+9IXorq8I/N5cu//Xzse/S/mvlYSpR/q3DnOwFlwIOt8tb91kSJ6pD7kZued3M2tJYi7ns6YoI80KPuM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=pwy1UgiLL1WA5wxky/q41unMGIig9Osj7Xc8PqPMyS3Sh4SjacOHVPwDR+yq1whCdxqNdi3FFSZJo8pUWTjJ7Aoje07d8W8qVLhPBohe2zIt6+7je0B5gM2oxARL5jM7NMbaOk5E1Ts69llkvROa+YByZADRpa7F/u4f+/EVp64=
Received: by 10.110.52.5 with SMTP id z5mr3665756tiz.17.1205524728749;
	Fri, 14 Mar 2008 12:58:48 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Fri, 14 Mar 2008 12:58:48 -0700 (PDT)
Message-ID: <ca0f59980803141258p1674d139v3a068a9d67983e8c@mail.gmail.com>
Date: Sat, 15 Mar 2008 03:58:48 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1205515683.2321.18.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980803050049x2d88e6a0tc10b6e91dadc7e26@mail.gmail.com>
	<47D16136.1060705@nic.fi>
	<ca0f59980803090833i9ef132crbe0bbcd35adfed3a@mail.gmail.com>
	<ca0f59980803100853h67c73aeh8ffee0552e3fbc78@mail.gmail.com>
	<47D6F556.9040500@t-online.de>
	<ca0f59980803112226o24a602eyfafcb20151e7d37c@mail.gmail.com>
	<47D9B1CF.30801@t-online.de>
	<ca0f59980803132233l5d9f6b8em96e911bd7bca67b3@mail.gmail.com>
	<1205515683.2321.18.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] cdrom access patch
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
X-List-Received-Date: Fri, 14 Mar 2008 19:58:54 -0000

On Sat, Mar 15, 2008 at 1:28 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Fri, 2008-03-14 at 13:33 +0800, Bean wrote:
>
>  > thanks a lot for your testing. if nobody objects, i would like to
>  > commit it soon.
>
>  It would be great if you posted the ChangeLog entry and explained the
>  reason for the patch.  I checked the thread, but I don't see it.

Sorry, forget about the log, here is it:

2008-03-15  Bean  <bean123ch@gmail.com>

	* disk/i386/pc/biosdisk.c (cd_start): Removed.
	(cd_count): Removed.
	(grub_biosdisk_get_drive): Use (hdN) for both disk and cdrom.
	(grub_biosdisk_call_hook): Likewise.
	(grub_biosdisk_iterate): Detect cdrom device.
	(grub_biosdisk_open): Use grub_biosdisk_get_cdinfo_int13_extensions
	to detect cdrom.
	(GRUB_MOD_INIT): Don't scan cdrom device.

	* include/grub/i386/pc/biosdisk.h (GRUB_BIOSDISK_MACHINE_CDROM_START):
	Changed to 0x9f.
	(GRUB_BIOSDISK_CDTYPE_NO_EMUL): New macro.
	(GRUB_BIOSDISK_CDTYPE_1_2_M): Likewise.
	(GRUB_BIOSDISK_CDTYPE_1_44_M): Likewise.
	(GRUB_BIOSDISK_CDTYPE_2_88_M): Likewise.
	(GRUB_BIOSDISK_CDTYPE_HARDDISK): Likewise.
	(GRUB_BIOSDISK_CDTYPE_MASK): Likewise.
	(grub_biosdisk_cdrp): New structure.
	(grub_biosdisk_get_cdinfo_int13_extensions): New function.

	* include/grub/i386/pc/kernel.h (grub_boot_drive): Export this variable.

	* kern/i386/pc/init.c (make_install_device): Use (hdN) for both disk
	and cdrom.

	* kern/i386/pc/startup.S (grub_biosdisk_get_cdinfo_int13_extensions):
	New function.

>  Is it just going to affect access to the CD in the "no emulation" mode?
>  Or maybe you are trying to make CD-ROM accessible if booting from the
>  hard drive or another medium?

Yes, it only have effect when booting from "no emulation" CD. In fact,
most bios doesn't export
int 13 function if you boot from hard drive.

>  What is the problem you are trying to solve?  And what's wrong with the
>  (cd0) name?  I think it's more descriptive, and I don't care much if
>  some other device like LS-120 is going to get such name.
>

it's just that we need to map bios drive number to device name in
init.c, and create the device in biosdisk.c. In init.c, we can only
use heuristic to decide whether or not the boot device is cdrom. while
in biosdisk.c, the detection is more accurate, and it's not necessary
the same as init.c. If we force them to be the same, some cdrom drive
would appear as (cd0), some would be (hdN), the result is
inconsistent.

>  As for passing the boot driver data to multiboot kernels, I don't think
>  it's useful to pass data about emulated drives.  Besides, it should be
>  easy to keep the BIOS number in memory for every drive, even if it's
>  called (cd0).
>

Actually, many cdboot loaders need to know about the bios drive number
of emulation cdrom. such as isolinux, setupldr.bin, etc. grub2 may
support these loaders one day. in such situation, the easiest way to
pass it around is to code it in the device name. if we keep it in
biosdisk, then those loaders would need to depend on biosdisk
explicitly.

Also, the name (cd0) is a little misleading, even if there is more
than one cdrom, bios would only export the boot one. so there won't be
a (cd1).

>  Compare how Linux is changing from naming CD-ROMs by the bus location
>  (/dev/hdc, /dev/hdd) to naming by functionality with sequential numbers
>  (/dev/scd0, /dev/scd1).  Things like bus location should be transparent
>  to the user.
>
>  Better yet, all partitions should be identified by a unique ID, which is
>  what serious distros should be doing.  Still, (cd0) is more reliable and
>  descriptive than (hd96) for casual use.
>

When booting from cdrom, the root would be set properly, so users may
never need to know about the name of root device. It's only relevant
when they enter the commands manually.

-- 
Bean


