Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdNmX-0005Ag-Ga
	for mharc-grub-devel@gnu.org; Sat, 28 Feb 2009 06:55:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdNmT-00058d-AF
	for grub-devel@gnu.org; Sat, 28 Feb 2009 06:54:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdNmS-000583-Ho
	for grub-devel@gnu.org; Sat, 28 Feb 2009 06:54:56 -0500
Received: from [199.232.76.173] (port=52787 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdNmS-00057u-88
	for grub-devel@gnu.org; Sat, 28 Feb 2009 06:54:56 -0500
Received: from fg-out-1718.google.com ([72.14.220.154]:37970)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LdNmR-0002B1-Hp
	for grub-devel@gnu.org; Sat, 28 Feb 2009 06:54:55 -0500
Received: by fg-out-1718.google.com with SMTP id l27so725371fgb.30
	for <grub-devel@gnu.org>; Sat, 28 Feb 2009 03:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=ej3JgPoIkwYXk1YRl7nTJ/uAAqN4vogLTVu/0S712N4=;
	b=hx7yRR3cs3Cs9rP6gqw4o69sku6xQpiU3SnycvMT/sUkZFjjgyrZGK+QDMZJEDLCrC
	8eQ80D9JdUFSKFVkYM00QYHOt+1X989AyNW8wyA4ffHvJvtf3DizWQREaDGWCG/GFAU1
	Gvj5ANg0o37j+MOK821bN6wwM/2GHDsBL+NcY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=NWzGT4cbofGsAwr1uFtymKOWg65ilGnSoakQeJoqL25mneuwu0zU7pxuwlQp+N1Cey
	lEVUfct9sVGLDxJytxhS447j0fBXf8xYGCrzXfKQWgTqfRamKMoNW5pNNWaJxSNgEQbO
	acQjUOSrSXogIHiddbJpqazZEPZz/JnnG5p9M=
Received: by 10.86.59.2 with SMTP id h2mr5019463fga.30.1235822094089;
	Sat, 28 Feb 2009 03:54:54 -0800 (PST)
Received: from ?192.168.1.25? (165-103.203-62.cust.bluewin.ch [62.203.103.165])
	by mx.google.com with ESMTPS id 12sm4346471fgg.53.2009.02.28.03.54.53
	(version=SSLv3 cipher=RC4-MD5); Sat, 28 Feb 2009 03:54:53 -0800 (PST)
Message-ID: <49A9260E.1020909@gmail.com>
Date: Sat, 28 Feb 2009 12:54:54 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49A50DA2.20604@netsyncro.com> <49A532A3.1090007@gmail.com>
	<20090227210809.GK31629@thorin>
In-Reply-To: <20090227210809.GK31629@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Interesting GSoC project ideas for 09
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
X-List-Received-Date: Sat, 28 Feb 2009 11:54:57 -0000

Robert Millan wrote:
> Seems nice.  Would you be willing to write a summary for these?  Then we
> could add it to grub-soc.html.
Where is this file?
Here is elaborated list:
HID:
-bluetooth keyboard
Often BIOS lacks bluetooth support completely. This means that if 
someone uses bluetooth keyboard he may even need a separate ps/2 or usb 
keyboard just to make his choice in grub. Implementing bluetooth stack 
is a difficult task
-mouse support
This feature isn't something that is really useful. It's actually just 
to make the bootloader nicer. It requires some changes in the grub's 
design to be able to receive output from multiple sources in the same 
time. This architecture change can be reused later for e.g recieving 
input from both keyboard and serial or keyboard+ssh.
More graphics drivers
FS:
-zfs
It's mentionned in original e-mail. ZFS is a filesystem with many 
features absent in classical filesystems, like e.g. snapshotting. It's 
used by Solaris/OpenSolaris and FreeBSD. A port to fuse in linux exists 
but is too slow to consider booting from zfs with linux
-btrfs
A conceptual replacement for ZFS for linux. Contains some features 
absent from both ZFS and classical FS. For more details 
http://btrfs.wiki.kernel.org/index.php/Main_Page
-Hammer (dragonflybsd)
It's a new feature of DragonFlyBSD. I don't know how it is better then 
FFS or ZFS
Network
-TCP/IP
For many netbooting purposes a fairly complete TCP/IP stack is 
necessary. Marco Gerards has some very basic code but said that it 
shouldn't hold anybody interested in TCP/IP back
http://savannah.nongnu.org/projects/lwip/ or freebsd could be the base 
of port. Following protocols need TCP/IP:
-TFTP
TFTP is a UDP-only protocol similar to very basic FTP used to transfer 
kernels and configuration in classical netboot environment
-NFS
NFS is usually used to mount remote root filesystem. Its support in grub 
can facilitate netbooting
-SMB
SMB is the protocol for which it's the easiest to setup a server. 
Windows, MacOS and many linux distribution propose GUI for it. Many 
organisations have an SMB server. Its support can make netbooting as 
trivial as "put this iso into your shared folder"
-FTP, HTTP and DNS
These are the most used protocol for internet servers. It's also heavily 
used to distribute OpenSource software. If grub2 supports at least FTP 
or HTTP and DN,. distributions like ubuntu and debian can put a 
configuration file on their server. Then user can just type
configfile (http,debian.org)/grub.cfg
Then a menu with mirrors will appear (random default selection is very 
useful in this context), after mirrors user can choose a version and/or 
variant. Then grub2 will download corresponding kernel and initrd. In 
this way installation doesn't need anything else then grub2 and internet 
access. No CD burning,...
Wireless stack
Wifi becomes more and more commonplace. If grub2 supports wireless the 
previous scenarios can even be done in wireless environment. IMO target 
cards should be intel and atheros because they have opensource drivers
Firewire
It's sometimes used for external harddrives, however USB2 is much more 
common. However it has an advantage of being symmetric. It means that a 
computer can also present itself as a disk. It's useful for cloning and 
disaster recovery
Scripts:
-Finish scripting engine, loops, functions, pipes,...
Scripting engine is still incomplete
-Runtime autoconfig.
It scans all the drives and creates a list of detected OSes in grub2. 
Very useful for demonstrations and recovery.

Realmode hooks
some tools are able to hook themselves onto bios interrupts to fool 
chainloaded bootloader. This includes map and memdisk. It's also 
possible to put dummies on interrupts under coreboot it may be enough in 
some cases instead of complete SeaBIOS

-- 

Regards
Vladimir 'phcoder' Serbinenko


