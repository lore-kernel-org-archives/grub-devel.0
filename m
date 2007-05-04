Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hk7Ih-0007Bg-Vj
	for mharc-grub-devel@gnu.org; Fri, 04 May 2007 19:35:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hk7Ig-00078r-QH
	for grub-devel@gnu.org; Fri, 04 May 2007 19:34:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hk7If-00074p-BU
	for grub-devel@gnu.org; Fri, 04 May 2007 19:34:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hk7If-00074W-7p
	for grub-devel@gnu.org; Fri, 04 May 2007 19:34:57 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hk7By-0003yh-BL
	for grub-devel@gnu.org; Fri, 04 May 2007 19:28:02 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1Hk7Bw-0004FF-KC; Sat, 05 May 2007 01:28:01 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1Hk7D1-00052N-9F; Sat, 05 May 2007 01:29:07 +0200
Date: Sat, 5 May 2007 01:29:07 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070504232907.GA19279@aragorn>
References: <20070106165916.GA7895@lapse.madduck.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070106165916.GA7895@lapse.madduck.net>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: 381150-forwarded@bugs.debian.org, martin f krafft <madduck@debian.org>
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
X-List-Received-Date: Fri, 04 May 2007 23:34:59 -0000


It seems there are problems with accessing software RAID in devices with
pathnames like /dev/md_d0p1

On Sat, Jan 06, 2007 at 05:59:16PM +0100, martin f krafft wrote:
> 
> grub2 1.95-2 still does not support partitionable arrays:
> 
> [...]
> 
> debian# grub-probe -v /boot
> grub-probe: info: changing current directory to /dev
> grub-probe: info: changing current directory to i2o
> grub-probe: info: changing current directory to ataraid
> grub-probe: info: changing current directory to shm
> grub-probe: info: changing current directory to network
> grub-probe: info: changing current directory to input
> grub-probe: info: changing current directory to cciss
> grub-probe: info: changing current directory to mapper
> grub-probe: info: changing current directory to ida
> grub-probe: info: changing current directory to rd
> grub-probe: info: changing current directory to pts
> cannot find a GRUB drive for md_d0p1.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


