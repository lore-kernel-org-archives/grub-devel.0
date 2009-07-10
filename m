Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MP9n7-0002jo-FT
	for mharc-grub-devel@gnu.org; Fri, 10 Jul 2009 02:41:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MP9n4-0002eP-Lr
	for grub-devel@gnu.org; Fri, 10 Jul 2009 02:41:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MP9mz-0002WC-M3
	for grub-devel@gnu.org; Fri, 10 Jul 2009 02:41:02 -0400
Received: from [199.232.76.173] (port=53218 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MP9mz-0002Vs-FD
	for grub-devel@gnu.org; Fri, 10 Jul 2009 02:40:57 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:46501)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chris@christophersmart.com>) id 1MP9my-00076X-SK
	for grub-devel@gnu.org; Fri, 10 Jul 2009 02:40:57 -0400
Received: by pzk35 with SMTP id 35so478998pzk.14
	for <grub-devel@gnu.org>; Thu, 09 Jul 2009 23:40:54 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.142.12.7 with SMTP id 7mr568237wfl.11.1247208054743; Thu, 09 
	Jul 2009 23:40:54 -0700 (PDT)
Date: Fri, 10 Jul 2009 16:40:54 +1000
Message-ID: <ada98ce0907092340i35509fbdt7d7f7d1014c37789@mail.gmail.com>
From: Chris Smart <mail@christophersmart.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB 1.96 - unknown commands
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
X-List-Received-Date: Fri, 10 Jul 2009 06:41:02 -0000

Hi all,

I'm trying to get GRUB2 to boot on an EFI system (Apple Mac) using
grub.efi and rEFIt as the boot manager.

I have checked GRUB out of svn and built it with the following
commands (on a 32bit Linux operating system):

./configure --with-platform=efi
make
./grub-mkimage -d . -o grub.efi gpt hfsplus fat ext2 normal chain boot
configfile
sudo cp grub.efi *.mod fs.lst command.lst /efi/grub/

Upon a reboot, rEFIt detects the grub.efi and presents the option to boot it.

Without a grub.cfg configuration file, it boots straight to a GRUB
1.96 shell which looks good. There I have the help command and I can
see all the modules I copied across.

I can also boot the kernel and initrd that I want by manually typing
in the "linux", "initrd", and "boot" commands. Nice.

When I boot it with a config file however, it cannot parse the
grub.cfg file and spits out errors about unknown commands.
I am assuming that I have left out a module or something, but for the
life of me I can't work out what I've done wrong!

Here is the simple grub.cfg that I am using:

set timeout=10
set default=0
menuentry "Linux" {
  linux /efi/grub/vmlinuz
  initrd /efi/grub/initrd
}


Here is what happens:

Boot PC to rEFIt
Select grub.efi boot option
Computer says "Starting grub.efi"
Computer goes to GRUB 1.96 shell

GRUB spits out errors:
Unknown command 'menuentry'
Unknown command '}'
Unknown command 'linux'
Unknown command 'initrd'
..and so on.

Once that happens, none of the commands work, even though I'm at the
prompt. It's like the config has broken everything.

Any ideas?

I have seen this post on the mailing list, but it doesn't seem to
match my issue.
"http://lists.gnu.org/archive/html/grub-devel/2009-03/msg00389.html"

Thanks!
Chris


