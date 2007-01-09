Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H4KM0-0000KY-DG
	for mharc-grub-devel@gnu.org; Tue, 09 Jan 2007 12:01:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H4KLv-0000KA-OX
	for grub-devel@gnu.org; Tue, 09 Jan 2007 12:01:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H4KLt-0000JB-VM
	for grub-devel@gnu.org; Tue, 09 Jan 2007 12:01:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H4KLs-0000Io-Vs
	for grub-devel@gnu.org; Tue, 09 Jan 2007 12:01:33 -0500
Received: from [66.93.197.194] (helo=wolff.to)
	by monty-python.gnu.org with smtp (Exim 4.52) id 1H4KLs-0004Lr-8U
	for grub-devel@gnu.org; Tue, 09 Jan 2007 12:01:32 -0500
Received: (qmail 14996 invoked by uid 500); 9 Jan 2007 00:25:56 -0000
Date: Mon, 8 Jan 2007 18:25:55 -0600
From: Bruno Wolff III <bruno@wolff.to>
To: grub-devel@gnu.org
Message-ID: <20070109002555.GA14042@wolff.to>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.4.2.1i
Subject: Raid devices not listed in grub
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
X-List-Received-Date: Tue, 09 Jan 2007 17:01:39 -0000

I was trying to see if I could get grub 2 to work with software raid and
found that while grub-setup and grub-install seemed to recognize md
devices and installed grub 2 on the mbr of at least one of the two
drives that are part of the array I was trying to boot, it did not recognize
them during the boot process. Grub would come up in rescue mode and
ls would only list the normal disk partitions. This was still true after
loading the raid module. Since the arrays I have are raid 1, I was able
to load the configfile module and boot up the system.
I used a copy of grub 2 that I downloaded from cvs last night.
I am not sure if this is a bug, or if I just didn't do something right.
I didn't find any examples of how to actually install grub 2 when using
software raid.
The box was a dual athlon with 2 pata disks with multiple partitions and
several raid arrays using raid one between corresponding partitions on
the disks.
The OS I am booting to is Fedora Core 5.

I am interesting in either getting directions on how to properly install
grub 2 on this system, or suggestions for helping debug the problem if it
is an actual error in grub.


