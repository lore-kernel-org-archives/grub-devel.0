Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T7CAS-0006tD-KR
	for mharc-grub-devel@gnu.org; Thu, 30 Aug 2012 17:20:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36233)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ivowel@gmail.com>) id 1T7CAQ-0006sV-93
	for grub-devel@gnu.org; Thu, 30 Aug 2012 17:20:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ivowel@gmail.com>) id 1T7CAO-000520-3s
	for grub-devel@gnu.org; Thu, 30 Aug 2012 17:20:46 -0400
Received: from mail-ob0-f169.google.com ([209.85.214.169]:36662)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ivowel@gmail.com>) id 1T7CAN-00051w-Pt
	for grub-devel@gnu.org; Thu, 30 Aug 2012 17:20:44 -0400
Received: by obhx4 with SMTP id x4so4875024obh.0
	for <grub-devel@gnu.org>; Thu, 30 Aug 2012 14:20:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	bh=qRNPL0Mjik982z09TT1bo7ZDkFkuHpu/QMtNS1RSCOs=;
	b=tuOO07A38IFjckD04JuumncjIFxG79pa+0MmmQy4lbXiHSHIzRIaXfvhhLJpaZH5h6
	d5l9Bn9dTSGj8qCddDn0w6gs+rIgpLJboXu1VTFariW8cgvGXxy+Axpes/357287GmFw
	KzD7Y/kAFuIvUQSDh0G8cdjfW+Ejjez8NqzpghY+sYpxMxBS/iaULVvTDdXfmqiePZ4N
	mWePBGz0vyi6+usyEzxJ1apPTu6tXR6Bt/9qnpfvBptrrxEMcgf3vDL99F8fIhUVSLKq
	lMhNxC4pWrHg1P8HFvDYtLN32cCK48wL+TVsJv7PHDdWif8OM2ue/G6IJ3VLneyc4+To
	a3uQ==
Received: by 10.60.172.49 with SMTP id az17mr2781290oec.44.1346361642914; Thu,
	30 Aug 2012 14:20:42 -0700 (PDT)
MIME-Version: 1.0
Sender: ivowel@gmail.com
Received: by 10.182.65.106 with HTTP; Thu, 30 Aug 2012 14:20:22 -0700 (PDT)
From: ivo welch <ivo.welch@gmail.com>
Date: Thu, 30 Aug 2012 14:20:22 -0700
X-Google-Sender-Auth: WBjqQC_HEpuZO62IA0mIX7TPxHA
Message-ID: <CAPr7RtUCLRh3BNzu7kC=0wOivUVgDYee6AttYVic-PKq3eh-wg@mail.gmail.com>
Subject: chained grub2 derivative bootauto system
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=bcaec54c548877139e04c8823f3c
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
X-List-Received-Date: Thu, 30 Aug 2012 21:20:47 -0000

--bcaec54c548877139e04c8823f3c
Content-Type: text/plain; charset=ISO-8859-1

dear grub2 developers:

I have wrestled often with the problems of setting up grub2 on new systems.
  I know booting is a low-level science in itself, so I don't dare to
pretend that I know anything.  but I wanted to put up a small starting
bounty of $500 for a grub2 derivative  type of boot loader, to be made
available GPL, of course, in the main linux distributions (such as ubuntu)
if one knowledgeable developer finds this interesting.


from the user perspective, this booting system should work as follows:

if the user holds any key during the boot process, the new "B" loader (call
it bootauto.bin) would scan all available partitions for bootable systems
(such as Windows, linux, freebsd, etc.) and all root partitions for *.iso
files, and present the user with a list of what it found where, and put the
default selection line on the OS that was most recently booted.  the user
should be able to select one of these, and then proceed booting from them.
 the user presumably could also enter command line options at this stage,
