Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYQwy-0006rM-5w
	for mharc-grub-devel@gnu.org; Mon, 12 Jul 2010 17:54:08 -0400
Received: from [140.186.70.92] (port=55900 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYQwt-0006pR-Oq
	for grub-devel@gnu.org; Mon, 12 Jul 2010 17:54:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <dmitrij.ledkov@gmail.com>) id 1OYQws-0008BT-1L
	for grub-devel@gnu.org; Mon, 12 Jul 2010 17:54:03 -0400
Received: from mail-yw0-f41.google.com ([209.85.213.41]:40723)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <dmitrij.ledkov@gmail.com>) id 1OYQwr-0008BA-Tn
	for grub-devel@gnu.org; Mon, 12 Jul 2010 17:54:01 -0400
Received: by ywg8 with SMTP id 8so367097ywg.0
	for <grub-devel@gnu.org>; Mon, 12 Jul 2010 14:54:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:sender:received
	:in-reply-to:references:from:date:x-google-sender-auth:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=J3gVUYGcARs+8b3bzQ99e7/irmoplk7qbtOt5B9Gscg=;
	b=x/6ISiVrMgyty5S7MuPndv5TFCdrnrB1mQiYnFc8Nh4ddV2TBRD9L2aDhkL85+XJdI
	7MldaRx23O5cWWcpzAqFg4o6AGNupD7SfLIJBCgP1k1b6m9dUFqFGp9A28XCr6P/3kij
	IAi49TXTJ5k6a4H30m+0J3Q1v3WNlrnkrHRcY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=wcBLOesdRebkq4SLLGPE+PRpwh7Eu0CvnaPNiEaiFNR6Ylaslh9iXXAJiIhrV6pLTb
	FtnyTAqpu19ZePQkEHbQFDWz5XTvCcHsHZrRdpnNYAb2WsTZvjUfHPSMTBuMz8r4cP+z
	YONbW8DrDE1O8JBv2B8/wkVDQb/eo5JCHoQJc=
Received: by 10.229.182.20 with SMTP id ca20mr8761030qcb.58.1278971640299; 
	Mon, 12 Jul 2010 14:54:00 -0700 (PDT)
MIME-Version: 1.0
Sender: dmitrij.ledkov@gmail.com
Received: by 10.229.247.136 with HTTP; Mon, 12 Jul 2010 14:53:40 -0700 (PDT)
In-Reply-To: <4C3B8BD4.9010706@gmail.com>
References: <20100712115236.GL21862@riva.ucam.org> <4C3B8BD4.9010706@gmail.com>
From: Dmitrijs Ledkovs <dmitrij.ledkov@ubuntu.com>
Date: Mon, 12 Jul 2010 22:53:40 +0100
X-Google-Sender-Auth: pThhc0xQEXmMbNeUfEvyyVGTba4
Message-ID: <AANLkTilHArpQRTnvYNiiXKur03r2cIXuCklchHs5MwZB@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve EFI grub-install to handle non-Apple systems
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
X-List-Received-Date: Mon, 12 Jul 2010 21:54:06 -0000

2010/7/12 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 07/12/2010 01:52 PM, Colin Watson wrote:
>> At the moment, the EFI grub-install script only handles Apple Mac
>> systems. =C2=A0This patch adds support for systems that conform to the U=
EFI
>> specification, while retaining support for Apple systems.
>>
>>
> Apple systems seem to support generic way too. So if this way is
> properly tested on different Apple systems we should switch to generic
> way altogether.

During firmware upgrade apple does use /efi/apple (where efi is system
efi root partition)

>> I couldn't find anything approaching a standard for where the EFI System
>> Partition should be mounted, so I chose to look for it in /boot/efi,
>> since I don't like creating new top-level directories. =C2=A0If there's =
a
>> different convention then I'd be happy to add support for it.
>>
>>
> Where to mount X or Y depends on distribution. I'm happy to support
> whatever you feel is right. This will probably set a precedent and other
> distros will follow.

