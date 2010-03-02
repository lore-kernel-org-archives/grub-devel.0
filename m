Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NmeJY-0008PR-2K
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2010 21:27:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NmeJW-0008PF-He
	for grub-devel@gnu.org; Tue, 02 Mar 2010 21:27:54 -0500
Received: from [140.186.70.92] (port=45884 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NmeJU-0008P7-No
	for grub-devel@gnu.org; Tue, 02 Mar 2010 21:27:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <sfrase6@comcast.net>) id 1NmeJU-0007K1-Ey
	for grub-devel@gnu.org; Tue, 02 Mar 2010 21:27:52 -0500
Received: from qmta04.westchester.pa.mail.comcast.net ([76.96.62.40]:56394)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <sfrase6@comcast.net>) id 1NmeJU-0007Jv-CD
	for grub-devel@gnu.org; Tue, 02 Mar 2010 21:27:52 -0500
Received: from omta22.westchester.pa.mail.comcast.net ([76.96.62.73])
	by qmta04.westchester.pa.mail.comcast.net with comcast
	id oR1a1d0051ap0As54STrV1; Wed, 03 Mar 2010 02:27:51 +0000
Received: from [192.168.1.8] ([69.248.248.90])
	by omta22.westchester.pa.mail.comcast.net with comcast
	id oSVW1d00B1xm2lR3iSVWz7; Wed, 03 Mar 2010 02:29:30 +0000
From: "Scott C. Frase" <sfrase6@comcast.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1266079556.2506.16.camel@ogre>
References: <1266079556.2506.16.camel@ogre>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 02 Mar 2010 16:27:31 -0500
Message-ID: <1267565251.3363.5.camel@ogre>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.2 (2.28.2-1.fc12) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: long wait to boot kernel with GPT and 4.5TB array
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Mar 2010 02:27:54 -0000

On Sat, 2010-02-13 at 11:45 -0500, Scott C. Frase wrote:
> Hi,
> I'm new to this list with a bit of a problem.  I recently installed
> Fedora 12, x86-64 on my Dell SC1430. I am using a 3ware 9650SE RAID card
> with 4-1.5TB drives attached. The RAID array is partitioned using GPT:
> GNU Parted 1.9.0
> Using /dev/sda
> Welcome to GNU Parted! Type 'help' to view a list of commands.
> (parted) p 
> Model: AMCC 9650SE-4LP DISK (scsi)
> Disk /dev/sda: 4500GB
> Sector size (logical/physical): 512B/512B
> Partition Table: gpt
> 
> Number Start End Size File system Name Flags
> 1 17.9kB 210MB 210MB ext4 boot
> 2 210MB 4500GB 4500GB lvm
> 
> F12 64-bit installs fine. However, when the box boots, the initial grub
> screen loads, goes black and then the system hangs for almost three
> minutes until the kernel starts loading. 

Guys,
To close this thread, I was barking up the wrong tree thinking that this
was a grub problem.  Turns out there was a conflict between my NVidia
8800GT PCIe card and a 3ware 965SE PCIe RAID card.  Once I move the
NVidia to a different slot, the box booted normally.

scott



