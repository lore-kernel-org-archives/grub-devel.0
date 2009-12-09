Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIUYa-00050c-2q
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 16:58:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIUYY-00050F-OL
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:58:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIUYT-0004yZ-Ql
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:58:46 -0500
Received: from [199.232.76.173] (port=49381 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIUYT-0004yT-N1
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:58:41 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:48949 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NIUYT-0003oW-7l
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:58:41 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NIUYO-0003Jh-QF
	for grub-devel@gnu.org; Wed, 09 Dec 2009 22:58:38 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NIUYF-0001yr-RI
	for grub-devel@gnu.org; Wed, 09 Dec 2009 22:58:27 +0100
Date: Wed, 9 Dec 2009 22:58:27 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091209215827.GI7093@thorin>
References: <4116f8730912090308r10531d96o62518575120dbcd8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4116f8730912090308r10531d96o62518575120dbcd8@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Easy grub2 installation for non Linux (Windows) systems?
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
X-List-Received-Date: Wed, 09 Dec 2009 21:58:46 -0000

On Wed, Dec 09, 2009 at 10:08:10PM +1100, Nando wrote:
> Hi Grub2 Development team,
> 
> I've worked with a colleague to successfully implement ICHxM SMBUS PLL
> overclocking using grub2 as described here:
> http://forum.notebookreview.com/showthread.php?p=5569693
> 
> This is great as it means an overclocked CPU state from the bootloader,
> providing a somewhat universal solution regardless of operating system being
> used. The module developed 'setfsb.mod' I presume must exist on a Linux
> partition.
> 
> For non Linux users, it is possible to load the grub2 package and modules on
> an ntfs filesystem? If so, is there some easy to follow instructions on how
> to go about doing that?

Hi,

Note that if you combine GRUB with GPLv2-only code, the resulting binaries
aren't legally distributable.  If the copyright holders of this GPLv2 code
did this on purpose to prevent GPLv3 programs from using it, there isn't much
that can be done.

However, chances are they just didn't consider this situation, and it's
probably no problem to them to have these files relicensed to GPLv2-or-later.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


