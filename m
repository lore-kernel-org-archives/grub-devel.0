Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NjXnC-0005ZK-Fg
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2010 07:53:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NjXnA-0005Ye-Uu
	for grub-devel@gnu.org; Mon, 22 Feb 2010 07:53:41 -0500
Received: from [140.186.70.92] (port=43269 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NjXnA-0005YG-79
	for grub-devel@gnu.org; Mon, 22 Feb 2010 07:53:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjXn9-0003Cp-3K
	for grub-devel@gnu.org; Mon, 22 Feb 2010 07:53:40 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:42037)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjXn8-0003Cl-S0
	for grub-devel@gnu.org; Mon, 22 Feb 2010 07:53:39 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1NjXn7-0008P6-PY; Mon, 22 Feb 2010 12:53:37 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1NjXn7-0007CG-00; Mon, 22 Feb 2010 12:53:37 +0000
Date: Mon, 22 Feb 2010 12:53:37 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Message-ID: <20100222125336.GV4409@riva.ucam.org>
References: <20100210114021.GF4409@riva.ucam.org> <4B7A874F.7010208@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B7A874F.7010208@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Colin King <colin.king@ubuntu.com>
Subject: Re: [PATCH] Trim a few bytes from boot.img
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
X-List-Received-Date: Mon, 22 Feb 2010 12:53:41 -0000

On Tue, Feb 16, 2010 at 12:53:51PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Colin Watson wrote:
> > A while back, I was looking for eight extra bytes in boot.img so that I
> > could put a keyboard modifier check in there, allowing me to avoid
> > printing "GRUB loading" by default, which my boss^3 has been asking me
> > for, without crippling debugging in the process.  I knew I could find a
> > few by shortening error messages (e.g. "Hard Disk" -> "HD"), but I asked
> > Colin King, one of our kernel hackers, if he could find a nicer
> > approach.  He came up with a patch which I massaged a bit into this.
> > What do people think?
> >
> > It seems as if it might be generally useful to have a bit of spare space
> > in here, although I would certainly appreciate it if people didn't use
> > it all at once. ;-)
> 
> Looks goo. Can you merge it into experimental?

Done.  It's /people/cjwatson/trim-boot-img as well.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


