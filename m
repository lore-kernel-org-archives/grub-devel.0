Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ip3tr-0003AD-Vk
	for mharc-grub-devel@gnu.org; Mon, 05 Nov 2007 10:30:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ip3tp-0003A1-8F
	for grub-devel@gnu.org; Mon, 05 Nov 2007 10:30:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ip3tn-00039m-Qq
	for grub-devel@gnu.org; Mon, 05 Nov 2007 10:30:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ip3tn-00039j-Kv
	for grub-devel@gnu.org; Mon, 05 Nov 2007 10:29:59 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ip3tn-0002h5-8e
	for grub-devel@gnu.org; Mon, 05 Nov 2007 10:29:59 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Ip3tl-0007n1-0b
	for grub-devel@gnu.org; Mon, 05 Nov 2007 16:29:58 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Ip3tS-0001Ql-9i
	for grub-devel@gnu.org; Mon, 05 Nov 2007 16:29:38 +0100
Date: Mon, 5 Nov 2007 16:29:38 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071105152938.GA5390@thorin>
References: <889302.84369.qm@web56902.mail.re3.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <889302.84369.qm@web56902.mail.re3.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub 2 functionality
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
X-List-Received-Date: Mon, 05 Nov 2007 15:30:01 -0000

On Wed, Oct 31, 2007 at 01:43:19PM -0700, Scott A Tovey wrote:
> Hi,
> 
> I have two questions.
> 
> 1. Will grub2 be taking over the hard drive
> recognition from the BIOS?
> 
> I believe that the Max OS X boots without using
> the BIOS hard drive IO. This allows the OS to
> boot on any hardware regardless of whether the
> BIOS can recognize the entire drive or not.

Work is underway to make GRUB less BIOS-dependant on its disk access
routines (see disk/ata.c, recently committed).  However, you can't
completely do without it since you need to load GRUB itself somehow
and AFAIK a full ATA driver won't fit in the first sector.

If you want to get rid of BIOS completely, look at LinuxBIOS project
instead.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


