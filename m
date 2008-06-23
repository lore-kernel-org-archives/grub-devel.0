Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KAkhR-0000L9-1y
	for mharc-grub-devel@gnu.org; Mon, 23 Jun 2008 07:59:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KAkhP-0000KK-7H
	for grub-devel@gnu.org; Mon, 23 Jun 2008 07:59:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KAkhO-0000Jh-31
	for grub-devel@gnu.org; Mon, 23 Jun 2008 07:59:06 -0400
Received: from [199.232.76.173] (port=50094 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KAkhN-0000JY-Ln
	for grub-devel@gnu.org; Mon, 23 Jun 2008 07:59:05 -0400
Received: from mta31.charter.net ([216.33.127.82]:53284)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KAkhN-0002Tr-0H
	for grub-devel@gnu.org; Mon, 23 Jun 2008 07:59:05 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080623115900.GCGS2641.mta31.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Mon, 23 Jun 2008 07:59:00 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080623115900.KQLE4495.aarprv04.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Mon, 23 Jun 2008 07:59:00 -0400
Message-ID: <485F9002.2000704@isaac.cedarswampstudios.org>
Date: Mon, 23 Jun 2008 07:58:58 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>
In-Reply-To: <ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Mon, 23 Jun 2008 11:59:07 -0000

Bean wrote:
> On Sat, Jun 21, 2008 at 1:04 AM, Bean <bean123ch@gmail.com> wrote:
>> Hi,
>>
>> This new patch add the following function to the original x86_64 EFI patch:
>>
>> 1, Fix menu drawing problem
>> It maps the unicode char to EFI char so that the rectangle box is
>> showed properly
>>
>> 2, Handle command line option for chainloader command
>>
>> 3, Add new command appleloader
>> The command is used to enable bios boot in apple's bootcamp, for example
>>
>> boot from legacy mbr:
>> appleloader HD
>> boot
>>
>> boot from legacy cd:
>> appleloader CD
>> boot
>>
>> boot from usb:
>> appleloader USB
>> boot
>>
>> The usb booting may not work in some machine.

I'm not so sure about that syntax.  Is there really only one way to boot 
from HD or USB? (for example I've been storing pc-GRUB2 in fat16 header 
on third partition, not mbr, and rEFIt finds it there).  How does 
Windows do it (can we boot Windows using this)? (even though Apple made 
BootCamp for windows, I don't want to find out personally.)  I guess 
you're stuck with some limitations of the apple bios software?  Also , 
"appleloader CD" makes me think it should be used even for Mac OS X 
boot-CD's, which I doubt it should?

> Hi,
> 
> I also fix a few problem in the linux loader, now it can load both 686
> and x86_64 kernel from 64-bit EFI firmware.

do you mean linux successfully booting, or hanging as before?

> Would someone test it in 32-bit EFI ?

I get an error during `make`, after (from a clean tree)
cvs up; patch -p1 -l < ~/../downloads/efi_5.diff;
./configure --with-platform=efi; make

cat kernel_syms.lst def-normal.lst def-_chain.lst def-chain.lst 
def-_linux.lst def-linux.lst def-cpuid.lst def-halt.lst def-reboot.lst 
def-fshelp.lst def-fat.lst def-ufs.lst def-ext2.lst def-ntfs.lst 
def-ntfscomp.lst def-minix.lst def-hfs.lst def-jfs.lst def-iso9660.lst 
def-xfs.lst def-affs.lst def-sfs.lst def-hfsplus.lst def-reiserfs.lst 
def-cpio.lst def-udf.lst def-afs.lst def-amiga.lst def-apple.lst 
def-pc.lst def-sun.lst def-acorn.lst def-gpt.lst def-raid.lst 
def-lvm.lst def-hello.lst def-boot.lst def-terminal.lst def-ls.lst 
def-cmp.lst def-cat.lst def-echo.lst def-help.lst def-font.lst 
def-search.lst def-test.lst def-loopback.lst def-configfile.lst 
def-terminfo.lst def-blocklist.lst def-hexdump.lst def-elf.lst 
def-gzio.lst def-read.lst def-sleep.lst /dev/null \
	  | mawk -f ./genmoddep.awk und-kernel.lst und-normal.lst 
und-_chain.lst und-chain.lst und-_linux.lst und-linux.lst und-cpuid.lst 
und-halt.lst und-reboot.lst und-fshelp.lst und-fat.lst und-ufs.lst 
und-ext2.lst und-ntfs.lst und-ntfscomp.lst und-minix.lst und-hfs.lst 
und-jfs.lst und-iso9660.lst und-xfs.lst und-affs.lst und-sfs.lst 
und-hfsplus.lst und-reiserfs.lst und-cpio.lst und-udf.lst und-afs.lst 
und-amiga.lst und-apple.lst und-pc.lst und-sun.lst und-acorn.lst 
und-gpt.lst und-raid.lst und-lvm.lst und-hello.lst und-boot.lst 
und-terminal.lst und-ls.lst und-cmp.lst und-cat.lst und-echo.lst 
und-help.lst und-font.lst und-search.lst und-test.lst und-loopback.lst 
und-configfile.lst und-terminfo.lst und-blocklist.lst und-hexdump.lst 
und-elf.lst und-gzio.lst und-read.lst und-sleep.lst > moddep.lst \
	  || (rm -f moddep.lst; exit 1)
grub_pci_make_address in _linux is not defined
make: *** [moddep.lst] Error 1