choose a common option (such as "rescue", "single user", or "single user
read-only"), or possibly see all kernels, including older ones.
 bootauto.bin obviously needs a whole lot more intelligence at boot time
than what grub2 has.

if the user does not hold down a key, then bootauto.bin would boot whatever
it booted last, without delay.

the setup is similar to an OSX boot, where holding down an "ALT" key
presents all bootable OS's that are found.

there would be no more grub configuration files, grub-install commands,
etc.  bootauto.bin would do it all.  bootauto.bin would presumably always
reside in a fixed spot, such as /bootauto.bin, and all that the boot sector
would have to do would be to find it and pass control to it.

from a user perspective, creating live USB flash sticks with multiple OS's,
or booting from another hard disk now becomes much simpler.  end users only
need to connect the bootable device or connect USB stick with a couple of
ISOs on them, and it just works.

the system-wide first-time installation of the bootloader would consist of
one command that copies the bootauto.bin file to a designated partition and
writes the bootsector.  "bootauto-install /dev/sda /mnt/sda1" would install
the boot sector on /dev/sda that chain loads the B loader bootauto.bin on
mnt/sda1/bootauto.bin (whatever file system /mnt/sda1/ uses; could be ntfs,
ext4, etc).  the only error should be that /mnt/sda1 cannot be written.  no
mysterious chroots, no --binds, no uuid's, no grub configuration file
consultation.  no problems if disks get rearranged on the next boot. simple.

it doesn't have to work on legacy systems more than 5 years old, either.
 this is to move forward. /bootauto.bin can be big.


if interested, send me a personal email, please.  I will pay upon
completion (or put it into an escrow account at the FSF or another
reasonable place).  maybe some others will supplement the funding---I know
that $500 won't pay for it all.  I just wanted to start the ball rolling,
and put my money where my mouth is.

sincerely,

/iaw
----
Ivo Welch (ivo.welch@gmail.com)

--bcaec54c548877139e04c8823f3c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div><br></div><div>dear grub2 developers:</div><div><br></div><div>I have =
wrestled often with the problems of setting up grub2 on new systems. =A0=A0=
I know booting is a low-level science in itself, so I don&#39;t dare to pre=
tend that I know anything. =A0but I wanted to=A0put up a small starting bou=
nty of $500 for a grub2 derivative =A0type of boot loader, to be made avail=
able GPL, of course, in the main linux distributions (such as ubuntu) if on=
e knowledgeable developer finds this interesting.</div>

<div><br></div><div><br></div><div>from the user perspective, this booting =
system should work as follows:</div><div><br></div><div>if the user holds a=
ny key during the boot process, the new &quot;B&quot; loader (call it boota=
uto.bin) would scan all available partitions for bootable systems (such as =
Windows, linux, freebsd, etc.) and all root partitions for *.iso files, and=
 present the user with a list of what it found where, and put the default s=
election line on the OS that was most recently booted. =A0the user should b=
e able to select one of these, and then proceed booting from them. =A0the u=
ser presumably could also enter command line options at this stage, choose =
a common option (such as &quot;rescue&quot;, &quot;single user&quot;, or &q=
uot;single user read-only&quot;), or possibly see all kernels, including ol=
der ones. =A0bootauto.bin obviously needs a whole lot more intelligence at =
boot time than what grub2 has.</div>

<div><br></div><div>if the user does not hold down a key, then bootauto.bin=
 would boot whatever it booted last, without delay.</div><div><br></div><di=
v>the setup is similar to an OSX boot, where holding down an &quot;ALT&quot=
; key presents all bootable OS&#39;s that are found.</div>

<div><br></div><div><div>there would be no more grub configuration files, g=
rub-install commands, etc. =A0bootauto.bin would do it all. =A0bootauto.bin=
 would presumably always reside in a fixed spot, such as /bootauto.bin, and=
 all that the boot sector would have to do would be to find it and pass con=
trol to it.</div>

</div><div><br></div><div>from a user perspective, creating live USB flash =
sticks with multiple OS&#39;s, or booting from another hard disk now become=
s much simpler. =A0end users only need to connect the bootable device or co=
nnect USB stick with a couple of ISOs on them, and it just works.</div>

<div><br></div><div>the system-wide first-time installation of the bootload=
er would consist of one command that copies the bootauto.bin file to a desi=
gnated partition and writes the bootsector. =A0&quot;bootauto-install /dev/=
sda /mnt/sda1&quot; would install the boot sector on /dev/sda that chain lo=
ads the B loader bootauto.bin on mnt/sda1/bootauto.bin (whatever file syste=
m /mnt/sda1/ uses; could be ntfs, ext4, etc). =A0the only error should be t=
hat /mnt/sda1 cannot be written. =A0no mysterious chroots, no --binds, no u=
uid&#39;s, no grub configuration file consultation. =A0no problems if disks=
 get rearranged on the next boot. simple.</div>

<div><br></div><div>it doesn&#39;t have to work on legacy systems more than=
 5 years old, either. =A0this is to move forward. /bootauto.bin can be big.=
</div><div><br></div><div><br></div><div>if interested, send me a personal =
email, please. =A0I will pay upon completion (or put it into an escrow acco=
unt at the FSF or another reasonable place). =A0maybe some others will supp=
lement the funding---I know that $500 won&#39;t pay for it all. =A0I just w=
anted to start the ball rolling, and put my money where my mouth is.</div>

<div><br></div><div>sincerely,</div><div><br></div><div>/iaw</div>----<br>I=
vo Welch (<a href=3D"mailto:ivo.welch@gmail.com" target=3D"_blank">ivo.welc=
h@gmail.com</a>)<br><br>

--bcaec54c548877139e04c8823f3c--

