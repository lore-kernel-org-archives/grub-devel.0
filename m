Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hl9Tz-0007up-NJ
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 16:06:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hl9Ty-0007ud-Gw
	for grub-devel@gnu.org; Mon, 07 May 2007 16:06:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hl9Tx-0007uF-61
	for grub-devel@gnu.org; Mon, 07 May 2007 16:06:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hl9Tw-0007u4-Vz
	for grub-devel@gnu.org; Mon, 07 May 2007 16:06:53 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hl9Mt-0001Db-Pg
	for grub-devel@gnu.org; Mon, 07 May 2007 15:59:36 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hl9Ms-0000Se-Ec
	for grub-devel@gnu.org; Mon, 07 May 2007 21:59:34 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Hl9O7-0004nx-8g
	for grub-devel@gnu.org; Mon, 07 May 2007 22:00:51 +0200
Date: Mon, 7 May 2007 22:00:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070507200050.GB3143@aragorn>
References: <20070106165916.GA7895@lapse.madduck.net>
	<20070504232907.GA19279@aragorn>
	<200705072103.49360.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200705072103.49360.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: Bug#381150: still not able to handle partitionable arrays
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
X-List-Received-Date: Mon, 07 May 2007 20:06:54 -0000

On Mon, May 07, 2007 at 09:03:48PM +0200, Yoshinori K. Okuji wrote:
> On Saturday 05 May 2007 01:29, Robert Millan wrote:
> > It seems there are problems with accessing software RAID in devices with
> > pathnames like /dev/md_d0p1
> 
> Is there any specification about device names on Linux? I have been seeing 
> Linux adding more and more new inconsistent device names for years, and it 
> seems to be no end in this game.

Not that I know of.  But a few days ago I was toying with the idea that grub
could theoreticaly become device path agnostic.  Maybe this doesn't apply to
specific things like software RAID / LVM, but for most weird devices it's
probably feasible.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


