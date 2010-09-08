Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtK5v-0007F8-Hk
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 08:49:43 -0400
Received: from [140.186.70.92] (port=46071 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtK5o-0007Ct-R5
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:49:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OtK5k-0006Y5-Jv
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:49:36 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:41940)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OtK5k-0006Xj-CE
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:49:32 -0400
Received: by wwb24 with SMTP id 24so8419005wwb.30
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 05:49:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=WmlZn9jQWJJrPDm3i+bdd57pJ/e74gtA//NYWL+dxOY=;
	b=poM+7dnZhFqYUseOJaCZKWA84dWEsU0Xa0Z057tiGrfPfyIiSn05npJkTesejf88iB
	1i3Q2jmgNbOMT210DihbtE296llmnyGbi4wL40zCHNdm+k+jMxpL2Y7dQWi+bWMM57TK
	lhTvgUhFyGHUwYdgFiwi7G/fWB/joSHhh9MeM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=TWm+bI35reKjfnBHEmOiYVUe/al4UehnBkf2x8BanbXd0XZwQG52PwThSueYtoltMa
	sa/anpIj0B4X8/QkIyKt2yDHYNQUMPgQMZM9wPP9gZfNvpYjMcTNPGZywt5KlOUoT4e6
	yxnb9MCf73NkVhwaM9+dBLLxQs1h0erdvc+R8=
Received: by 10.227.157.17 with SMTP id z17mr328290wbw.122.1283950170851; Wed,
	08 Sep 2010 05:49:30 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.157.145 with HTTP; Wed, 8 Sep 2010 05:49:00 -0700 (PDT)
In-Reply-To: <ED19BDAC-A434-480D-85E9-F9015A29B628@oracle.com>
References: <AANLkTimhnFfOgx1ZhE6z4qYe-3HmB4=mx0jWe_QQ=_9j@mail.gmail.com>
	<ED19BDAC-A434-480D-85E9-F9015A29B628@oracle.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Wed, 8 Sep 2010 18:19:00 +0530
Message-ID: <AANLkTi=4RXARRB18prRfkyCYEeMHXB32gCxmQv8_fv0s@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Questions regarding bzr Install Branch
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
X-List-Received-Date: Wed, 08 Sep 2010 12:49:42 -0000

Sorry for the late reply. How about implementing grub-probe support
for efisys atleast in linux systems. Linux has fairly mature UEFI
support, while FreeBSD and OpenSolaris are set to implement efi
support (in which case grub2 will be their default boot manager). A
new "parttype-guid" search option in grub-probe will allow accurate
search of efisys partition (atleast in a linux system) if possible.

Regarding /proc/efi or /sys/firmware/efi dirs for detecting efi boot
in configure, these dirs exist in case of linux only. I do not know
how FreeBSD or Solaris (or any other *unix OSes) respond to efi boot.
Also a custom grubprefix in grub-install will be great for efi systems
as multiple grub2 folders can coexist in the ESP using grub-install
(although it is not much difficult to manually copy *.mod and *.lst
files to a custom dir in ESP and generating a grub.efi from the BUILD
dir itself).

Regards.

Keshav

On Sat, Sep 4, 2010 at 23:29, Seth Goldberg <seth.goldberg@oracle.com> wrot=
e:
> Hi,
>
> =C2=A0Great question-- the answer is: this will be very OS-specific.
>
> =C2=A0--S
>
> On Sep 4, 2010, at 2:27 AM, "KESHAV P.R." <skodabenz@gmail.com> wrote:
>
>> How to detect whether a system has booted using (U)EFI and if so what
>> is the efi processor arch? This is not only for the grub-install
>> script but also the configure script.
>>
>> If configure is run in a non-Apple UEFI system (mostly x86_64-efi and
>> without bios compatibility) configure still sets up the makefiles as
>> i386-pc. My suggestion would be to test for existence of either
>> /proc/efi dir or /sys/firmware/efi dir to confirm that the kernel has
>> booted in efi. Even if the dir(s) exist(s), I do not know of any way
>> how to detect the booted efi arch (which can be independent of linux
>> kernel arch). =C2=A0My question is if a linux system is booted using gru=
b2
>> efi (arch unknown to the user) and he/she runs configure in that
>> system, is it possible for the configure system to detect the platform
>> (efi) and the efi arch (whatever it is) correctly.
>>
>> If the user runs ./configure in a non-Apple Pure UEFI system it should
>> automatically setup
>>
>> ./configure --with-platform=3Defi --target=3D(detected efi arch)
>>
>> instead of
>>
>> ./configure --with-platform=3Dpc --target-i386
>>
>> which is what happens currently. Another question would be detecting
>> efi boot when "noefi" kernel parameter is used (in which case the
>> /rpoc/efi or /sys/firmware/efi dirs will not exist). In such a cease
>> dmesg output may be useful.
>>
>> Regarding grub-install in install branch, does it detect the efisys
>> partition by checking the partition guids of the device (in case of
>> GPT) or checking for 0xEF type code (in case of MBR) or does it use
>> parted to check for existence of "boot" flag on any partition of a GPT
>> disk and then checking for FAT16/32 FS? I suggest adding guid
>> detection functionality in grub-probe for this purpose as that would
>> be the most accurate way of detecting efisys part (atleast in a GPT
>> disk). Also UEFI spec does not enforce any =C2=A0"only 1 efisys partitio=
n
>> per disk" rule. So if there are multiple FAT32 efisys partitions in a
>> disk, it is better to use the first such partition in the disk for
>> setting grub2 efi.
>>
>> Finally since efi allows multiple bootloaders, apart from the
>> <EFISYS_PART>/EFI/BOOT or <EFISYS_PART>/EFI/GRUB or
>> <EFISYS_PART>/EFI/<VENDOR or DISTRIBUTOR>, I would like to setupgrub2
>> in the following way :-
>>
>> <EFISYS_PART>/EFI/GRUB2 and =C2=A0<EFISYS_PART>/EFI/GRUB2_EXP and such.
>>
>> I suggest a slight modification in grub-install script like below -
>>
>> grub-install --modules=3D"<My list of modules for grub2 efi app>"
>> --root-directory=3D"<EFISYS_PART_MountPoint>"
>> --grub-prefix=3D"/EFI/grub2_Keshav" /dev/sda
>>
>> such that --grub-prefix overrides all grubprefix env variables in the
>> grub-install script and allow the user to specify in which folder in
>> the efisys should grub2 be installed. I may want to install grub2
>> mainline in <EFISYS_PART>/EFI/grub2 and grub2 experimental branch in
>> <EFISYS_PART>/EFI/grub2_exp and the install branch in
>> <EFISYS_PART>/EFI/grub2_ins etc.
>>
>> The current grub-install script sets up grub2 in /boot/grub or
>> /boot/<program_transformed_name>. This --grub-prefix parameter in grub
>> install will enable the grub2 dir naming independent of the renaming
>> if the grub utils according to program_transform_name parameter passed
>> to configure.
>>
>> Regards.
>>
>> Keshav
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

