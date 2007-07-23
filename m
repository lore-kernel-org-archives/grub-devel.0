Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICyUK-0005Y0-Ef
	for mharc-grub-devel@gnu.org; Mon, 23 Jul 2007 10:02:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICyUJ-0005Xm-9j
	for grub-devel@gnu.org; Mon, 23 Jul 2007 10:02:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICyUI-0005Xa-KI
	for grub-devel@gnu.org; Mon, 23 Jul 2007 10:02:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICyUI-0005XW-Gh
	for grub-devel@gnu.org; Mon, 23 Jul 2007 10:02:14 -0400
Received: from smtp-out4.libero.it ([212.52.84.46])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <whites11@inwind.it>) id 1ICyUH-0004fn-QR
	for grub-devel@gnu.org; Mon, 23 Jul 2007 10:02:14 -0400
Received: from localhost (172.31.0.47) by smtp-out4.libero.it (7.3.120)
	id 4688F350020071BA for grub-devel@gnu.org;
	Mon, 23 Jul 2007 16:02:11 +0200
X-Scanned: with antispam and antivirus automated system at libero.it
Received: from smtp-out3.libero.it ([172.31.0.39])
	by localhost (asav-out6.libero.it [192.168.32.34]) (amavisd-new,
	port 10024) with ESMTP id YNQob+K+6INO for <grub-devel@gnu.org>;
	Mon, 23 Jul 2007 16:02:11 +0200 (CEST)
Received: from outrelay08.libero.it (192.168.32.103) by smtp-out3.libero.it
	(7.3.120) id 4611FDB6083D89FC for grub-devel@gnu.org;
	Mon, 23 Jul 2007 16:02:11 +0200
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AgAAAD5RpEbAqBA3/2dsb2JhbAAN
Received: from unknown (HELO libero.it) ([192.168.16.55])
	by outrelay08.libero.it with ESMTP; 23 Jul 2007 16:02:10 +0200
Date: Mon, 23 Jul 2007 16:02:10 +0200
Message-Id: <JLMXNM$DFEB6C036BD038EF9A61DB2967428865@libero.it>
MIME-Version: 1.0
X-Sensitivity: 3
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
From: "whites11\@inwind\.it" <whites11@inwind.it>
To: "grub-devel" <grub-devel@gnu.org>
X-XaM3-API-Version: 4.3 (R1) (B3pl19)
X-SenderIP: 83.187.242.13
X-detected-kernel: Linux 2.4-2.6
Subject: Re: Acer arcade instantOn and grub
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
X-List-Received-Date: Mon, 23 Jul 2007 14:02:15 -0000

"whites11\@inwind\.it" <whites11@inwind.it> writes:

Hi,

> i have a nice question for you :)
> in many acer laptops there is a second poweron button which is called "=
arcade button".
> this is a normal power on button, as you can see:
>
> # more /proc/bus/input/devices
> I: Bus=3D0019 Vendor=3D0000 Product=3D0002 Version=3D0000
> N: Name=3D"Power Button (FF)"
> P: Phys=3Dbutton_power/button/input0
> S: Sysfs=3D/class/input/input0
> U: Uniq=3D
> H: Handlers=3Dkbd event0
> B: EV=3D3
> B: KEY=3D100000 0 0 0
>
> ...
>
> I: Bus=3D0019 Vendor=3D0000 Product=3D0001 Version=3D0000
> N: Name=3D"Power Button (CM)"
> P: Phys=3DPNP0C0C/button/input0
> S: Sysfs=3D/class/input/input2
> U: Uniq=3D
> H: Handlers=3Dkbd event2
> B: EV=3D3
> B: KEY=3D100000 0 0 0
>
> when laptop is new (read "when you haven't overridden window's bootload=
er"), pressing the normal power on button causes a normal boot sequence, =
but pressing the arcade button causes a different boot sequence.
>
> i don't really want to restore windows boot loader, so: is there a way =
to replicate this job with grub or grub2?
>
> for any further info please ask.

Is this information stored somehow?  So how can the bootloader
determine what is done?  In that case you can use scripting in GRUB 2
to make use of this information.  It can't be done yet, but surely
GRUB 2 can be modified to use this.

--
Marco

thanks for you answer, marco

follows a more deep description of the system

the original system uses a modified grub 0.93 chainloaded by ntldr.
the modifications of grub are released, but i can't replicate them on gru=
b 0.97.

in short, in stage2 is addedd a function called console_getshift() which =
is this (following lines added in stage2/asm.S) :

/* 2004-12-01 CyberLink Corp. <http://www.gocyberlink.com> */ 
/*
 * int console_getshift (void)
 * BIOS call "INT 16H Function 02H" to shift flags from keyboard
 *	Call with	%ah =3D 0x2
 *	Return:		%ah =3D destroyed by many BIOSes
 *			%al =3D shift flags
 */

ENTRY(console_getshift)
	push	%ebp

	call	EXT_C(prot_to_real)
	.code16

	movb	$0x2, %ah
	int	$0x16

	movb	%al, %dl		/* real_to_prot uses %eax */
	
	DATA32	call	EXT_C(real_to_prot)
	.code32

	movb	%dl, %al
	and	$0xf, %eax

	pop	%ebp
	ret

then, a few references are added in other files:

stage2/term.h :

#ifndef STAGE1_5
/* 2004-12-01 CyberLink Corp. <http://www.gocyberlink.com> */
int console_getshift (void);


stage2/stage2.c :
   /* If SHOW_MENU is false, don't display the menu until ESC is pressed.=
  */
   if (! show_menu)
     {
/* 2004-12-01 CyberLink Corp. <http://www.gocyberlink.com> */
#ifndef GRUB_UTIL
        if(console_getshift() & 0x3)
            ++entryno;
#endif
        goto boot_entry;


stage2/asm.S : 

while compiling grub 0.97 with these patches added, there are no problems=
, but it seems that GRUB_UTIL is always defined, so the new code is never=
 compiled.
trying to remove the ifndef directive, compilation fails with a "no conso=
le_getshift() defined" error.

can anybody help me with this?

=0A=0A=0A------------------------------------------------------=0ALeggi G=
RATIS le tue mail con il telefonino i-mode=99 di Wind=0Ahttp://i-mode.win=
d.it/=0A


