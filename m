Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98254C35FE7
	for <grub-devel@archiver.kernel.org>; Sun, 15 Sep 2024 12:12:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1spo6A-0006g7-Rp; Sun, 15 Sep 2024 08:11:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1spo69-0006fw-9D
 for grub-devel@gnu.org; Sun, 15 Sep 2024 08:11:25 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1spo66-0007dN-5E
 for grub-devel@gnu.org; Sun, 15 Sep 2024 08:11:25 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2f759688444so30568401fa.1
 for <grub-devel@gnu.org>; Sun, 15 Sep 2024 05:11:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726402279; x=1727007079; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=bYNp/PpSTcEcVj1wvWvveXg8oR/zgM66Tplkk7s9mx8=;
 b=idY0+P3Uf9NrAEaXKyWJDHwWAV5bZ2DGjEtIpLMxJ0EuZ13M++LRBhybM3noAkFIKg
 LrrYtC6pFUxidYFoS/H0nSrhXcho9SQkFENBg7+tQZvM9aTIq3EtMkjtyZFqJvw9RNG/
 Fn8JVETxb966yiWUjBRle/AyhrvmSKOiKwmcSZr3N6DVcA3hr7z0YH9wnyHaOKfWn52/
 9K3lAiZbhM48Q8SbFnO66q4KESzw+3+L6Cj1Hv59enD4W0CPzME0qO/imnVNANsNITi5
 B18/UW1vndbL/aKwMh4JXPjBB1nCLDSZUC44VvwDVLjlxNvXy+crdGJAOqNnbV6AT0b+
 SDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726402279; x=1727007079;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=bYNp/PpSTcEcVj1wvWvveXg8oR/zgM66Tplkk7s9mx8=;
 b=ot9Ej5gQf2f4UUkhoC4ChNu7FAGS5OtfR/I6BUZ5qskveOcto4lKNZGB5t6FY0oVwm
 Mjy8EkFdB+KQ1w9f0ilrV9uTzlAFuLI6w2NxLfdvnlg32uqnnLQQOKkKVOdBLigBZF2+
 jROXnoiZXvcicjHJ29CKHP/5a8wxwxME7qE6jZ98mk5KxYUC3B/1ChYlkbjf/f7ixSPi
 SstUQ3LpvfHf6qoS9K8hIzB801CjbSXrUC8wfhTVfCwktumq3gDkMwhDCgyvrM6U9Klv
 hFnckaGtUJYxuaObVzQdmyIAL7SVUbc2I4WjVuL5C/BYVxNHudQb6+mKqB7GgbNbx+Lb
 HW1Q==
X-Gm-Message-State: AOJu0Yw5uab2uw2edJtSVmhuLVBKAhflf1ELCB9Z2MV0iFCM0KSwIR2s
 FPLQC5ST5qnZZ2+GGsCvi608YIfAd9qcpkTAO213gF7YiFbgEycr7s+BIk68Vqxj5QdufUcikUY
 3aXSTlWKwH9j8b/ENSCeNBYn2uEY3qQLW
X-Google-Smtp-Source: AGHT+IEGiWc5vOgNU0wCblEdd6i2zxq7UGpuxWZomASHfkiYUpaBWzKK0d3FLkh/WVzUK5aUVGCNbAGTe+L0UcT4Jl4=
X-Received: by 2002:a2e:4e11:0:b0:2f4:f255:4fc1 with SMTP id
 38308e7fff4ca-2f787dc059fmr48324071fa.11.1726402278444; Sun, 15 Sep 2024
 05:11:18 -0700 (PDT)
MIME-Version: 1.0
References: <cedbd281-16f5-433d-d80d-c98e5895f781@gmail.com>
In-Reply-To: <cedbd281-16f5-433d-d80d-c98e5895f781@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 15 Sep 2024 15:11:08 +0300
Message-ID: <CAEaD8JPQwq_aNHrKkzvyU6C2qjC5dQwOg+5ch48mWyvypb4Mew@mail.gmail.com>
Subject: Re: How does Grub find itself being booted from UEFI CD ElTorito
 image ?
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1001288117557248368=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1001288117557248368==
Content-Type: multipart/alternative; boundary="0000000000008bd6d40622275ace"

--0000000000008bd6d40622275ace
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The code for auto detect of root device on EFI is
https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi/init.c#n=
130
. It will have no problem detecting right device even if there are similar
devices. The only case I know of, where it's unreliable is if partition
module for partition in question is missing but the disk is always detected
correctly unless firmware lies or we have a crazy bug.