Is there intent to support grub on the system efi partition as in:

/efi/grub or /efi/fsf where /efi is system efi fat partition?

Also see http://www.uefi.org/specs/esp_registry where redhat, suse,
dell and ibm among others have already reserved well-known directories
on the efi partition.

>> Vladimir asked whether I could merge util/i386/efi/grub-install.in into
>> util/grub-install.in at the same time. =C2=A0This is of course desirable=
 but
>> I haven't got round to it yet, and I didn't want to stall this patch
>> indefinitely until I find time for that.
>>
>> 2010-07-12 =C2=A0Colin Watson =C2=A0<cjwatson@ubuntu.com>
>>
>> =C2=A0 =C2=A0 =C2=A0 * util/i386/efi/grub-install.in: Add support for sy=
stems that
>> =C2=A0 =C2=A0 =C2=A0 conform to the UEFI specification, as well as Apple=
 systems.
>> =C2=A0 =C2=A0 =C2=A0 Currently looks for the EFI System Partition on /bo=
ot/efi.
>>
>> =3D=3D=3D modified file 'util/i386/efi/grub-install.in'
>> --- util/i386/efi/grub-install.in =C2=A0 =C2=A0 2010-07-04 12:23:55 +000=
0
>> +++ util/i386/efi/grub-install.in =C2=A0 =C2=A0 2010-07-12 11:43:20 +000=
0
>> @@ -24,6 +24,7 @@ exec_prefix=3D@exec_prefix@
>> =C2=A0sbindir=3D@sbindir@
>> =C2=A0bindir=3D@bindir@
>> =C2=A0libdir=3D@libdir@
>> +sysconfdir=3D@sysconfdir@
>> =C2=A0PACKAGE_NAME=3D@PACKAGE_NAME@
>> =C2=A0PACKAGE_TARNAME=3D@PACKAGE_TARNAME@
>> =C2=A0PACKAGE_VERSION=3D@PACKAGE_VERSION@
>> @@ -43,10 +44,14 @@ rootdir=3D
>> =C2=A0grub_prefix=3D`echo /boot/grub | sed ${transform}`
>> =C2=A0modules=3D
>>
>> +efibootmgr=3D`which efibootmgr 2>/dev/null || true`
>> +
>> =C2=A0no_floppy=3D
>> =C2=A0force_lba=3D
>> =C2=A0recheck=3Dno
>> +removable=3Dno
>> =C2=A0debug=3Dno
>> +efi_quiet=3D
>>
>> =C2=A0# Usage: usage
>> =C2=A0# Print the usage.
>> @@ -65,6 +70,7 @@ Install GRUB on your EFI partition.
>> =C2=A0 =C2=A0--grub-probe=3DFILE =C2=A0 =C2=A0 =C2=A0 use FILE as grub-p=
robe
>> =C2=A0 =C2=A0--no-floppy =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 do no=
t probe any floppy drive
>> =C2=A0 =C2=A0--recheck =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
probe a device map even if it already exists
>> + =C2=A0--removable =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 the instal=
lation device is removable
>>
>> =C2=A0$self copies GRUB images into the DIR/boot directory specified by
>> =C2=A0--root-directory.
>> @@ -127,9 +133,14 @@ do
>> =C2=A0 =C2=A0 =C2=A0 no_floppy=3D"--no-floppy" ;;
>> =C2=A0 =C2=A0 =C2=A0--recheck)
>> =C2=A0 =C2=A0 =C2=A0 recheck=3Dyes ;;
>> + =C2=A0 =C2=A0--removable)
>> + =C2=A0 =C2=A0 removable=3Dyes ;;
>> =C2=A0 =C2=A0 =C2=A0# This is an undocumented feature...
>> =C2=A0 =C2=A0 =C2=A0--debug)
>> =C2=A0 =C2=A0 =C2=A0 debug=3Dyes ;;
>> + =C2=A0 =C2=A0# Intentionally undocumented; for compatibility only.
>> + =C2=A0 =C2=A0-f | --force)
>> + =C2=A0 =C2=A0 ;;
>> =C2=A0 =C2=A0 =C2=A0*)
>> =C2=A0 =C2=A0 =C2=A0 echo "Unrecognized option \`$option'" 1>&2
>> =C2=A0 =C2=A0 =C2=A0 usage
>> @@ -138,9 +149,13 @@ do
>> =C2=A0 =C2=A0 =C2=A0esac
>> =C2=A0done
>>
>> +# for make_system_path_relative_to_its_root()
>> +. ${libdir}/grub/grub-mkconfig_lib
>> +
>> =C2=A0# If the debugging feature is enabled, print commands.
>> =C2=A0if test $debug =3D yes; then
>> =C2=A0 =C2=A0 =C2=A0set -x
>> + =C2=A0 =C2=A0efi_quiet=3D-q
>> =C2=A0fi
>>
>> =C2=A0# Initialize these directories here, since ROOTDIR was initialized=
.
>> @@ -177,6 +192,106 @@ else
>> =C2=A0 =C2=A0 =C2=A0exit 1
>> =C2=A0fi
>>
>> +# Get GRUB_DISTRIBUTOR.
>> +if test -f ${sysconfdir}/default/grub ; then
>> + =C2=A0 =C2=A0. ${sysconfdir}/default/grub
>> +fi
>> +
>> +# Find the EFI System Partition.
>> +efidir=3D
>> +if test -d ${bootdir}/efi; then
>> + =C2=A0 =C2=A0install_device=3D`$grub_mkdevicemap --device-map=3D/dev/s=
tdout | $grub_probe --target=3Ddevice --device-map=3D/dev/stdin ${bootdir}/=
efi`
>> + =C2=A0 =C2=A0# Is it a mount point?
>> + =C2=A0 =C2=A0if test "x$install_device" !=3D "x`$grub_mkdevicemap --de=
vice-map=3D/dev/stdout | $grub_probe --target=3Ddevice --device-map=3D/dev/=
stdin ${bootdir}`"; then
>> + =C2=A0 =C2=A0 efidir=3D${bootdir}/efi
>> + =C2=A0 =C2=A0fi
>> +elif test -n "$rootdir" && test "x$rootdir" !=3D "x/"; then
>> + =C2=A0 =C2=A0# The EFI System Partition may have been given directly u=
sing
>> + =C2=A0 =C2=A0# --root-directory.
>> + =C2=A0 =C2=A0install_device=3D`$grub_mkdevicemap --device-map=3D/dev/s=
tdout | $grub_probe --target=3Ddevice --device-map=3D/dev/stdin ${rootdir}`
>> + =C2=A0 =C2=A0# Is it a mount point?
>> + =C2=A0 =C2=A0if test "x$install_device" !=3D "x`$grub_mkdevicemap --de=
vice-map=3D/dev/stdout | $grub_probe --target=3Ddevice --device-map=3D/dev/=
stdin ${rootdir}/..`"; then
>> + =C2=A0 =C2=A0 efidir=3D${rootdir}
>> + =C2=A0 =C2=A0fi
>> +fi
>> +
>>
> This seems to change the meaning of --root-directory. Perhaps another
> option would be better?
>> +if test -n "$efidir"; then
>> + =C2=A0 =C2=A0efi_fs=3D`$grub_probe --target=3Dfs --device-map=3D${devi=
ce_map} ${efidir}`
>> + =C2=A0 =C2=A0if test "x$efi_fs" =3D xfat; then :; else
>> + =C2=A0 =C2=A0 echo "${efidir} doesn't look like an EFI partition." 1>&=
2
>> + =C2=A0 =C2=A0 efidir=3D
>> + =C2=A0 =C2=A0fi
>> +fi
>> +
>> +if test -n "$efidir"; then
>> + =C2=A0 =C2=A0# The EFI specification requires that an EFI System Parti=
tion must
>> + =C2=A0 =C2=A0# contain an "EFI" subdirectory, and that OS loaders are =
stored in
>> + =C2=A0 =C2=A0# subdirectories below EFI. =C2=A0Vendors are expected to=
 pick names that do
>> + =C2=A0 =C2=A0# not collide with other vendors. =C2=A0To minimise colli=
sions, we use the
>> + =C2=A0 =C2=A0# name of our distributor if possible.
>>
> I'm not sure how well this is implemented in a real world. We may need
> to change that to
>
> efi_distributor=3DBOOT
>
> If real implementations don't work as well as expected
>
>> + =C2=A0 =C2=A0if test $removable =3D yes; then
>> + =C2=A0 =C2=A0 # The specification makes stricter requirements of remov=
able
>> + =C2=A0 =C2=A0 # devices, in order that only one image can be automatic=
ally loaded
>> + =C2=A0 =C2=A0 # from them. =C2=A0The image must always reside under /E=
FI/BOOT, and it
>> + =C2=A0 =C2=A0 # must have a specific file name depending on the archit=
ecture.
>> + =C2=A0 =C2=A0 efi_distributor=3DBOOT
>> + =C2=A0 =C2=A0 case "$target_cpu" in
>> + =C2=A0 =C2=A0 i386)
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 efi_file=3DBOOTIA32.EFI
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;
>> + =C2=A0 =C2=A0 x86-64)
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 efi_file=3DBOOTX64.EFI
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;
>> + =C2=A0 =C2=A0 # GRUB does not yet support these architectures, but the=
y're defined
>> + =C2=A0 =C2=A0 # by the specification so we include them here to ease f=
uture
>> + =C2=A0 =C2=A0 # expansion.
>> + =C2=A0 =C2=A0 ia64)
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 efi_file=3DBOOTIA64.EFI
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;
>> + =C2=A0 =C2=A0 arm)
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 efi_file=3DBOOTARM.EFI
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 ;;
>> + =C2=A0 =C2=A0 esac
>> + =C2=A0 =C2=A0else
>> + =C2=A0 =C2=A0 efi_distributor=3D"$(echo "$GRUB_DISTRIBUTOR" | tr '[A-Z=
]' '[a-z]' | cut -d' ' -f1)"
>>
> Perhaps we need a check that name contains no non-ASCII characters. EFI
> is supposed to support unicode but some parts of its spec contradict
> Unicode.
>> +# Try to make this image bootable using the EFI Boot Manager, if availa=
ble.
>> +if test "$removable" =3D no && test -n "$efi_distributor" && \
>> + =C2=A0 test -n "$efibootmgr"; then
>> + =C2=A0 =C2=A0# On Linux, we need the efivars kernel modules.
>> + =C2=A0 =C2=A0case "$host_os" in
>> + =C2=A0 =C2=A0linux*)
>> + =C2=A0 =C2=A0 modprobe -q efivars 2>/dev/null || true
>> + =C2=A0 =C2=A0 ;;
>> + =C2=A0 =C2=A0esac
>> +
>>
> What about using efi_distributor=3Dboot if efivars fails to load? Many
> people have a mismatchin Linux and EFI and so use "noefi" on command
> line. Or "noefi" is there for some other reason.
>> + =C2=A0 =C2=A0# Delete old entries from the same distributor.
>> + =C2=A0 =C2=A0for bootnum in `efibootmgr | grep '^Boot[0-9]' | \
>> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fgrep " $efi_d=
istributor" | cut -b5-8`; do
>> + =C2=A0 =C2=A0 efibootmgr $efi_quiet -b "$bootnum" -B
>> + =C2=A0 =C2=A0done
>> +
>>
> This would conflict with installing both ia32 and x64 because second
> install will erase first one.
> Sane way may be to use efibootmgr only if installed version matches
> current EFI.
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

