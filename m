Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dQvGc-0007vx-6T
	for mharc-grub-devel@gnu.org; Fri, 30 Jun 2017 08:43:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36597)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dQvGX-0007vJ-7l
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:43:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dQvGU-00078h-UP
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:43:17 -0400
Received: from mail-yw0-x234.google.com ([2607:f8b0:4002:c05::234]:35836)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dQvGU-00077J-N3
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:43:14 -0400
Received: by mail-yw0-x234.google.com with SMTP id j11so48574637ywa.2
	for <grub-devel@gnu.org>; Fri, 30 Jun 2017 05:43:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=VfyCt71wGGhDBKWWqpQM8AirRfgKlPmI8ARxMLJvfpk=;
	b=ReR+uuXGDlounjYN111SChTfop7T2pTKSIf9/oV+0p+F3jrrcP9cpi7BeB3s9reQvH
	gVIiDzUE10TKph0tXtj/esRC5igFF9kwq3GiJcr4HNH0QKmFyrTpDq0lZJXk6yBslmNq
	J9rxLZ4lUt/ZNVA87knOt4Za94/4RRE2p9BvEs7FvdnAvprvTZ/1lTOkM8toUkJUFbEz
	nMohN8+WM3bPhDRoqolHx24lma29wWmOZTWuDRDZNkpp3xNeQu+jnOvZYSTcJNqFShST
	TeQWHRkntftqsg2MZU8v2kmjHoE4IJD+dmEfhtdXufmZArXbhF9fTjKOlgje2KNUIwvV
	C4Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=VfyCt71wGGhDBKWWqpQM8AirRfgKlPmI8ARxMLJvfpk=;
	b=jKfkhjodJAufr2x+p4dm3lHnkphIKiTyT147hZkDv7VQvD8U32bh8mDVUyY8pusDSh
	H4fnc+K7fgzZ0KGO9ZzQpNkiyNSiphWe/DDFMKdagGJ466f1wClmhJdbhcIJg5EnXKp7
	f8Tsfs5hyIth7f9Y5H1AKnpEVVSNQaouPEcdtOYPvnw5ceRCZljlF44fA28NSjcdYws9
	q8tSOF1xp+yQ8LKl8C3bJzkhEDceR5M/rMPcYZF6ENmfwzPfwJ2jJxiIIUHZfzANwAFu
	axchakeKyzDRdSnHunAaeP9BYTEIBomjwlApVdo0UWZxmtRfLPtGt0pwyEQXIeT4WlZE
	+7Kg==
X-Gm-Message-State: AKS2vOyU8iG3Tyqgt+YZiEoKVuHToZa6fxscRgQwBGySoFWm8x68MoY6
	Kq3+FDinfISurlwmqz1BTn/fhbXrTNp2
X-Received: by 10.13.217.12 with SMTP id b12mr17116159ywe.105.1498826593680;
	Fri, 30 Jun 2017 05:43:13 -0700 (PDT)
MIME-Version: 1.0
References: <20170630123349.24if2itj43sw7wpr@riva.ucam.org>
In-Reply-To: <20170630123349.24if2itj43sw7wpr@riva.ucam.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 30 Jun 2017 12:43:02 +0000
Message-ID: <CAEaD8JPFj-CwM9MxVgqvBpdMw-_LxRr6v9KFH7fqUTmpq2y9_A@mail.gmail.com>
Subject: Re: [tuellmann@kit.edu: Bug#866603: grub-common: enabling
	metadata_csum_seed feature on ext4 renders system unbootable]
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: 866603-forwarded@bugs.debian.org,
	=?UTF-8?Q?Thorsten_T=C3=BCllmann?= <tuellmann@kit.edu>
Content-Type: multipart/alternative; boundary="001a114fd774b240aa05532cc244"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::234
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Jun 2017 12:43:20 -0000

--001a114fd774b240aa05532cc244
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 30 =D0=B8=D1=8E=D0=BD. 2017 =D0=B3., 14:38 Colin Watson <cjwa=
tson@debian.org>:

