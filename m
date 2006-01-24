Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F1XHX-0001H9-SM
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2006 18:09:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F1XCa-0003sh-PR
	for grub-devel@gnu.org; Tue, 24 Jan 2006 18:03:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F1XCD-0003HQ-BC
	for grub-devel@gnu.org; Tue, 24 Jan 2006 18:03:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F1XC1-00032x-1w
	for grub-devel@gnu.org; Tue, 24 Jan 2006 18:03:17 -0500
Received: from [66.249.92.196] (helo=uproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F1X9I-0001Hy-KX
	for grub-devel@gnu.org; Tue, 24 Jan 2006 18:00:29 -0500
Received: by uproxy.gmail.com with SMTP id u2so87755uge
	for <grub-devel@gnu.org>; Tue, 24 Jan 2006 15:00:26 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=q7z3XGcbqcT26Wba4xRiV8gE3YPl3Y6EScVTuYWjRmSN/mEKLgC9HefPpc/tr4z3LVk2SBuu4B9RheDrWbHszGpk+84AnFv6SLmjbmlTJd9Y1twpS3LxssQ1P+ahtiz1+hdZKe8AcA/OFw+JNfo1rculePn16zsCSHljSwTSlwQ=
Received: by 10.48.221.19 with SMTP id t19mr2531nfg;
	Tue, 24 Jan 2006 15:00:26 -0800 (PST)
Received: by 10.48.161.6 with HTTP; Tue, 24 Jan 2006 15:00:26 -0800 (PST)
Message-ID: <ef39265d0601241500g4d39a56bwc033109e5bd0df0c@mail.gmail.com>
Date: Tue, 24 Jan 2006 18:00:26 -0500
From: Poe Chen <poe.poechen@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <ef39265d0601241456s78717c2xc858f5434eafba6f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_31740_27848677.1138143626188"
References: <ef39265d0601241456s78717c2xc858f5434eafba6f@mail.gmail.com>
Subject: Successfully boot from a floppy on a GPT partitioned 2.18TB system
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
X-List-Received-Date: Tue, 24 Jan 2006 23:08:54 -0000

------=_Part_31740_27848677.1138143626188
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Just want to report that I've successfully boot from floppy with GRUB
1.92on a GPT partitioned
2.18TB system.

The system is running CentOS 4.2 with latest updates and the RAID is runnin=
g
with 3WARE 9550SX with 8 hard drives/RAID50 configuration.

Here is the partition information:

# parted /dev/sda print
Disk geometry for /dev/sda: 0.000-2288754.000 megabytes
Disk label type: gpt
Minor    Start       End     Filesystem  Name                  Flags
1          0.031    101.972  ext3                              boot
2        101.975   4102.536  ext3
3       4102.537   6149.876  linux-swap
4       6149.876 2288753.983  ext3


GRUB v1.92 source code is downloaded and compile with yacc links to bison
(otherwise the compilation will fail).

grub-install script seems to have an typo.  It looks like in line 213 of
util/i386/pc/grub-install.in, `--modules' should be '--modules' (the back
tick should be just a single quotation mark).

Here is the contents of /boot/grub (it has legacy grub because I don't want
to remove it until I'm sure that v1.92 works with GPT):
ls /boot/grub/
acorn.mod       fat.mod           kernel.img         splash.xpm.gz
affs.mod        fat_stage1_5      _linux.mod         stage1
amiga.mod       ffs_stage1_5      linux.mod          stage2
apple.mod       font.mod          loopback.mod       sun.mod
boot.img        fshelp.mod        ls.mod             terminal.mod
boot.mod        fs.lst            minix.mod          terminfo.mod
cat.mod         gpt.mod           minix_stage1_5     test.mod
_chain.mod      grub.cfg          moddep.lst         timeout.mod
chain.mod       gzio.mod          _multiboot.mod     ufs2_stage1_5
cmp.mod         halt.mod          multiboot.mod      ufs.mod
command.lst     hello.mod         normal.mod         vbeinfo.mod
configfile.mod   help.mod          pc.mod             vbe.mod
core.img        hfs.mod           play.mod           vbetest.mod
default.mod     hfsplus.mod       pxeboot.img        vesafb.mod
device.map      iso9660.mod       reboot.mod          vga.mod
diskboot.img    iso9660_stage1_5  reiserfs_stage1_5  vstafs_stage1_5
e2fs_stage1_5   jfs.mod           search.mod         xfs.mod
ext2.mod        jfs_stage1_5      sfs.mod            xfs_stage1_5


Here is the script that I use to create bootable floppy that supports GPT:

#!/bin/bash

#This will create a GRUB2 boot floppy that supports GPT system:

grub-mkimage -d /boot/grub -v -o /boot/grub/core.img ls ext2 gpt pc linux
_linux boot chain configfile default fshelp help
mke2fs /dev/fd0
mount -o loop -t ext2 /dev/fd0 /mnt/floppy/
mkdir -p /mnt/floppy/boot/grub
cp /boot/grub/boot.img /boot/grub/core.img /boot/grub/*.mod
/mnt/floppy/boot/grub
cp -f /boot/grub/grub.cfg /mnt/floppy/boot/grub
grub-mkdevicemap -m /boot/grub/device.map
grub-setup -d /mnt/floppy/boot/grub -v -r '(fd0)' -m /boot/grub/device.map
'(fd0)'
umount /mnt/floppy


And here is my configuration file:

# grub2 configuration file
#

linux (hd0,1)/vmlinuz-2.6.9-22.0.2.ELsmp ro root=3D/dev/sda2
initrd (hd0,1)/initrd-2.6.9-22.0.2.ELsmp.img
boot


And the device map:

# cat /boot/grub/device.map
(fd0)   /dev/fd0
(hd0)   /dev/sda


It turns out that in regular PC partition table (parted msdos label) (hd0,0=
)
becomes (hd0,1) if you have GPT table partition.

Thanks to all the GRUB developers for this great software!!!  Finally we
have a boot loader that supports GPT!!!!

Let me know if anyone need any other information to get the GPT partitioned
system booted from floppy.


Poe

ps:  I'm adding an entry in the wiki.  Please let me know if it's not
appropriate.

------=_Part_31740_27848677.1138143626188
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<span class=3D"gmail_quote"></span>Just want to report that I've successful=
ly boot from floppy with GRUB 1.92 on a GPT partitioned 2.18TB system.<br><=
br>The system is running CentOS 4.2 with latest updates and the RAID is run=
ning with 3WARE 9550SX with 8 hard drives/RAID50 configuration.
<br><br>Here is the partition information:<br><br># parted /dev/sda print<b=
r>Disk geometry for /dev/sda: 0.000-2288754.000 megabytes<br>Disk label typ=
e: gpt<br>Minor&nbsp;&nbsp;&nbsp; Start&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
 End&nbsp;&nbsp;&nbsp;&nbsp; Filesystem&nbsp; Name&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p; Flags
<br>1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0.031&nbsp;&nbs=
p;&nbsp; 101.972&nbsp; ext3&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; boot<br>2&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; 101.975&nbsp;&nbsp; 4102.536&nbsp; ext3<br>3&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 4102.537&nbsp;&nbsp; 6149.876&nbsp; linu=
x-swap<br>4&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 6149.876 2288753.983&nbsp; =
ext3<br><br><br>GRUB v1.92 source code is downloaded and compile with yacc =
links to bison (otherwise the compilation will fail).
<br><br>grub-install script seems to have an typo.&nbsp; It looks like in l=
ine 213 of util/i386/pc/grub-<a href=3D"http://install.in" target=3D"_blank=
" onclick=3D"return top.js.OpenExtLink(window,event,this)">install.in</a>, =
`--modules' should be '--modules' (the back tick should be just a single qu=
otation mark).
<br><br>Here is the contents of /boot/grub (it has legacy grub because I do=
n't want to remove it until I'm sure that v1.92 works with GPT):<br>ls /boo=
t/grub/<br>acorn.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fat.mod&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; kernel.img&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; splash.xpm.gz