Le dim. 15 sept. 2024, 14:07, adrian15sgd <adrian15sgd@gmail.com> a =C3=A9c=
rit :

> I actually have an specific question for Grub developers / maintainers /
> contributors so if you are one of them you can skip to: (2) .
>
> 1) INTRODUCTION
>
> 1.1) I am working on liveid ( https://github.com/rescatux/liveid ), this
> is sort of an earmark for live cds.
> I am currently trying to push some changes onto the live-build and
> live-boot packages from Debian GNU/Linux distribution.
>
> I was quite convinced I knew how Grub booted from a Debian's ElTorito
> image bundled into a Debian Live CD but as it turns out I was wrong.
>
>
> 1.2) The current way this is implemented from a Debian point of view
> (based on GRUB 2.06) can be described in two steps.
> 1.2.1) The first step is creating a gcdx64.efi file that has an embedded
> memdisk with a custom grub.cfg.
>
> So... the gcdx64.efi image is created thanks to a custom Debian script
> named `build-efi-images` .
>
> A memdisk image is being created first:
> (
>
> https://salsa.debian.org/grub-team/grub/-/blob/c5fc69927aefefb713d43a3753=
a7e7062c20ffa9/debian/build-efi-images#L57-76
> )
> and then it's being used on the final gcdx64.efi file:
> (
>
> https://salsa.debian.org/grub-team/grub/-/blob/c5fc69927aefefb713d43a3753=
a7e7062c20ffa9/debian/build-efi-images#L217-227
> )
> .
>
> Please note that the embedded grub.cfg contents are:
> ```
> if [ -z "\$prefix" -o ! -e "\$prefix" ]; then
>      if ! search --file --set=3Droot /.disk/info; then
>          search --file --set=3Droot /.disk/mini-info
>      fi
>      set prefix=3D(\$root)/boot/grub
> fi
> if [ -e \$prefix/$platform/grub.cfg ]; then
>      source \$prefix/$platform/grub.cfg
> elif [ -e \$prefix/grub.cfg ]; then
>      source \$prefix/grub.cfg
> else
>      source \$cmdpath/grub.cfg
> fi
> ```
> .
>
> So, as you can see it tries to find the kernel and initrd thanks to info
> and mini-info files.
>
> 1.2.2) The second step is that the Debian live cd is going to have an
> ElTorito image inside of it ( boot/grub/efi.img ) which it's essentially
> a FAT partition.
> You can find the specific code for that creation on:
>
> https://salsa.debian.org/live-team/live-build/-/blob/ccf1f49bb9d185b2bb42=
6ae1d4e84f4c4e4547ff/scripts/build/binary_grub-efi#L287-296
>
> Basically a FAT partition image is created reusing some SecureBoot
> signed EFI images (if available, otherwise you would be using non-signed
> EFI images).
> In the end what the FAT partition image contents are is somewhat similar
> to:
>
> ```
> EFI
> EFI/boot
> EFI/boot/bootx64.efi
> EFI/boot/grubx64.efi
> boot
> boot/grub
> boot/grub/grub.cfg
> ```
>
> The grubx64.efi file that you see above is actually a copy of the
> gcdx64.efi file created above in (1.2.1).
>
> 1.3) How does Debian image boot thanks to this ElTorito image from an
> UEFI CD boot?
>
> UEFI firmware reads whatever defines ElTorito image and finds the
> contents of boot/grub/efi.img .
> UEFI firmware only loads into memory EFI/boot/bootx64.efi on the
> ElTorito image.
> This is usually shim which will boot onto grub.
> But let's suppose that this is grub itself for the sake of simplicity.
>
> When EFI/boot/grubx64.efi ( which it's actually a copy of gcdx64.efi )
> is loaded into RAM as it has an embedded memdisk, its prefix gets set to
> the memdisk image and then the snippet mentioned above that searches for
> `/.disk/info` and `/.disk/mini-info` files is run.
>
> Please note that whatever `boot/grub/grub.cfg` file was inside of the
> ElTorito image gets **ignored**.
> Also please note that we are not reading information about the CD unless
> the CD has such files and it is found first in the Grub devices search.
> In other words if you have a `/.disk/info` file in your internal hard
> disk or another device this might get messed up.
>
> So, usually what happens is that the `/.disk/info` is found on the (cd0)
> device and then everything boots correctly.
>
> 1.4) Building a barebones ElTorito image.
>
> So I have modified both Debian live-build's package and Debian grub
> `build-efi-images` script.
>
> 1.4.1) From the point of view of ElTorito image you only get:
>
> ```
> EFI
> EFI/boot
> EFI/boot/bootx64.efi
> ```
>
> with the modified `gcdx64.efi` contents.
>
> 1.4.2) And what about `gcdx64.efi`, well, it's no longer created with a
> embedded memdisk so it just boots and that's it.
>
> 1.4.3) My only test suggests that somehow Grub knows that its root is
> `(cd0)` and prefix is changed onto the usual `(cd0)/boot/grub` .
>
> So that's very great because you can run the `/boot/grub/grub.cfg` file
> in the cdrom. That's what we all wanted all of the way down.
>
> 2) If I build a grub image with cdrom modules without any embedded
> memdisk and I use it inside of an ElTorito image and I boot from an UEFI
> firmware CD... Grub knows how to autodetect itself from RAM and finds
> (cd0).
>
> QUESTION: Can you please point me to the Grub source code where that
> autodetection is coded?
>
> I want to make sure this autodetection won't fail detecting another
> quite similar cd (cd0) instead of (cd1) if booted from (cd1).
>
> ElTorito image which it's usually found in `boot/grub/efi.img` would
> have had:
>
> ```
> EFI
> EFI/boot
> EFI/boot/bootx64.efi
> ```
> contents.
>
> That bootx64.efi is a grub image created thanks to this command ( Yes,
> it's actually a copy of gcdx64.efi ):
> ```
> "obj/grub-pc/grub-mkimage"     -O "x86_64-efi"     -o
> "obj/monolithic/grub-efi-amd64/gcdx64.efi"     -d
> "obj/grub-efi-amd64/grub-core"     -p /boot/grub     --sbat
> "/tmp/tmp.OGhv28NUZq/sbat.debian.csv" all_video boot btrfs cat chain
> configfile echo efifwsetup efinet ext2 fat font f2fs gettext gfxmenu
> gfxterm gfxterm_background gzio halt help hfsplus iso9660 jfs jpeg
> keystatus loadenv loopback linux ls lsefi lsefimmap lsefisystab lssal
> memdisk minicmd normal ntfs part_apple part_msdos part_gpt
> password_pbkdf2 png probe reboot regexp search search_fs_uuid
> search_fs_file search_label serial sleep smbios squash4 test true video
> xfs zfs zfscrypt zfsinfo cpuid linuxefi play tpm
> ```
> .
>
> 3) QUESTION: Do you know if Grub could autodetect its device if a
> regular grubx64.efi image is being loaded from 'Boot from file' UEFI
> option?
> Or are we supposed to add an embedded memdisk with an embedded grub.cfg
> that helps the image find the rest of it? (This is for a live cd finding
> itself).
>
> Actually I think this is the reason why the current Debian
> implementation is done in that embedded way.
> If Grub manages to find itself consistently in a cd I'll send a pull
> request to Debian project about using this rediscovered method of using
> Grub for cds.
>
> adrian15
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000008bd6d40622275ace
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">The code for auto detect of root device on EFI is=C2=A0<a=
 href=3D"https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi=
