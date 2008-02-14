Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JPitl-0005vL-RD
	for mharc-grub-devel@gnu.org; Thu, 14 Feb 2008 13:33:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JPitj-0005uZ-St
	for grub-devel@gnu.org; Thu, 14 Feb 2008 13:33:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JPiti-0005uJ-1k
	for grub-devel@gnu.org; Thu, 14 Feb 2008 13:33:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JPith-0005uG-T5
	for grub-devel@gnu.org; Thu, 14 Feb 2008 13:33:25 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JPith-0006M8-Bw
	for grub-devel@gnu.org; Thu, 14 Feb 2008 13:33:25 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JPite-0005ri-Lo
	for grub-devel@gnu.org; Thu, 14 Feb 2008 18:33:22 +0000
Received: from cpe-58-170-108-206.sa.bigpond.net.au ([58.170.108.206])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 14 Feb 2008 18:33:22 +0000
Received: from arthur.marsh by cpe-58-170-108-206.sa.bigpond.net.au with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 14 Feb 2008 18:33:22 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Fri, 15 Feb 2008 04:58:41 +1030
Message-ID: <ksde85-sd6.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
References: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>	<b80f61010802130841l68c25816v9dc37072a462a373@mail.gmail.com>
	<b80f61010802131050j323fd9fek89cf769377ce0ac7@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: cpe-58-170-108-206.sa.bigpond.net.au
User-Agent: Mozilla-Thunderbird 2.0.0.9 (X11/20080110)
In-Reply-To: <b80f61010802131050j323fd9fek89cf769377ce0ac7@mail.gmail.com>
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Starting grub 2 from grub legacy?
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
X-List-Received-Date: Thu, 14 Feb 2008 18:33:28 -0000

ardoRic wrote, on 2008-02-14 05:20:
> Hi.
> 
> I tried it and didn't exactly work.
> 
> the grub entry you are looking for is:
> 
> title Chainload Grub2
> root (hd0,0) # or whatever your root is
> kernel /boot/grub/core.img
> savedefault
> 
> This is what i had before commenting it out, and i tried it out and works.
> 
> Regards,
> Ricardo Silva
> 
> On Feb 13, 2008 4:41 PM, ardoRic <ardoric@gmail.com> wrote:
>> Hello there,
>>
>> running 'dpkg-reconfigure grub-pc' doesnt get you that option back ?
>>
>> Ricardo Silva

I have in /boot/grub/menu.lst for grub-legacy:

[edit]


title           Debian GNU/Linux, kernel 2.6.23 (recovery mode)
root            (hd0,4)
kernel          /boot/vmlinuz-2.6.23 root=/dev/hda5 ro noisapnp single
initrd          /boot/initrd.img-2.6.23
savedefault

title Chainload Grub2
root (hd0,4) # or whatever your root is
kernel /boot/grub/core.img
savedefault

[end quote]

and I get a looping invalid syntax error when I select the "Chainload 
Grub2" option on the grub-legacy menu, but I can load kernels like the 
one listed above alright from grub-legacy.

Could the:

# or whatever your root is

on the same line as:

root (hd0,4)

be the problem?

ls /boot/grub
acorn.mod       gfxterm.mod                     normal.mod
affs.mod        gpt.mod                         pc.mod
amiga.mod       grub.cfg                        play.mod
apple.mod       gzio.mod                        pxeboot.img
bitmap.mod      halt.mod                        raid.mod
blocklist.mod   hello.mod                       reboot.mod
boot.img        help.mod                        reiserfs_stage1_5
boot.mod        hfs.mod                         search.mod
cat.mod         hfsplus.mod                     sfs.mod
_chain.mod      iso9660.mod                     stage1
chain.mod       iso9660_stage1_5                stage2
cmp.mod         jfs.mod                         sun.mod
command.lst     jfs_stage1_5                    terminal.mod
configfile.mod  kernel.img                      terminfo.mod
core.img        _linux.mod                      test.mod
default         linux.mod                       tga.mod
device.map      loopback.mod                    ufs2_stage1_5
diskboot.img    ls.mod                          ufs.mod
e2fs_stage1_5   lvm.mod                         vbeinfo.mod
elf.mod         menu.lst                        vbe.mod
ext2.mod        menu.lst~                       vbetest.mod
fat.mod         menu.lst_backup_by_grub2_prerm  video.mod
fat_stage1_5    minix.mod                       videotest.mod
ffs_stage1_5    minix_stage1_5                  vstafs_stage1_5
font.mod        moddep.lst                      xfs.mod
fshelp.mod      _multiboot.mod                  xfs_stage1_5
fs.lst          multiboot.mod

dpkg -l grub-pc
...
||/ Name           Version        Description
+++-==============-==============-============================================
ii  grub-pc        1.96+20080213- GRand Unified Bootloader, version 2 
(PC/BIOS