> Hi,
>
> Could we possibly just ignore this feature for GRUB?  For better or
> worse we don't implement metadata checksumming, and we're only doing
> read-only access, so I think it would be reasonably safe to ignore
> metadata_csum_seed since we wouldn't do anything with it anyway.

Is it incompat rather than ro_compat? If so, why?

>
> Thanks,
>
> --
> Colin Watson                                       [cjwatson@debian.org]
>
>
>
> ---------- Forwarded message ----------
> From: "Thorsten T=C3=BCllmann" <tuellmann@kit.edu>
> To: Debian Bug Tracking System <submit@bugs.debian.org>
> Cc:
> Bcc:
> Date: Fri, 30 Jun 2017 14:00:27 +0200
> Subject: Bug#866603: grub-common: enabling metadata_csum_seed feature on
> ext4 renders system unbootable
> Package: grub-common
> Version: 2.02-1
> Severity: important
>
> Dear Maintainer,
>
> enabling metadata_csum_seed allows to change the UUID of a mounted ext4
> filesystem, which
> is useful for cloned virtual machines. Unfortunately, grub does not
> recognize this feature.
> If this is enabled on the root filesystem, the system is rendered
> unbootable.
>
> root@stretch:~# grub-probe --target=3Dfs --device /dev/sda1
> ext2
> root@stretch:~# tune2fs -O metadata_csum_seed /dev/sda1
> tune2fs 1.43.4 (31-Jan-2017)
> root@stretch:~# grub-probe --target=3Dfs --device /dev/sda1
> grub-probe: error: unknown filesystem.
> root@stretch:~# file -Ls /dev/sda1
> /dev/sda1: Linux rev 1.0 ext4 filesystem data,
> UUID=3De692d65c-6677-4123-8bef-5daa7edb1a52 (needs journal recovery)
> (extents) (64bit) (large files) (huge files)
>
> Thorsten
>
>
> -- Package-specific info:
>
> *********************** BEGIN /proc/mounts
> /dev/sda1 / ext4 rw,relatime,errors=3Dremount-ro,data=3Dordered 0 0
> *********************** END /proc/mounts
>
> *********************** BEGIN /boot/grub/grub.cfg
> #
> # DO NOT EDIT THIS FILE
> #
> # It is automatically generated by grub-mkconfig using templates
> # from /etc/grub.d and settings from /etc/default/grub
> #
>
> ### BEGIN /etc/grub.d/00_header ###
> if [ -s $prefix/grubenv ]; then
>   set have_grubenv=3Dtrue
>   load_env
> fi
> if [ "${next_entry}" ] ; then
>    set default=3D"${next_entry}"
>    set next_entry=3D
>    save_env next_entry
>    set boot_once=3Dtrue
> else
>    set default=3D"0"
> fi
>
> if [ x"${feature_menuentry_id}" =3D xy ]; then
>   menuentry_id_option=3D"--id"
> else
>   menuentry_id_option=3D""
> fi
>
> export menuentry_id_option
>
> if [ "${prev_saved_entry}" ]; then
>   set saved_entry=3D"${prev_saved_entry}"
>   save_env saved_entry
>   set prev_saved_entry=3D
>   save_env prev_saved_entry
>   set boot_once=3Dtrue
> fi
>
> function savedefault {
>   if [ -z "${boot_once}" ]; then
>     saved_entry=3D"${chosen}"
>     save_env saved_entry
>   fi
> }
> function load_video {
>   if [ x$feature_all_video_module =3D xy ]; then
>     insmod all_video
>   else
>     insmod efi_gop
>     insmod efi_uga
>     insmod ieee1275_fb
>     insmod vbe
>     insmod vga
>     insmod video_bochs
>     insmod video_cirrus
>   fi
> }
>
> if loadfont unicode ; then
>   set gfxmode=3Dauto
>   load_video
>   insmod gfxterm
>   set locale_dir=3D$prefix/locale
>   set lang=3Den_US
>   insmod gettext
> fi
> terminal_output gfxterm
> if [ "${recordfail}" =3D 1 ] ; then
>   set timeout=3D30
> else
>   if [ x$feature_timeout_style =3D xy ] ; then
>     set timeout_style=3Dmenu
>     set timeout=3D5
>   # Fallback normal timeout code in case the timeout_style feature is
>   # unavailable.
>   else
>     set timeout=3D5
>   fi
> fi
> ### END /etc/grub.d/00_header ###
>
> ### BEGIN /etc/grub.d/05_debian_theme ###
> set menu_color_normal=3Dcyan/blue
> set menu_color_highlight=3Dwhite/blue
> ### END /etc/grub.d/05_debian_theme ###
>
> ### BEGIN /etc/grub.d/10_linux ###
> function gfxmode {
>         set gfxpayload=3D"${1}"
> }
> set linux_gfx_mode=3D
> export linux_gfx_mode
> menuentry 'Debian GNU/Linux' --class debian --class gnu-linux --class gnu
> --class os $menuentry_id_option 'gnulinux-simple-/dev/sda1' {
>         load_video
>         insmod gzio
>         if [ x$grub_platform =3D xxen ]; then insmod xzio; insmod lzopio;=
 fi
>         insmod part_msdos
>         echo    'Loading Linux 4.9.0-3-amd64 ...'
>         linux   /boot/vmlinuz-4.9.0-3-amd64 root=3D/dev/sda1 ro  quiet
>         echo    'Loading initial ramdisk ...'
>         initrd  /boot/initrd.img-4.9.0-3-amd64
> }
> submenu 'Advanced options for Debian GNU/Linux' $menuentry_id_option
> 'gnulinux-advanced-/dev/sda1' {
>         menuentry 'Debian GNU/Linux, with Linux 4.9.0-3-amd64' --class
> debian --class gnu-linux --class gnu --class os $menuentry_id_option
> 'gnulinux-4.9.0-3-amd64-advanced-/dev/sda1' {
>                 load_video
>                 insmod gzio
>                 if [ x$grub_platform =3D xxen ]; then insmod xzio; insmod
> lzopio; fi
>                 insmod part_msdos
>                 echo    'Loading Linux 4.9.0-3-amd64 ...'
>                 linux   /boot/vmlinuz-4.9.0-3-amd64 root=3D/dev/sda1 ro
> quiet
>                 echo    'Loading initial ramdisk ...'
>                 initrd  /boot/initrd.img-4.9.0-3-amd64
>         }
>         menuentry 'Debian GNU/Linux, with Linux 4.9.0-3-amd64 (recovery
> mode)' --class debian --class gnu-linux --class gnu --class os
> $menuentry_id_option 'gnulinux-4.9.0-3-amd64-recovery-/dev/sda1' {
>                 load_video
>                 insmod gzio
>                 if [ x$grub_platform =3D xxen ]; then insmod xzio; insmod
> lzopio; fi
>                 insmod part_msdos
>                 echo    'Loading Linux 4.9.0-3-amd64 ...'
>                 linux   /boot/vmlinuz-4.9.0-3-amd64 root=3D/dev/sda1 ro
> single
>                 echo    'Loading initial ramdisk ...'
>                 initrd  /boot/initrd.img-4.9.0-3-amd64
>         }
> }
>
> ### END /etc/grub.d/10_linux ###
>
> ### BEGIN /etc/grub.d/20_linux_xen ###
>
> ### END /etc/grub.d/20_linux_xen ###
>
> ### BEGIN /etc/grub.d/30_os-prober ###
> ### END /etc/grub.d/30_os-prober ###
>
> ### BEGIN /etc/grub.d/30_uefi-firmware ###
> ### END /etc/grub.d/30_uefi-firmware ###
>
> ### BEGIN /etc/grub.d/40_custom ###
> # This file provides an easy way to add custom menu entries.  Simply type
> the
> # menu entries you want to add after this comment.  Be careful not to
> change
> # the 'exec tail' line above.
> ### END /etc/grub.d/40_custom ###
>
> ### BEGIN /etc/grub.d/41_custom ###
> if [ -f  ${config_directory}/custom.cfg ]; then
>   source ${config_directory}/custom.cfg
> elif [ -z "${config_directory}" -a -f  $prefix/custom.cfg ]; then
>   source $prefix/custom.cfg;
> fi
> ### END /etc/grub.d/41_custom ###
> *********************** END /boot/grub/grub.cfg
>
> *********************** BEGIN /proc/mdstat
> cat: /proc/mdstat: No such file or directory
> *********************** END /proc/mdstat
>
> *********************** BEGIN /dev/disk/by-id
> total 0
> lrwxrwxrwx 1 root root 9 Jun 30 13:37
> ata-VMware_Virtual_IDE_CDROM_Drive_10000000000000000001 -> ../../sr0
> *********************** END /dev/disk/by-id
>
> *********************** BEGIN /dev/disk/by-uuid
> total 0
> lrwxrwxrwx 1 root root 10 Jun 30 13:39
> e692d65c-6677-4123-8bef-5daa7edb1a52 -> ../../sda1
> *********************** END /dev/disk/by-uuid
>
> -- System Information:
> Debian Release: 9.0
>   APT prefers testing
>   APT policy: (500, 'testing')
> Architecture: amd64 (x86_64)
>
> Kernel: Linux 4.9.0-3-amd64 (SMP w/1 CPU core)
> Locale: LANG=3Den_US.UTF-8, LC_CTYPE=3Den_US.UTF-8 (charmap=3DUTF-8),
> LANGUAGE=3Den_US:en (charmap=3DUTF-8)
> Shell: /bin/sh linked to /bin/dash
> Init: systemd (via /run/systemd/system)
>
> Versions of packages grub-common depends on:
> ii  gettext-base        0.19.8.1-2
> ii  libc6               2.24-11+deb9u1
> ii  libdevmapper1.02.1  2:1.02.137-2
> ii  libfreetype6        2.6.3-3.2
> ii  libfuse2            2.9.7-1
> ii  liblzma5            5.2.2-1.2+b1
>
> Versions of packages grub-common recommends:
> ii  os-prober  1.75
>
> Versions of packages grub-common suggests:
> ii  console-setup  1.164
> pn  desktop-base   <none>
> pn  grub-emu       <none>
> pn  multiboot-doc  <none>
> pn  xorriso        <none>
>
> -- no debconf information
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114fd774b240aa05532cc244
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">=D0=BF=D1=82, 30 =D0=B8=
=D1=8E=D0=BD. 2017 =D0=B3., 14:38 Colin Watson &lt;<a href=3D"mailto:cjwats=
on@debian.org">cjwatson@debian.org</a>&gt;:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">Hi,<br>
<br>
Could we possibly just ignore this feature for GRUB?=C2=A0 For better or<br=
>
worse we don&#39;t implement metadata checksumming, and we&#39;re only doin=
g<br>
read-only access, so I think it would be reasonably safe to ignore<br>
metadata_csum_seed since we wouldn&#39;t do anything with it anyway.</block=
quote></div><div>Is it incompat rather than ro_compat? If so, why?</div><di=
v class=3D"gmail_quote"></div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
Thanks,<br>
<br>
--<br>
Colin Watson=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0[<a href=3D"mailto:cjwatson@debian.org" target=3D"_blank">cjwatson@debia=
n.org</a>]<br>
<br><br><br>---------- Forwarded message ----------<br>From:=C2=A0&quot;Tho=
rsten T=C3=BCllmann&quot; &lt;<a href=3D"mailto:tuellmann@kit.edu" target=
=3D"_blank">tuellmann@kit.edu</a>&gt;<br>To:=C2=A0Debian Bug Tracking Syste=
m &lt;<a href=3D"mailto:submit@bugs.debian.org" target=3D"_blank">submit@bu=
gs.debian.org</a>&gt;<br>Cc:=C2=A0<br>Bcc:=C2=A0<br>Date:=C2=A0Fri, 30 Jun =
2017 14:00:27 +0200<br>Subject:=C2=A0Bug#866603: grub-common: enabling meta=
data_csum_seed feature on ext4 renders system unbootable<br>Package: grub-c=
ommon<br>
Version: 2.02-1<br>
Severity: important<br>
<br>
Dear Maintainer,<br>
<br>
enabling metadata_csum_seed allows to change the UUID of a mounted ext4 fil=
esystem, which<br>
is useful for cloned virtual machines. Unfortunately, grub does not recogni=
ze this feature.<br>
If this is enabled on the root filesystem, the system is rendered unbootabl=
e.<br>
<br>
root@stretch:~# grub-probe --target=3Dfs --device /dev/sda1<br>
ext2<br>
root@stretch:~# tune2fs -O metadata_csum_seed /dev/sda1<br>
tune2fs 1.43.4 (31-Jan-2017)<br>
root@stretch:~# grub-probe --target=3Dfs --device /dev/sda1<br>
grub-probe: error: unknown filesystem.<br>
root@stretch:~# file -Ls /dev/sda1<br>
/dev/sda1: Linux rev 1.0 ext4 filesystem data, UUID=3De692d65c-6677-4123-8b=
ef-5daa7edb1a52 (needs journal recovery) (extents) (64bit) (large files) (h=
uge files)<br>
<br>
Thorsten<br>
<br>
<br>
-- Package-specific info:<br>
<br>
*********************** BEGIN /proc/mounts<br>
/dev/sda1 / ext4 rw,relatime,errors=3Dremount-ro,data=3Dordered 0 0<br>
*********************** END /proc/mounts<br>
<br>
*********************** BEGIN /boot/grub/grub.cfg<br>
#<br>
# DO NOT EDIT THIS FILE<br>
#<br>
# It is automatically generated by grub-mkconfig using templates<br>
# from /etc/grub.d and settings from /etc/default/grub<br>
#<br>
<br>
### BEGIN /etc/grub.d/00_header ###<br>
if [ -s $prefix/grubenv ]; then<br>
=C2=A0 set have_grubenv=3Dtrue<br>
=C2=A0 load_env<br>
fi<br>
if [ &quot;${next_entry}&quot; ] ; then<br>
=C2=A0 =C2=A0set default=3D&quot;${next_entry}&quot;<br>
=C2=A0 =C2=A0set next_entry=3D<br>
=C2=A0 =C2=A0save_env next_entry<br>
=C2=A0 =C2=A0set boot_once=3Dtrue<br>
else<br>
=C2=A0 =C2=A0set default=3D&quot;0&quot;<br>
fi<br>
<br>
if [ x&quot;${feature_menuentry_id}&quot; =3D xy ]; then<br>
=C2=A0 menuentry_id_option=3D&quot;--id&quot;<br>
else<br>
=C2=A0 menuentry_id_option=3D&quot;&quot;<br>
fi<br>
<br>
export menuentry_id_option<br>
<br>
if [ &quot;${prev_saved_entry}&quot; ]; then<br>
=C2=A0 set saved_entry=3D&quot;${prev_saved_entry}&quot;<br>
=C2=A0 save_env saved_entry<br>
=C2=A0 set prev_saved_entry=3D<br>
=C2=A0 save_env prev_saved_entry<br>
=C2=A0 set boot_once=3Dtrue<br>
fi<br>
<br>
function savedefault {<br>
=C2=A0 if [ -z &quot;${boot_once}&quot; ]; then<br>
=C2=A0 =C2=A0 saved_entry=3D&quot;${chosen}&quot;<br>
=C2=A0 =C2=A0 save_env saved_entry<br>
=C2=A0 fi<br>
}<br>
function load_video {<br>
=C2=A0 if [ x$feature_all_video_module =3D xy ]; then<br>
=C2=A0 =C2=A0 insmod all_video<br>
=C2=A0 else<br>
=C2=A0 =C2=A0 insmod efi_gop<br>
=C2=A0 =C2=A0 insmod efi_uga<br>
=C2=A0 =C2=A0 insmod ieee1275_fb<br>
=C2=A0 =C2=A0 insmod vbe<br>
=C2=A0 =C2=A0 insmod vga<br>
=C2=A0 =C2=A0 insmod video_bochs<br>
=C2=A0 =C2=A0 insmod video_cirrus<br>
=C2=A0 fi<br>
}<br>
<br>
if loadfont unicode ; then<br>
=C2=A0 set gfxmode=3Dauto<br>
=C2=A0 load_video<br>
=C2=A0 insmod gfxterm<br>
=C2=A0 set locale_dir=3D$prefix/locale<br>
=C2=A0 set lang=3Den_US<br>
=C2=A0 insmod gettext<br>
fi<br>
terminal_output gfxterm<br>
if [ &quot;${recordfail}&quot; =3D 1 ] ; then<br>
=C2=A0 set timeout=3D30<br>
else<br>
=C2=A0 if [ x$feature_timeout_style =3D xy ] ; then<br>
=C2=A0 =C2=A0 set timeout_style=3Dmenu<br>
=C2=A0 =C2=A0 set timeout=3D5<br>
=C2=A0 # Fallback normal timeout code in case the timeout_style feature is<=
br>
=C2=A0 # unavailable.<br>
=C2=A0 else<br>
=C2=A0 =C2=A0 set timeout=3D5<br>
=C2=A0 fi<br>
fi<br>
### END /etc/grub.d/00_header ###<br>
<br>
### BEGIN /etc/grub.d/05_debian_theme ###<br>
set menu_color_normal=3Dcyan/blue<br>
set menu_color_highlight=3Dwhite/blue<br>
### END /etc/grub.d/05_debian_theme ###<br>
<br>
### BEGIN /etc/grub.d/10_linux ###<br>
function gfxmode {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 set gfxpayload=3D&quot;${1}&quot;<br>
}<br>
set linux_gfx_mode=3D<br>
export linux_gfx_mode<br>
menuentry &#39;Debian GNU/Linux&#39; --class debian --class gnu-linux --cla=
ss gnu --class os $menuentry_id_option &#39;gnulinux-simple-/dev/sda1&#39; =
{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 load_video<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod gzio<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ x$grub_platform =3D xxen ]; then insmod xz=
io; insmod lzopio; fi<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part_msdos<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo=C2=A0 =C2=A0 &#39;Loading Linux 4.9.0-3-am=
d64 ...&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 linux=C2=A0 =C2=A0/boot/vmlinuz-4.9.0-3-amd64 r=
oot=3D/dev/sda1 ro=C2=A0 quiet<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo=C2=A0 =C2=A0 &#39;Loading initial ramdisk =
...&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 initrd=C2=A0 /boot/initrd.img-4.9.0-3-amd64<br>
}<br>
submenu &#39;Advanced options for Debian GNU/Linux&#39; $menuentry_id_optio=
n &#39;gnulinux-advanced-/dev/sda1&#39; {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 menuentry &#39;Debian GNU/Linux, with Linux 4.9=
.0-3-amd64&#39; --class debian --class gnu-linux --class gnu --class os $me=
nuentry_id_option &#39;gnulinux-4.9.0-3-amd64-advanced-/dev/sda1&#39; {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 load_video<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod gzio<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ x$grub_platfor=
m =3D xxen ]; then insmod xzio; insmod lzopio; fi<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part_msdos<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo=C2=A0 =C2=A0 &=
#39;Loading Linux 4.9.0-3-amd64 ...&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 linux=C2=A0 =C2=A0/=
boot/vmlinuz-4.9.0-3-amd64 root=3D/dev/sda1 ro=C2=A0 quiet<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo=C2=A0 =C2=A0 &=
#39;Loading initial ramdisk ...&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 initrd=C2=A0 /boot/=
initrd.img-4.9.0-3-amd64<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 menuentry &#39;Debian GNU/Linux, with Linux 4.9=
.0-3-amd64 (recovery mode)&#39; --class debian --class gnu-linux --class gn=
u --class os $menuentry_id_option &#39;gnulinux-4.9.0-3-amd64-recovery-/dev=
/sda1&#39; {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 load_video<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod gzio<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ x$grub_platfor=
m =3D xxen ]; then insmod xzio; insmod lzopio; fi<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 insmod part_msdos<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo=C2=A0 =C2=A0 &=
#39;Loading Linux 4.9.0-3-amd64 ...&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 linux=C2=A0 =C2=A0/=
boot/vmlinuz-4.9.0-3-amd64 root=3D/dev/sda1 ro single<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo=C2=A0 =C2=A0 &=
#39;Loading initial ramdisk ...&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 initrd=C2=A0 /boot/=
initrd.img-4.9.0-3-amd64<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
}<br>
<br>
### END /etc/grub.d/10_linux ###<br>
<br>
### BEGIN /etc/grub.d/20_linux_xen ###<br>
<br>
### END /etc/grub.d/20_linux_xen ###<br>
<br>
### BEGIN /etc/grub.d/30_os-prober ###<br>
### END /etc/grub.d/30_os-prober ###<br>
<br>
### BEGIN /etc/grub.d/30_uefi-firmware ###<br>
### END /etc/grub.d/30_uefi-firmware ###<br>
<br>
### BEGIN /etc/grub.d/40_custom ###<br>
# This file provides an easy way to add custom menu entries.=C2=A0 Simply t=
ype the<br>
# menu entries you want to add after this comment.=C2=A0 Be careful not to =
change<br>
# the &#39;exec tail&#39; line above.<br>
### END /etc/grub.d/40_custom ###<br>
<br>
### BEGIN /etc/grub.d/41_custom ###<br>
if [ -f=C2=A0 ${config_directory}/custom.cfg ]; then<br>
=C2=A0 source ${config_directory}/custom.cfg<br>
elif [ -z &quot;${config_directory}&quot; -a -f=C2=A0 $prefix/custom.cfg ];=
 then<br>