/init.c#n130">https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/ker=
n/efi/init.c#n130</a> . It will have no problem detecting right device even=
 if there are similar devices. The only case I know of, where it&#39;s unre=
liable is if partition module for partition in question is missing but the =
disk is always detected correctly unless firmware lies or we have a crazy b=
ug.=C2=A0</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gma=
il_attr">Le dim. 15 sept. 2024, 14:07, adrian15sgd &lt;<a href=3D"mailto:ad=
rian15sgd@gmail.com">adrian15sgd@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br><=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">I actually have an specific question fo=
r Grub developers / maintainers / <br>
contributors so if you are one of them you can skip to: (2) .<br>
<br>
1) INTRODUCTION<br>
<br>
1.1) I am working on liveid ( <a href=3D"https://github.com/rescatux/liveid=
" rel=3D"noreferrer noreferrer" target=3D"_blank">https://github.com/rescat=
ux/liveid</a> ), this <br>
is sort of an earmark for live cds.<br>
I am currently trying to push some changes onto the live-build and <br>
live-boot packages from Debian GNU/Linux distribution.<br>
<br>
I was quite convinced I knew how Grub booted from a Debian&#39;s ElTorito <=
br>
image bundled into a Debian Live CD but as it turns out I was wrong.<br>
<br>
<br>
1.2) The current way this is implemented from a Debian point of view <br>
(based on GRUB 2.06) can be described in two steps.<br>
1.2.1) The first step is creating a gcdx64.efi file that has an embedded <b=
r>
memdisk with a custom grub.cfg.<br>
<br>
So... the gcdx64.efi image is created thanks to a custom Debian script <br>
named `build-efi-images` .<br>
<br>
A memdisk image is being created first:<br>
( <br>
<a href=3D"https://salsa.debian.org/grub-team/grub/-/blob/c5fc69927aefefb71=
3d43a3753a7e7062c20ffa9/debian/build-efi-images#L57-76" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">https://salsa.debian.org/grub-team/grub/-/blob=
/c5fc69927aefefb713d43a3753a7e7062c20ffa9/debian/build-efi-images#L57-76</a=
> <br>
)<br>
and then it&#39;s being used on the final gcdx64.efi file:<br>
( <br>
<a href=3D"https://salsa.debian.org/grub-team/grub/-/blob/c5fc69927aefefb71=
3d43a3753a7e7062c20ffa9/debian/build-efi-images#L217-227" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">https://salsa.debian.org/grub-team/grub/-/bl=
ob/c5fc69927aefefb713d43a3753a7e7062c20ffa9/debian/build-efi-images#L217-22=
7</a> <br>
)<br>
.<br>
<br>
Please note that the embedded grub.cfg contents are:<br>
```<br>
if [ -z &quot;\$prefix&quot; -o ! -e &quot;\$prefix&quot; ]; then<br>
=C2=A0=C2=A0=C2=A0=C2=A0 if ! search --file --set=3Droot /.disk/info; then<=
br>
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 search --file --set=3Droot=
 /.disk/mini-info<br>
=C2=A0=C2=A0=C2=A0=C2=A0 fi<br>
=C2=A0=C2=A0=C2=A0=C2=A0 set prefix=3D(\$root)/boot/grub<br>
fi<br>
if [ -e \$prefix/$platform/grub.cfg ]; then<br>
=C2=A0=C2=A0=C2=A0=C2=A0 source \$prefix/$platform/grub.cfg<br>
elif [ -e \$prefix/grub.cfg ]; then<br>
=C2=A0=C2=A0=C2=A0=C2=A0 source \$prefix/grub.cfg<br>
else<br>
=C2=A0=C2=A0=C2=A0=C2=A0 source \$cmdpath/grub.cfg<br>
fi<br>
```<br>
.<br>
<br>
So, as you can see it tries to find the kernel and initrd thanks to info <b=
r>
and mini-info files.<br>
<br>
1.2.2) The second step is that the Debian live cd is going to have an <br>
ElTorito image inside of it ( boot/grub/efi.img ) which it&#39;s essentiall=
y <br>
a FAT partition.<br>
You can find the specific code for that creation on: <br>
<a href=3D"https://salsa.debian.org/live-team/live-build/-/blob/ccf1f49bb9d=
185b2bb426ae1d4e84f4c4e4547ff/scripts/build/binary_grub-efi#L287-296" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://salsa.debian.org/live-=
team/live-build/-/blob/ccf1f49bb9d185b2bb426ae1d4e84f4c4e4547ff/scripts/bui=
ld/binary_grub-efi#L287-296</a><br>
<br>
Basically a FAT partition image is created reusing some SecureBoot <br>
signed EFI images (if available, otherwise you would be using non-signed <b=
r>
EFI images).<br>
In the end what the FAT partition image contents are is somewhat similar to=
:<br>
<br>
```<br>
EFI<br>
EFI/boot<br>
EFI/boot/bootx64.efi<br>
EFI/boot/grubx64.efi<br>
boot<br>
boot/grub<br>
boot/grub/grub.cfg<br>
```<br>
<br>
The grubx64.efi file that you see above is actually a copy of the <br>
gcdx64.efi file created above in (1.2.1).<br>
<br>
1.3) How does Debian image boot thanks to this ElTorito image from an <br>
UEFI CD boot?<br>
<br>
UEFI firmware reads whatever defines ElTorito image and finds the <br>
contents of boot/grub/efi.img .<br>
UEFI firmware only loads into memory EFI/boot/bootx64.efi on the <br>
ElTorito image.<br>
This is usually shim which will boot onto grub.<br>
But let&#39;s suppose that this is grub itself for the sake of simplicity.<=
br>
<br>
When EFI/boot/grubx64.efi ( which it&#39;s actually a copy of gcdx64.efi ) =
<br>
is loaded into RAM as it has an embedded memdisk, its prefix gets set to <b=
r>
the memdisk image and then the snippet mentioned above that searches for <b=
r>
`/.disk/info` and `/.disk/mini-info` files is run.<br>
<br>
Please note that whatever `boot/grub/grub.cfg` file was inside of the <br>
ElTorito image gets **ignored**.<br>
Also please note that we are not reading information about the CD unless <b=
r>
the CD has such files and it is found first in the Grub devices search.<br>
In other words if you have a `/.disk/info` file in your internal hard <br>
disk or another device this might get messed up.<br>
<br>
So, usually what happens is that the `/.disk/info` is found on the (cd0) <b=
r>
device and then everything boots correctly.<br>
<br>
1.4) Building a barebones ElTorito image.<br>
<br>
So I have modified both Debian live-build&#39;s package and Debian grub <br=
>
`build-efi-images` script.<br>
<br>
1.4.1) From the point of view of ElTorito image you only get:<br>
<br>
```<br>
EFI<br>
EFI/boot<br>
EFI/boot/bootx64.efi<br>
```<br>
<br>
with the modified `gcdx64.efi` contents.<br>
<br>
1.4.2) And what about `gcdx64.efi`, well, it&#39;s no longer created with a=
 <br>
