Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mqn56-0003xw-Fh
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 08:05:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mqn54-0003wC-45
	for grub-devel@gnu.org; Thu, 24 Sep 2009 08:05:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mqn4z-0003sD-NZ
	for grub-devel@gnu.org; Thu, 24 Sep 2009 08:05:49 -0400
Received: from [199.232.76.173] (port=48374 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mqn4z-0003rx-BC
	for grub-devel@gnu.org; Thu, 24 Sep 2009 08:05:45 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45954 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mqn4y-0002xA-Jl
	for grub-devel@gnu.org; Thu, 24 Sep 2009 08:05:44 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mqn4w-0006B9-HJ
	for grub-devel@gnu.org; Thu, 24 Sep 2009 14:05:43 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mqn4t-0001MF-Gw
	for grub-devel@gnu.org; Thu, 24 Sep 2009 14:05:39 +0200
Date: Thu, 24 Sep 2009 14:05:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090924120539.GC4558@thorin>
References: <ad2655cb0909221141p68f765fu7ece1df73eb87fb4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ad2655cb0909221141p68f765fu7ece1df73eb87fb4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub core size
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
X-List-Received-Date: Thu, 24 Sep 2009 12:05:50 -0000

On Tue, Sep 22, 2009 at 07:41:34PM +0100, James Courtier-Dutton wrote:
> Hi,
> 
> I am using grub 2.
> The stage 1 bit of grub, that stores itself in the partition table and
> the following sectors, seems to be quite large.
> I have a HP server system that only has 32 512-bytes sectors free
> before the first partition but the grub core does not fit in there. It
> seems to need more like 64 512-byte sectors.
> 
> Why does grub need so much space on that part of the hard disk ?
> My /boot/grub has been installed on an ext2 partition.
> 
> How difficult would it be to fit the stage 1 into 16384 bytes?
> USB sticks sometimes have similar problems.
> 
> How about two versions of the grub core, one that requires the rest of
> grub to be on an ext2/3 partition, and a larger one that can handle
> other options, e.g. lvm etc.
> Obviously, it is only worth trying that if the ext2 one can get into
> 16384 bytes or 32 sectors.

Did you compile GRUB yourself?

Did you build core.img yourself?  If you did, you should use grub-install
instead.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


