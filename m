Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I20j9-0005iY-HH
	for mharc-grub-devel@gnu.org; Sat, 23 Jun 2007 04:12:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I20j6-0005iC-PT
	for grub-devel@gnu.org; Sat, 23 Jun 2007 04:12:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I20j6-0005i0-Fv
	for grub-devel@gnu.org; Sat, 23 Jun 2007 04:12:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I20j6-0005hx-5B
	for grub-devel@gnu.org; Sat, 23 Jun 2007 04:12:12 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I20j5-0006V3-Pg
	for grub-devel@gnu.org; Sat, 23 Jun 2007 04:12:11 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I20j4-00086R-Iu
	for grub-devel@gnu.org; Sat, 23 Jun 2007 10:12:11 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I20kU-0003Bg-4K
	for grub-devel@gnu.org; Sat, 23 Jun 2007 10:13:38 +0200
Date: Sat, 23 Jun 2007 10:13:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070623081338.GB12126@aragorn>
References: <1182532215.5287.12.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1182532215.5287.12.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: GRUB2 configuration problem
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
X-List-Received-Date: Sat, 23 Jun 2007 08:12:12 -0000

On Fri, Jun 22, 2007 at 12:10:15PM -0500, Christopher Barry wrote:
> 
> Hi folks,
> 
> 	I just NetInstalled Debian Lenny, and had to try grub2. I used LVM when
> partitioning, and when it rebooted, the menu came up blank.

It's a known problem (see the mail I just sent about update-grub and LVM).

As a workaround, you can remove the font line from grub.cfg.

> 	I bounced it into KNOPPIX, saw that the mounted partitions were sda1
> and sda5. sda1 (/boot) mounted, sda5 could not, as it was an LVM
> container.
> 
> 	I poked around in the grub directory on sda1 and found grub.cfg.
> Examining this, I could see it was not doing an insmod on the LVM
> module,

You only need the LVM module if /boot is an LVM drive.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


