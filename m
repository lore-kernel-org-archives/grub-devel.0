Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Orp23-0003IL-7y
	for mharc-grub-devel@gnu.org; Sat, 04 Sep 2010 05:27:31 -0400
Received: from [140.186.70.92] (port=42840 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Orp1z-0003IA-Os
	for grub-devel@gnu.org; Sat, 04 Sep 2010 05:27:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Orp1y-0002lR-Lj
	for grub-devel@gnu.org; Sat, 04 Sep 2010 05:27:27 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:46483)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Orp1y-0002lN-Hg
	for grub-devel@gnu.org; Sat, 04 Sep 2010 05:27:26 -0400
Received: by wyb36 with SMTP id 36so3181687wyb.0
	for <grub-devel@gnu.org>; Sat, 04 Sep 2010 02:27:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=QUt2VCeGZQpBA+LphPjEfWxmrQz29jVY1Taiaw08jjg=;
	b=LeUh+R91cnqFt8jeImt7ZTYiuhAKQy9XRABOKA7e2FTQyVxbhSuVuZJD2OA6Atf1Lq
	YGdfmRVgDEhMMIJd98huDu8VRNBvVK7aWu1RHw2bfxe6tNpU+e05R2E4B9yONkH3b9DZ
	9eFIcyvqqn+hQcCh1uUJMDCIqzBvuwEfQ/2HE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=n+5RyA9uvmYVesb4WCt7lxEAzCZOBX/MFeZSG2ivag8BOADmZa4ECyptz0LybWZbti
	pfrKGFEH3tcLzydDLubmF4MFeVPLnohAadj96S85nmIxFyfMAEbKaXismGgUjxLSk242
	xpXd0ZrKK8isDGTzZSdwEJXvv0UJOs2wYYBmQ=
Received: by 10.227.145.148 with SMTP id d20mr684954wbv.117.1283592445281;
	Sat, 04 Sep 2010 02:27:25 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Sat, 4 Sep 2010 02:27:05 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sat, 4 Sep 2010 14:57:05 +0530
Message-ID: <AANLkTimhnFfOgx1ZhE6z4qYe-3HmB4=mx0jWe_QQ=_9j@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Questions regarding bzr Install Branch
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
X-List-Received-Date: Sat, 04 Sep 2010 09:27:29 -0000

How to detect whether a system has booted using (U)EFI and if so what
is the efi processor arch? This is not only for the grub-install
script but also the configure script.

If configure is run in a non-Apple UEFI system (mostly x86_64-efi and
without bios compatibility) configure still sets up the makefiles as
i386-pc. My suggestion would be to test for existence of either
/proc/efi dir or /sys/firmware/efi dir to confirm that the kernel has
booted in efi. Even if the dir(s) exist(s), I do not know of any way
how to detect the booted efi arch (which can be independent of linux
kernel arch).  My question is if a linux system is booted using grub2
efi (arch unknown to the user) and he/she runs configure in that
system, is it possible for the configure system to detect the platform
(efi) and the efi arch (whatever it is) correctly.

If the user runs ./configure in a non-Apple Pure UEFI system it should
automatically setup

./configure --with-platform=efi --target=(detected efi arch)

instead of

./configure --with-platform=pc --target-i386

which is what happens currently. Another question would be detecting
efi boot when "noefi" kernel parameter is used (in which case the
/rpoc/efi or /sys/firmware/efi dirs will not exist). In such a cease
dmesg output may be useful.

Regarding grub-install in install branch, does it detect the efisys
partition by checking the partition guids of the device (in case of
GPT) or checking for 0xEF type code (in case of MBR) or does it use
parted to check for existence of "boot" flag on any partition of a GPT
disk and then checking for FAT16/32 FS? I suggest adding guid
detection functionality in grub-probe for this purpose as that would
be the most accurate way of detecting efisys part (atleast in a GPT
disk). Also UEFI spec does not enforce any  "only 1 efisys partition
per disk" rule. So if there are multiple FAT32 efisys partitions in a
disk, it is better to use the first such partition in the disk for
setting grub2 efi.

Finally since efi allows multiple bootloaders, apart from the
<EFISYS_PART>/EFI/BOOT or <EFISYS_PART>/EFI/GRUB or
<EFISYS_PART>/EFI/<VENDOR or DISTRIBUTOR>, I would like to setupgrub2
in the following way :-

 <EFISYS_PART>/EFI/GRUB2 and  <EFISYS_PART>/EFI/GRUB2_EXP and such.

I suggest a slight modification in grub-install script like below -

grub-install --modules="<My list of modules for grub2 efi app>"
--root-directory="<EFISYS_PART_MountPoint>"
--grub-prefix="/EFI/grub2_Keshav" /dev/sda

such that --grub-prefix overrides all grubprefix env variables in the
grub-install script and allow the user to specify in which folder in
the efisys should grub2 be installed. I may want to install grub2
mainline in <EFISYS_PART>/EFI/grub2 and grub2 experimental branch in
<EFISYS_PART>/EFI/grub2_exp and the install branch in
<EFISYS_PART>/EFI/grub2_ins etc.

The current grub-install script sets up grub2 in /boot/grub or
/boot/<program_transformed_name>. This --grub-prefix parameter in grub
install will enable the grub2 dir naming independent of the renaming
if the grub utils according to program_transform_name parameter passed
to configure.

Regards.

Keshav

