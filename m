Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSBf4-0007Hs-Qf
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 11:17:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSBf3-0007Gw-Fp
	for grub-devel@gnu.org; Sat, 18 Jul 2009 11:17:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSBey-0007F2-11
	for grub-devel@gnu.org; Sat, 18 Jul 2009 11:17:16 -0400
Received: from [199.232.76.173] (port=54108 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSBex-0007Ez-Mz
	for grub-devel@gnu.org; Sat, 18 Jul 2009 11:17:11 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:58149)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSBex-0003yg-5p
	for grub-devel@gnu.org; Sat, 18 Jul 2009 11:17:11 -0400
Received: by mail-bw0-f219.google.com with SMTP id 19so1507389bwz.42
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 08:17:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Lnn4a3cyO2TS99mfEhX9KQp/etRXFUZsUTO7lCVnaOg=;
	b=cEVcmCtP9DbK2zosJZXKLx+XVkmvDkWUbe0cKZrl+mR7vFXNiULKxdS9IyICSyI+JD
	2WKXogdm+VNl2KwE3+K1ZjAeA/2qlEA8H9bOCnd86dqPstKZgLuW/Qs+5kEoSDu/M+Ry
	6fpTJ+9TpU3clZSsC2IAYtieYUo8eehq1jXus=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=YPvRARnfdWpp4jbhEP15wCCfBJjtNHpxfk/AwDYeAAd1NeMjQxxk4iVfi7prz4FGLG
	jt//30lLxOh/cc/sUfTeaXxmbEBYKLLdUo2w4+ZGxCeSN7ylGc5HR+N3wEmPOPNXZSQ6
	8ZR+Ak91ZIZ+INmb7LH9seMh1g8qvwxmYaXjk=
MIME-Version: 1.0
Received: by 10.204.124.7 with SMTP id s7mr2089330bkr.189.1247930230775; Sat, 
	18 Jul 2009 08:17:10 -0700 (PDT)
In-Reply-To: <20090716034715.29978.53910.stgit@ct.roinet.com>
References: <20090716034703.29978.94862.stgit@ct.roinet.com>
	<20090716034715.29978.53910.stgit@ct.roinet.com>
Date: Sat, 18 Jul 2009 17:17:10 +0200
Message-ID: <d7ead6de0907180817m4f36e2c3oafb3f420f5c4f1b8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] RFT: Remove ABS macro from boot/i386/pc/boot.S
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
X-List-Received-Date: Sat, 18 Jul 2009 15:17:17 -0000

