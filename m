Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HlK7R-0006qp-Ag
	for mharc-grub-devel@gnu.org; Tue, 08 May 2007 03:28:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HlK7P-0006oM-D1
	for grub-devel@gnu.org; Tue, 08 May 2007 03:28:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HlK7O-0006mq-Mh
	for grub-devel@gnu.org; Tue, 08 May 2007 03:28:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HlK7O-0006ml-L7
	for grub-devel@gnu.org; Tue, 08 May 2007 03:28:18 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HlK0K-0006zq-E0
	for grub-devel@gnu.org; Tue, 08 May 2007 03:21:00 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HlK0H-00066M-Qz; Tue, 08 May 2007 09:20:58 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1HlK1Z-0002U0-Ok; Tue, 08 May 2007 09:22:17 +0200
Date: Tue, 8 May 2007 09:22:17 +0200
From: Robert Millan <rmh@aybabtu.com>
To: =?utf-8?B?U3rDoW50w7MgRMOhbmllbA==?= <dtr@chello.hu>,
	422459-forwarded@bugs.debian.org
Message-ID: <20070508072217.GA9405@aragorn>
References: <20070506064150.4623.60299.reportbug@localhost>
	<handler.422459.B.11784337439723.ack@bugs.debian.org>
	<20070507171054.GA24107@ananasz.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20070507171054.GA24107@ananasz.dyndns.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: grub-devel@gnu.org
Subject: grub2: After current update update-grub messes up device names,
	making the system unbootable.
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
X-List-Received-Date: Tue, 08 May 2007 07:28:19 -0000

On Mon, May 07, 2007 at 07:10:54PM +0200, Szántó Dániel wrote:
> Root partition is /dev/md0.

Ah, you should have mentioned that you're using software RAID or the likes.

RAID is supported but it is not too mature.  Please can you run
"grub-probe -v -t device /boot/grub" and send the output?

I'm also forwarding this to upstream mailing list.  Keep them in CC.

GRUB maintainers: Szántó got /dev/sda1 instead of /dev/md0 when running
grub-probe -t device.

> For clarification I have attached the original and the updated 
> /boot/grub/grub.cfg, with comments cut away, as well as /etc/fstab and 
> /etc/mtab

/etc/fstab and /etc/mtab are not used now, only grub-probe.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


