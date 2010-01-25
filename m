Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZWOj-0007fE-Al
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 16:23:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZWOi-0007dU-3R
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:23:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZWOd-0007WS-Si
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:22:59 -0500
Received: from [199.232.76.173] (port=48033 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZWOd-0007WK-QD
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:22:55 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:48391)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NZWOd-000624-IZ
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:22:55 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NZWOc-0006F6-Oh
	for grub-devel@gnu.org; Mon, 25 Jan 2010 21:22:54 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NZWOc-00031d-00; Mon, 25 Jan 2010 21:22:54 +0000
Date: Mon, 25 Jan 2010 21:22:54 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100125212254.GP6676@riva.ucam.org>
References: <3c6a49541001250522m3ae8370fp6efaf8cba788a59e@mail.gmail.com>
	<2e59e6971001251312t36354e3dpeecbfc9fa88a13ee@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2e59e6971001251312t36354e3dpeecbfc9fa88a13ee@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Changes in GRUB help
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
X-List-Received-Date: Mon, 25 Jan 2010 21:23:00 -0000

On Mon, Jan 25, 2010 at 03:12:51PM -0600, richardvoigt@gmail.com wrote:
> On Mon, Jan 25, 2010 at 7:22 AM, KESHAV P.R. <skodabenz@gmail.com> wrote:
> > Yes, the patch definitely works. It is part of Fedora's GRUB2 src-rpm
> > package. But I changed the 10_linux.in file manually before compiling grub2.
> > The strange thing is that even without any initrd line in the menuentry, the
> > Fedora system boots successfully (my guess is that the Fedora's kernel
> > searches for its compatible initramfs file without relying on grub or
> > grub2).
> 
> Linux initramfs is inside the kernel binary, not a separate file, and
> so needs no extra support from the bootloader.

Linux *can* behave this way if you want it to, but most distributions do
not set it up like that.  This mode is usually only used by self-built
kernels, and it's not universal even there since sometimes it's more
convenient to be able to change the initramfs separately.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