<br>affs.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fat_stage1_5&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; _linux.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; stage1<br>amiga.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ffs_stage1_5=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; linux.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; stage2<br>apple.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
 font.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; loopback.mo=
d&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sun.mod<br>boot.img&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; fshelp.mod
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
ls.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; terminal.mod<br>boot.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fs.l=
st&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; minix.=
mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; terminfo.mod<br>c=
at.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gpt.mod&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; minix_stage1_5&nbsp;&nbsp;&=
nbsp;&nbsp; test.mod<br>_chain.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub.cfg&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; moddep.lst&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
timeout.mod<br>chain.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; gzio.mod&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; _multiboot.mod&nbsp;&nbsp;=
&nbsp;&nbsp; ufs2_stage1_5<br>cmp.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; halt.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; m=
ultiboot.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ufs.mod<br>command.lst&nbsp;&nbs=
p;&nbsp;&nbsp; hello.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; no=
rmal.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vbeinfo.mod<br>con=
figfile.mod

&nbsp; help.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; pc.mo=
d&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; v=
be.mod<br>core.img&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; hfs.mod&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; play.mod&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vbetest.mod<br>default.mod&=
nbsp;&nbsp;&nbsp;&nbsp; hfsplus.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; pxe=
boot.img&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vesafb.mod<br>device.map=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; iso9660.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; reboot.mod

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vga.mod<br>diskboot.img&nb=
sp;&nbsp;&nbsp; iso9660_stage1_5&nbsp; reiserfs_stage1_5&nbsp; vstafs_stage=
1_5<br>e2fs_stage1_5&nbsp;&nbsp; jfs.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp; search.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; xfs.mod<br>ext2.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; jfs=
_stage1_5&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sfs.mod&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; xfs_stage1_5
<br><br><br>Here is the script that I use to create bootable floppy that su=
pports GPT:<br><br>#!/bin/bash<br><br>#This will create a GRUB2 boot floppy=
 that supports GPT system:<br><br>grub-mkimage -d /boot/grub -v -o /boot/gr=
