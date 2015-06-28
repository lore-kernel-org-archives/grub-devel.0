Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z99A6-00056W-EN
	for mharc-grub-devel@gnu.org; Sun, 28 Jun 2015 05:46:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58421)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z99A2-00056O-Ru
	for grub-devel@gnu.org; Sun, 28 Jun 2015 05:46:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z999z-0005Jw-MJ
	for grub-devel@gnu.org; Sun, 28 Jun 2015 05:46:02 -0400
Received: from posta.msw.it ([88.33.124.107]:44669)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z999z-0005Jf-Bl
	for grub-devel@gnu.org; Sun, 28 Jun 2015 05:45:59 -0400
Received: from localhost (localhost [127.0.0.1])
	by posta.msw.it (Postfix) with ESMTP id 0B0AB780ACA
	for <grub-devel@gnu.org>; Sun, 28 Jun 2015 11:45:56 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at posta.msw.it
Received: from posta.msw.it ([127.0.0.1])
	by localhost (posta.msw.it [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id P7t7cb-mgLLA for <grub-devel@gnu.org>;
	Sun, 28 Jun 2015 11:45:49 +0200 (CEST)
Received: by posta.msw.it (Postfix, from userid 33)
	id C263378101B; Sun, 28 Jun 2015 11:45:49 +0200 (CEST)
To: <grub-devel@gnu.org>
Subject: macosx (darwin) fail to boot from Grub2
X-PHP-Originating-Script: 0:main.inc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Sun, 28 Jun 2015 11:45:49 +0200
From: danjde@msw.it
Message-ID: <476fd913934dfcd834c06b8aa9f3046b@msw.it>
X-Sender: danjde@msw.it
User-Agent: Roundcube Webmail/0.7.2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 88.33.124.107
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
X-List-Received-Date: Sun, 28 Jun 2015 09:46:04 -0000

Hi friends,
I've just installed successifully Ubuntu 14.04 on iMac 9.1 (Darwin).

The partitions are so suddivided:


|-EFI-FAT32-|---MAC-HFS+---|--/BOOT-EXT4--|----/ROOT-EXT4----|----/HOME-REISERFS-----|---SWAP---|


On sda is installed rEFIT.
Grub2 is installed on sda3 (/BOOT)

Linux boot correctly from Grub2, MAC not (only from rEFIT). Booting 
from Grub2 MAC, it does't found the system partition.


Here the Grub2 (macosx) entry:


menuentry 'Mac OS X (32 bit) (su /dev/sda2)' --class osx --class darwin 
--class os $menuentry_id_option 'osprober-xnu-32-86296317cf88a9f9'  {
         insmod part_gpt
         insmod hfsplus
         set root='hd0,gpt2'
         if [ x$feature_platform_search_hint = xy ]; then
           search --no-floppy --fs-uuid --set=root --hint-bios=hd0,gpt2 
--hint-efi=hd0,gpt2 --hint-baremetal=ahci0,gpt2  86296317cf88a9f9
         else
           search --no-floppy --fs-uuid --set=root 86296317cf88a9f9
         fi
         load_video
         set do_resume=0
         if [ /var/vm/sleepimage -nt10 / ]; then
            if xnu_resume /var/vm/sleepimage; then
              set do_resume=1
            fi
         fi
         if [ $do_resume = 0 ]; then
            xnu_uuid 86296317cf88a9f9 uuid
            if [ -f /Extra/DSDT.aml ]; then
               acpi -e /Extra/DSDT.aml
            fi
            if [ /kernelcache -nt /System/Library/Extensions ]; then
               xnu_kernel /kernelcache boot-uuid=${uuid} rd=*uuid
            else
               xnu_kernel /mach_kernel boot-uuid=${uuid} rd=*uuid
               if [ /System/Library/Extensions.mkext -nt 
/System/Library/Extensions ]; then
                 xnu_mkext /System/Library/Extensions.mkext
               else
                 xnu_kextdir /System/Library/Extensions
               fi
            fi
            if [ -f /Extra/Extensions.mkext ]; then
               xnu_mkext /Extra/Extensions.mkext
            fi
            if [ -d /Extra/Extensions ]; then
               xnu_kextdir /Extra/Extensions
            fi
            if [ -f /Extra/devprop.bin ]; then
               xnu_devprop_load /Extra/devprop.bin
            fi
            if [ -f /Extra/splash.jpg ]; then
               insmod jpeg
               xnu_splash /Extra/splash.jpg
            fi
            if [ -f /Extra/splash.png ]; then
               insmod png
               xnu_splash /Extra/splash.png
            fi
            if [ -f /Extra/splash.tga ]; then
               insmod tga
               xnu_splash /Extra/splash.tga
            fi
         fi
}



This the two last kernel entry, before it hang:

Waiting for boot volume with UUID 5105a848-08a7-3b8d-aca6-6bb4a78ba26b
Waiting on <dict ID="0"><key>IOProviderClass</key><string 
ID="1">IOResources</string><key>IOResourceMatch</key><string 
ID="2">boot-uuid-media</string></dict>



What do you suggest for make MAC bootable from Grub2?

many many thanks!