On Thu, Jul 16, 2009 at 5:47 AM, Pavel Roskin<proski@gnu.org> wrote:
> ChangeLog:
>
> =A0 =A0 =A0 =A0* boot/i386/pc/boot.S: Remove ABS macro, it's useless now.
Could you wait before committing this patch? I'm currently making
grub2 compiling with gcc 2.95 supplied as a possibility (another one
is gcc 4.x) with haiku. The fixes are mostly also fixes for bad style.
Once I've finished I'll test this patch with gcc 2.95 to see if it
generates any problem with old systems
> ---
> =A0boot/i386/pc/boot.S | =A0 23 +++++++++--------------
> =A01 files changed, 9 insertions(+), 14 deletions(-)
>
> diff --git a/boot/i386/pc/boot.S b/boot/i386/pc/boot.S
> index 8a8f6c7..77319a7 100644
> --- a/boot/i386/pc/boot.S
> +++ b/boot/i386/pc/boot.S
> @@ -24,13 +24,8 @@
> =A0* =A0defines for the code go here
> =A0*/
>
> - =A0 =A0 =A0 /* Absolute addresses
> - =A0 =A0 =A0 =A0 =A0This makes the assembler generate the address withou=
t support
> - =A0 =A0 =A0 =A0 =A0from the linker. (ELF can't relocate 16-bit addresse=
s!) */
> -#define ABS(x) (x-_start+0x7c00)
> -
> =A0 =A0 =A0 =A0/* Print message string */
> -#define MSG(x) movw $ABS(x), %si; call L_message
> +#define MSG(x) movw $x, %si; call L_message
>
> =A0 =A0 =A0 =A0.file =A0 "boot.S"
>
> @@ -125,7 +120,7 @@ boot_drive_check:
> =A0 =A0 =A0 =A0 * ljmp to the next instruction because some bogus BIOSes
> =A0 =A0 =A0 =A0 * jump to 07C0:0000 instead of 0000:7C00.
> =A0 =A0 =A0 =A0 */
> - =A0 =A0 =A0 ljmp =A0 =A0$0, $ABS(real_start)
> + =A0 =A0 =A0 ljmp =A0 =A0$0, $real_start
>
> =A0real_start:
>
> @@ -142,7 +137,7 @@ real_start:
> =A0 =A0 =A0 =A0/*
> =A0 =A0 =A0 =A0 * =A0Check if we have a forced disk reference here
> =A0 =A0 =A0 =A0 */
> - =A0 =A0 =A0 movb =A0 ABS(boot_drive), %al
> + =A0 =A0 =A0 movb =A0 boot_drive, %al
> =A0 =A0 =A0 =A0cmpb =A0 =A0$0xff, %al
> =A0 =A0 =A0 =A0je =A0 =A0 =A01f
> =A0 =A0 =A0 =A0movb =A0 =A0%al, %dl
> @@ -154,7 +149,7 @@ real_start:
> =A0 =A0 =A0 =A0MSG(notification_string)
>
> =A0 =A0 =A0 =A0/* set %si to the disk address packet */
> - =A0 =A0 =A0 movw =A0 =A0$ABS(disk_address_packet), %si
> + =A0 =A0 =A0 movw =A0 =A0$disk_address_packet, %si
>
> =A0 =A0 =A0 =A0/* do not probe LBA if the drive is a floppy */
> =A0 =A0 =A0 =A0testb =A0 $GRUB_BOOT_MACHINE_BIOS_HD_FLAG, %dl
> @@ -195,9 +190,9 @@ lba_mode:
> =A0 =A0 =A0 =A0movw =A0 =A0$0x0010, (%si)
>
> =A0 =A0 =A0 =A0/* the absolute address */
> - =A0 =A0 =A0 movl =A0 =A0ABS(kernel_sector), %ebx
> + =A0 =A0 =A0 movl =A0 =A0kernel_sector, %ebx
> =A0 =A0 =A0 =A0movl =A0 =A0%ebx, 8(%si)
> - =A0 =A0 =A0 movl =A0 =A0ABS(kernel_sector + 4), %ebx
> + =A0 =A0 =A0 movl =A0 =A0kernel_sector + 4, %ebx
> =A0 =A0 =A0 =A0movl =A0 =A0%ebx, 12(%si)
>
> =A0 =A0 =A0 =A0/* the segment of buffer address */
> @@ -265,13 +260,13 @@ L_final_init:
>
> =A0setup_sectors:
> =A0 =A0 =A0 =A0/* load logical sector start (top half) */
> - =A0 =A0 =A0 movl =A0 =A0ABS(kernel_sector + 4), %eax
> + =A0 =A0 =A0 movl =A0 =A0kernel_sector + 4, %eax
>
> =A0 =A0 =A0 =A0orl =A0 =A0 %eax, %eax
> =A0 =A0 =A0 =A0jnz =A0 =A0 L_geometry_error
>
> =A0 =A0 =A0 =A0/* load logical sector start (bottom half) */
> - =A0 =A0 =A0 movl =A0 =A0ABS(kernel_sector), %eax
> + =A0 =A0 =A0 movl =A0 =A0kernel_sector, %eax
>
> =A0 =A0 =A0 =A0/* zero %edx */
> =A0 =A0 =A0 =A0xorl =A0 =A0%edx, %edx
> @@ -442,7 +437,7 @@ L_floppy_probe:
> =A0* =A0Perform floppy probe.
> =A0*/
>
> - =A0 =A0 =A0 movw =A0 =A0$ABS(probe_values-1), %si
> + =A0 =A0 =A0 movw =A0 =A0$probe_values - 1, %si
>
> =A0L_probe_loop:
> =A0 =A0 =A0 =A0/* reset floppy controller INT 13h AH=3D0 */
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