ub/core.img ls ext2 gpt pc linux _linux boot chain configfile default fshel=
p help
<br>mke2fs /dev/fd0<br>mount -o loop -t ext2 /dev/fd0 /mnt/floppy/<br>mkdir=
 -p /mnt/floppy/boot/grub<br>cp /boot/grub/boot.img /boot/grub/core.img /bo=
ot/grub/*.mod /mnt/floppy/boot/grub<br>cp -f /boot/grub/grub.cfg /mnt/flopp=
y/boot/grub
<br>grub-mkdevicemap -m /boot/grub/device.map<br>grub-setup -d /mnt/floppy/=
boot/grub -v -r '(fd0)' -m /boot/grub/device.map '(fd0)'<br>umount /mnt/flo=
ppy<br><br><br>And here is my configuration file:<br><br># grub2 configurat=
ion file
<br>#<br><br>linux (hd0,1)/vmlinuz-2.6.9-22.0.2.ELsmp ro root=3D/dev/sda2<b=
r>initrd (hd0,1)/initrd-2.6.9-22.0.2.ELsmp.img<br>boot<br><br><br>And the d=
evice map:<br><br># cat /boot/grub/device.map<br>(fd0)&nbsp;&nbsp; /dev/fd0=
<br>(hd0)&nbsp;&nbsp; /dev/sda
<br><br><br>It turns out that in regular PC partition table (parted msdos l=
abel) (hd0,0) becomes (hd0,1) if you have GPT table partition.<br><br>Thank=
s to all the GRUB developers for this great software!!!&nbsp; Finally we ha=
ve a boot loader that supports GPT!!!!
<br><br>Let me know if anyone need any other information to get the GPT par=
titioned system booted from floppy.<br><span class=3D"sg"><br><br>Poe<br></=
span><br>ps:&nbsp; I'm adding an entry in the wiki.&nbsp; Please let me kno=
w if it's not appropriate.
<br>


------=_Part_31740_27848677.1138143626188--


