Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1lEA-0004L2-MX
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 16:01:54 -0500
Received: from eggs.gnu.org ([208.118.235.92]:39778)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lE7-0004Js-Mg
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:01:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lE6-0000b1-4v
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:01:51 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:37542)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lE5-0000Yo-VF
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:01:50 -0500
Received: by mail-tul01m020-f169.google.com with SMTP id ta7so5602570obb.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 13:01:49 -0800 (PST)
Received-SPF: pass (google.com: domain of the.ridikulus.rat@gmail.com
	designates 10.60.29.166 as permitted sender)
	client-ip=10.60.29.166; 
Authentication-Results: mr.google.com; spf=pass (google.com: domain of
	the.ridikulus.rat@gmail.com designates 10.60.29.166 as
	permitted sender) smtp.mail=the.ridikulus.rat@gmail.com;
	dkim=pass header.i=the.ridikulus.rat@gmail.com
Received: from mr.google.com ([10.60.29.166])
	by 10.60.29.166 with SMTP id l6mr3891676oeh.12.1330290109544 (num_hops
	= 1); Sun, 26 Feb 2012 13:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=5UxY40s/D2W4Vbl3HJxR6TbxHL2/Ym25PdvdgrJRGt4=;
	b=BR3tIS0FKKytmOApbRLDVnffqRBnk8NTlcXfvaqPJX0OOU/aEYjQESo/DyAthjYQhy
	oa0IjYv4RzcNM401lUMzdCGwq11Wy7W4VOoxGwVbTd38Cwb0GSaxwqfhVQhrxiFKVNKc
	hmnG2pMl8HfwxKzqw5q68eA4mqm1xuyTcPX5M=
MIME-Version: 1.0
Received: by 10.60.29.166 with SMTP id l6mr3483665oeh.12.1330290109461; Sun,
	26 Feb 2012 13:01:49 -0800 (PST)
Received: by 10.182.33.138 with HTTP; Sun, 26 Feb 2012 13:01:49 -0800 (PST)
In-Reply-To: <4F299D4B.7020207@gmail.com>
References: <4F260269.10201@gmail.com>
	<4F299D4B.7020207@gmail.com>
Date: Mon, 27 Feb 2012 02:31:49 +0530
Message-ID: <CAMPnHXzz0qHNKoMCJfzLGMZhJATQtaGobztbb-gzGOO_EzRVew@mail.gmail.com>
Subject: Re: grub-install revamp
From: Keshav P R <the.ridikulus.rat@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 26 Feb 2012 21:01:53 -0000

Status of mactel bless in grub2 v2.00 code freeze?

- Keshav

On 02/02/2012, Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m> wrote:
> On 30.01.2012 03:37, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> Hello, all. It was a Robert's idea of having grub-install to install
>> all available (as in: the ones which were make install'ed) ports in a
>> single grub-install w/o having to keep and run one grub-install per port=
.
> I've tried to write such a thing. I have  met some problems in practice:
> - I wanted also to integrate mactelbless in the same time. Unfortunately
> Apple uses the same pointer for both i386 and x86_64 efi. So hfs(+)
> partitions can hold only either 32-bit or 64-bit EFI binary. We could
> use "FAT Binary" to workaround this but not all macs support this.
> - If one of platform specific installs fail the script doesn't install
> other platforms.
> - When modifying nvram on EFI where to point it to? ESP or HFS? This is
> easy: HFS if it's a mac and ESP otherwise. Or just always ESP.
> - The same problem for ieee1275. While distinguishing between mac and
> non-mac is easy (check vendor string), I don't know how to distinguish
> the ones using PreP partition and the ones using a file on a FAT fs.
> I would appreciate any input both on these specific problems and the
> idea in general. Perhaps it's better to abandon it and have something
> easier like auto-detect firmware and use it as default and specify it
> manually if you need a different install.
> The attached patch is just a small illustration to discuss about. It
> doesn't work
>> This has an advantage of making the disk bootable in various ways
>> including ability to move it from one computer to another.
>> The first problem is the files collision. To resolve this the
>> modification will be to load modules from
>> $prefix/$cpu-$platform/$modname.mod. Also 2 new script constants will
>> be defined:  $cpu and $platform.
>> The problem then is that different firmwares require different kind of
>> arrangements in order to be bootable.
>> i386-pc requires 55AA signature, some code in MBR and embedding zone.
>> A dummy msdos active partition is required on some systems.
>> *-efi require files on ESP and some nvram entries
>> i386-qemu, i386-coreboot, i386-qemu_mips and loongsoon-firmware are
>> firmware ports and we don't use grub-install for those but
>> grub-mkstandalone.
>> i386-multiboot just has to be readable by whatever is a coreboot payload=
.
>> mipsel-loongson has to be on ext2 msdos partition.
>> sparc64 requires SUN partition map and the code in sector 1
>> Powerpc (Apple) requires a file on HFS and nvram modification
>> PowerPC (IBM) uses PreP partition
>> ARC uses a special entry in the dvh partition table
>> I have no idea what i386-ieee1275 requires but I guess it's a fat
>> partition with special file + nvram modification.
>>
>> So I propose following strategy: grub-install does the following
>> platform-specific installations:
>> - if /boot/efi is on fat, copy grub to
>> /boot/efi/efi/$boot_id/grub[ia32|x64|ia64].efi (replace $boot_id and
>> grub with boot if --removable is specified) and update nvram if no
>> --removable is specified and currently running EFI version matches the
>> installed one.
>> - if /boot/mac is on HFS or HFS+, create there a structure recognized
>> by both PPC and Intel macs and update nvram if architecture matches
>> - If /boot/ext2 is on ext*, put mipsel-loongson and i386-multiboot there=
.
>> - If /boot/olpc is on fat, install i386-ieee1275 there and update
>> nvram if architecture matches.
>> - For every argument that is an msdos or gpt disk, install i386-pc
>> bootsector.
>> - For every argument that is a sun disk, install sun bootsector.
>> - For every argument that is a dvh disk, install mips-arc.
>> - For every argument that is a prep partition install powerpc-ieee1275
>>
>> While the copying to partitions is harmless and updating nvram is done
>> only if architecture and platform matches, the disk operations may be
>> harmful. While none of the current 4 configuration usually come in
>> contradictory combinations, it's possible to purposedly create a disk
>> of multiple types and it will confuse this logic. Also if we throw
>> e.g. hppa into the mix which requires just a signature on bytes 0-1
>> and some info in 0xf4-0xff then we can't know if msdos disk is for
>> BIOS or hppa install. So we need a way to specify them more precisely.
>> PreP and ARC came in only after 1.99 so we can make them accept only
>> the new way whatever it will be. In case of old way we can easily
>> distinguish sparc64-ieee1275 and i386-pc with e.g. uname -i. I propose
>> either of:
>> --device-bios=3D/dev/xyz --device-sun=3D/dev/xyz --device-arc=3D/dev/xyz
>> --device-prep=3D/dev/xyz
>> Or: bios:/dev/xyz sun:/dev/xyz arc:/dev/xyz prep:/dev/xyz
>>
>> Also it may happen that installation of some port is undesirable. So
>> we need options
>> --install-only=3D...
>> --exclude=3D...
>> Any further ideas?
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>