embedded memdisk so it just boots and that&#39;s it.<br>
<br>
1.4.3) My only test suggests that somehow Grub knows that its root is <br>
`(cd0)` and prefix is changed onto the usual `(cd0)/boot/grub` .<br>
<br>
So that&#39;s very great because you can run the `/boot/grub/grub.cfg` file=
 <br>
in the cdrom. That&#39;s what we all wanted all of the way down.<br>
<br>
2) If I build a grub image with cdrom modules without any embedded <br>
memdisk and I use it inside of an ElTorito image and I boot from an UEFI <b=
r>
firmware CD... Grub knows how to autodetect itself from RAM and finds (cd0)=
.<br>
<br>
QUESTION: Can you please point me to the Grub source code where that <br>
autodetection is coded?<br>
<br>
I want to make sure this autodetection won&#39;t fail detecting another <br=
>
quite similar cd (cd0) instead of (cd1) if booted from (cd1).<br>
<br>
ElTorito image which it&#39;s usually found in `boot/grub/efi.img` would <b=
r>
have had:<br>
<br>
```<br>
EFI<br>
EFI/boot<br>
EFI/boot/bootx64.efi<br>
```<br>
contents.<br>
<br>
That bootx64.efi is a grub image created thanks to this command ( Yes, <br>
it&#39;s actually a copy of gcdx64.efi ):<br>
```<br>
&quot;obj/grub-pc/grub-mkimage&quot;=C2=A0=C2=A0=C2=A0=C2=A0 -O &quot;x86_6=
4-efi&quot;=C2=A0=C2=A0=C2=A0=C2=A0 -o <br>
&quot;obj/monolithic/grub-efi-amd64/gcdx64.efi&quot;=C2=A0=C2=A0=C2=A0=C2=
=A0 -d <br>
&quot;obj/grub-efi-amd64/grub-core&quot;=C2=A0=C2=A0=C2=A0=C2=A0 -p /boot/g=
rub=C2=A0=C2=A0=C2=A0=C2=A0 --sbat <br>
&quot;/tmp/tmp.OGhv28NUZq/sbat.debian.csv&quot; all_video boot btrfs cat ch=
ain <br>
configfile echo efifwsetup efinet ext2 fat font f2fs gettext gfxmenu <br>
gfxterm gfxterm_background gzio halt help hfsplus iso9660 jfs jpeg <br>
keystatus loadenv loopback linux ls lsefi lsefimmap lsefisystab lssal <br>
memdisk minicmd normal ntfs part_apple part_msdos part_gpt <br>
password_pbkdf2 png probe reboot regexp search search_fs_uuid <br>
search_fs_file search_label serial sleep smbios squash4 test true video <br=
>
xfs zfs zfscrypt zfsinfo cpuid linuxefi play tpm<br>
```<br>
.<br>
<br>
3) QUESTION: Do you know if Grub could autodetect its device if a <br>
regular grubx64.efi image is being loaded from &#39;Boot from file&#39; UEF=
I option?<br>
Or are we supposed to add an embedded memdisk with an embedded grub.cfg <br=
>
that helps the image find the rest of it? (This is for a live cd finding <b=
r>
itself).<br>
<br>
Actually I think this is the reason why the current Debian <br>
implementation is done in that embedded way.<br>
If Grub manages to find itself consistently in a cd I&#39;ll send a pull <b=
r>
request to Debian project about using this rediscovered method of using <br=
>
Grub for cds.<br>
<br>
adrian15<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000008bd6d40622275ace--


--===============1001288117557248368==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1001288117557248368==--

