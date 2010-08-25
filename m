Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oo9j4-0000h8-PN
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2010 02:44:46 -0400
Received: from [140.186.70.92] (port=48360 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oo9j0-0000gT-PY
	for grub-devel@gnu.org; Wed, 25 Aug 2010 02:44:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Oo9iz-0006V4-3M
	for grub-devel@gnu.org; Wed, 25 Aug 2010 02:44:42 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:48882)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Oo9iy-0006Uq-VO
	for grub-devel@gnu.org; Wed, 25 Aug 2010 02:44:41 -0400
Received: by wyb36 with SMTP id 36so336352wyb.0
	for <grub-devel@gnu.org>; Tue, 24 Aug 2010 23:44:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=U3aqN1VUqu0mPN65FsMN5WHSwligI8Uv6tJrBliqW38=;
	b=OKZjmjQ8CjfoFAz76JxbBLvJQZHgatetpuchW+EwbgCQXMzx1qSU7ZQ014iW7KydGl
	JI9s4O3ak/7ZqAKYpdE5wNyDbjRz24sul+r07dEapusCkYYtZVuRQNRtdRS2eZSdEfeX
	t/9GlpRfi8v2G4YHdp+qEoSNXJyQG7Hyhacxs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=fuVZgoYK5mCMeFIWpbySo+larcNaLFb7vv/z/rD14Owt8Toir4XBwo6b2G+oXAjiIo
	wC0tsWYvp2pxkkvAWaLzEgrZtfD04Dd58dnhZSthbwW+Op89sgNgsP2Sr5xlcWGvcyXJ
	Vzla8JGzakG9SkLvynFB0zpM2cuVIV4o6IJs4=
Received: by 10.227.129.149 with SMTP id o21mr6926415wbs.176.1282718679171;
	Tue, 24 Aug 2010 23:44:39 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Tue, 24 Aug 2010 23:44:19 -0700 (PDT)
In-Reply-To: <4C747249.4080205@gmail.com>
References: <AANLkTin=6G8xiibdnUR9XzZH_v7Pv1p5ADKiUK33zL_m@mail.gmail.com>
	<4C747249.4080205@gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Wed, 25 Aug 2010 12:14:19 +0530
Message-ID: <AANLkTi=ojV6b2ed6_CGvHaCbQrkaz9DR2Kc=J38Wgbzc@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Completely disable graphics support in grub2 x86_64-efi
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
X-List-Received-Date: Wed, 25 Aug 2010 06:44:44 -0000

2010/8/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 08/24/2010 04:11 PM, KESHAV P.R. wrote:
>> I am getting these errors when grub.efi is started but before the menu
>> comes up :-
>>
>>
>> error: no such device found
>> (3 times)
>> error: no suitable mode found
>> error: no video mode activated
>>
>>
>> using this config :-
>>
>>
>> insmod efi_gop
>> insmod efi_uga
>> insmod font
>>
>>
> Did you try keeping just efi_uga? This is what was previously hardcoded

efi_uga has no effect. efi_gop shows proper menu colors but no
background image and no kernel boot messages while booting.

>> if loadfont ${prefix}/unifont.pf2
>> then
>> =C2=A0 =C2=A0insmod gfxterm
>> =C2=A0 =C2=A0set gfxmode=3D"1280x800x32,1024x768x32,800x600x32,640x480x3=
2,1280x800,1024x768,800x600,640x480"
>>
> Have you tried gfxmode=3D"auto" ?

no video mode activated error still comes. No change.

I talked to Tianocore guys about this and they told me that EDK1 DUET
(based on UEFI 2.1) does not include BiosVideo support. EDK2 DuetPkg
supports it and I tested DuetPkg X64 (UEFI 2.3) and the background
image came up properly and the kernel boot messages were displayed.
For people who are using old UEIF firmware (based on EDK1) are out of
luck. How come the bzr main trunk's grub.efi shows boot messages even
with the old firmware?

>
>> =C2=A0 =C2=A0set gfxpayload=3Dkeep
>> =C2=A0 =C2=A0terminal_output gfxterm
>>
>> =C2=A0 =C2=A0set color_normal=3Dlight-blue/black
>> =C2=A0 =C2=A0set color_highlight=3Dlight-cyan/blue
>>
>> =C2=A0 =C2=A0insmod png
>> =C2=A0 =C2=A0background_image ${prefix}/archlinux.png
>> fi
>>
>> insmod part_gpt
>> insmod fat
>> insmod ext2
>>
>> set timeout=3D5
>> set default=3D0
>>
>> search --file --set=3Darch64 --no-floppy /vmlinuz26
>>
>> set _kernel_flags=3D"nomodeset add_efi_memmap"
>> set _rootfstype=3D"ext4"
>>
>> menuentry "Arch Linux 2.6.35.3-ARCH" {
>> linux (${arch64})/vmlinuz26
>> root=3D/dev/disk/by-uuid/0cc6e472-7f98-42ff-b7f3-309b641377ad
>> rootfstype=3D${_rootfstype} ro ${_kernel_flags}
>> initrd (${arch64})/kernel26.img
>> }
>>
>> menuentry =C2=A0"Arch Linux 2.6.35.3-ARCH Fallback" {
>> linux (${arch64})/vmlinuz26
>> root=3D/dev/disk/by-uuid/0cc6e472-7f98-42ff-b7f3-309b641377ad
>> rootfstype=3D${_rootfstype} ro ${_kernel_flags}
>> initrd (${arch64})/kernel26-fallback.img
>> }
>>
>>
>> The menu colors come up properly but no background image is shown.
>> While booting no kernel boot messages are displayed.
>>
>> Without the gfx related lines (config file starting from "insmod part_gp=
t" ),
>>
>> (before menu)
>> error: no such device found
>> (3 times)
>>
>> (while booting)
>> error: no suitable mode found
>> Booting however
>>
>> No menu color change and no kernel boot messages. I am using 64-bit
>> UEFI 2.1 firmware (Tianocore EDK1 DUET UEFI64). How do I resolve this?
>> I want to see the kernel boot messages and be able to boot into
>> terminal (runlevel or init 3), not particular about grub2 menu colors
>> or background image. Thanks in advance.
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

