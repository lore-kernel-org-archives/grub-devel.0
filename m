Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Orx2a-00005F-F7
	for mharc-grub-devel@gnu.org; Sat, 04 Sep 2010 14:00:36 -0400
Received: from [140.186.70.92] (port=50102 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Orx2X-0008US-6v
	for grub-devel@gnu.org; Sat, 04 Sep 2010 14:00:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Orx2V-000349-L9
	for grub-devel@gnu.org; Sat, 04 Sep 2010 14:00:32 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:22150)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Orx2V-00032o-Bd
	for grub-devel@gnu.org; Sat, 04 Sep 2010 14:00:31 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o84I0QCM028284
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 4 Sep 2010 18:00:28 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o849LOgD030595 for <grub-devel@gnu.org>; Sat, 4 Sep 2010 18:00:26 GMT
Received: from abhmt012.oracle.com by acsmt354.oracle.com
	with ESMTP id 563566591283623214; Sat, 04 Sep 2010 11:00:14 -0700
Received: from [192.168.2.14] (/74.100.131.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sat, 04 Sep 2010 11:00:14 -0700
References: <AANLkTimhnFfOgx1ZhE6z4qYe-3HmB4=mx0jWe_QQ=_9j@mail.gmail.com>
In-Reply-To: <AANLkTimhnFfOgx1ZhE6z4qYe-3HmB4=mx0jWe_QQ=_9j@mail.gmail.com>
Mime-Version: 1.0 (iPhone Mail 8A306)
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii
Message-Id: <ED19BDAC-A434-480D-85E9-F9015A29B628@oracle.com>
Cc: grub-devel <grub-devel@gnu.org>
X-Mailer: iPhone Mail (8A306)
From: Seth Goldberg <seth.goldberg@oracle.com>
Date: Sat, 4 Sep 2010 10:59:35 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Sat, 04 Sep 2010 18:00:35 -0000

Hi,

  Great question-- the answer is: this will be very OS-specific.

  --S

On Sep 4, 2010, at 2:27 AM, "KESHAV P.R." <skodabenz@gmail.com> wrote:

> How to detect whether a system has booted using (U)EFI and if so what
> is the efi processor arch? This is not only for the grub-install
> script but also the configure script.
> 
> If configure is run in a non-Apple UEFI system (mostly x86_64-efi and
> without bios compatibility) configure still sets up the makefiles as
> i386-pc. My suggestion would be to test for existence of either
> /proc/efi dir or /sys/firmware/efi dir to confirm that the kernel has
> booted in efi. Even if the dir(s) exist(s), I do not know of any way
> how to detect the booted efi arch (which can be independent of linux
> kernel arch).  My question is if a linux system is booted using grub2
> efi (arch unknown to the user) and he/she runs configure in that
> system, is it possible for the configure system to detect the platform
> (efi) and the efi arch (whatever it is) correctly.
> 
> If the user runs ./configure in a non-Apple Pure UEFI system it should
> automatically setup
> 
> ./configure --with-platform=efi --target=(detected efi arch)
> 
> instead of
> 
> ./configure --with-platform=pc --target-i386
> 
> which is what happens currently. Another question would be detecting
> efi boot when "noefi" kernel parameter is used (in which case the
> /rpoc/efi or /sys/firmware/efi dirs will not exist). In such a cease
> dmesg output may be useful.
> 
> Regarding grub-install in install branch, does it detect the efisys
> partition by checking the partition guids of the device (in case of
> GPT) or checking for 0xEF type code (in case of MBR) or does it use
> parted to check for existence of "boot" flag on any partition of a GPT
> disk and then checking for FAT16/32 FS? I suggest adding guid
> detection functionality in grub-probe for this purpose as that would
> be the most accurate way of detecting efisys part (atleast in a GPT
> disk). Also UEFI spec does not enforce any  "only 1 efisys partition
> per disk" rule. So if there are multiple FAT32 efisys partitions in a
> disk, it is better to use the first such partition in the disk for
> setting grub2 efi.
> 
> Finally since efi allows multiple bootloaders, apart from the
> <EFISYS_PART>/EFI/BOOT or <EFISYS_PART>/EFI/GRUB or
> <EFISYS_PART>/EFI/<VENDOR or DISTRIBUTOR>, I would like to setupgrub2
> in the following way :-
> 
> <EFISYS_PART>/EFI/GRUB2 and  <EFISYS_PART>/EFI/GRUB2_EXP and such.
> 
> I suggest a slight modification in grub-install script like below -
> 
> grub-install --modules="<My list of modules for grub2 efi app>"
> --root-directory="<EFISYS_PART_MountPoint>"
> --grub-prefix="/EFI/grub2_Keshav" /dev/sda
> 
> such that --grub-prefix overrides all grubprefix env variables in the
> grub-install script and allow the user to specify in which folder in
> the efisys should grub2 be installed. I may want to install grub2
> mainline in <EFISYS_PART>/EFI/grub2 and grub2 experimental branch in
> <EFISYS_PART>/EFI/grub2_exp and the install branch in
> <EFISYS_PART>/EFI/grub2_ins etc.
> 
> The current grub-install script sets up grub2 in /boot/grub or
> /boot/<program_transformed_name>. This --grub-prefix parameter in grub
> install will enable the grub2 dir naming independent of the renaming
> if the grub utils according to program_transform_name parameter passed
> to configure.
> 
> Regards.
> 
> Keshav
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