=C2=A0 source $prefix/custom.cfg;<br>
fi<br>
### END /etc/grub.d/41_custom ###<br>
*********************** END /boot/grub/grub.cfg<br>
<br>
*********************** BEGIN /proc/mdstat<br>
cat: /proc/mdstat: No such file or directory<br>
*********************** END /proc/mdstat<br>
<br>
*********************** BEGIN /dev/disk/by-id<br>
total 0<br>
lrwxrwxrwx 1 root root 9 Jun 30 13:37 ata-VMware_Virtual_IDE_CDROM_Drive_10=
000000000000000001 -&gt; ../../sr0<br>
*********************** END /dev/disk/by-id<br>
<br>
*********************** BEGIN /dev/disk/by-uuid<br>
total 0<br>
lrwxrwxrwx 1 root root 10 Jun 30 13:39 e692d65c-6677-4123-8bef-5daa7edb1a52=
 -&gt; ../../sda1<br>
*********************** END /dev/disk/by-uuid<br>
<br>
-- System Information:<br>
Debian Release: 9.0<br>
=C2=A0 APT prefers testing<br>
=C2=A0 APT policy: (500, &#39;testing&#39;)<br>
Architecture: amd64 (x86_64)<br>
<br>
Kernel: Linux 4.9.0-3-amd64 (SMP w/1 CPU core)<br>
Locale: LANG=3Den_US.UTF-8, LC_CTYPE=3Den_US.UTF-8 (charmap=3DUTF-8), LANGU=
AGE=3Den_US:en (charmap=3DUTF-8)<br>
Shell: /bin/sh linked to /bin/dash<br>
Init: systemd (via /run/systemd/system)<br>
<br>
Versions of packages grub-common depends on:<br>
ii=C2=A0 gettext-base=C2=A0 =C2=A0 =C2=A0 =C2=A0 0.19.8.1-2<br>
ii=C2=A0 libc6=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A02.24-1=
1+deb9u1<br>
ii=C2=A0 libdevmapper1.02.1=C2=A0 2:1.02.137-2<br>
ii=C2=A0 libfreetype6=C2=A0 =C2=A0 =C2=A0 =C2=A0 2.6.3-3.2<br>
ii=C2=A0 libfuse2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 2.9.7-1<br>
ii=C2=A0 liblzma5=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 5.2.2-1.2+b1<br>
<br>
Versions of packages grub-common recommends:<br>
ii=C2=A0 os-prober=C2=A0 1.75<br>
<br>
Versions of packages grub-common suggests:<br>
ii=C2=A0 console-setup=C2=A0 1.164<br>
pn=C2=A0 desktop-base=C2=A0 =C2=A0&lt;none&gt;<br>
pn=C2=A0 grub-emu=C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;none&gt;<br>
pn=C2=A0 multiboot-doc=C2=A0 &lt;none&gt;<br>
pn=C2=A0 xorriso=C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;none&gt;<br>
<br>
-- no debconf information<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114fd774b240aa05532cc244--

