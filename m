Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D0weh-0004dk-HJ
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2005 01:57:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D0wea-0004c9-Cz
	for grub-devel@gnu.org; Tue, 15 Feb 2005 01:57:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D0weS-0004Wp-AU
	for grub-devel@gnu.org; Tue, 15 Feb 2005 01:57:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D0weS-0004Ry-6d
	for grub-devel@gnu.org; Tue, 15 Feb 2005 01:57:40 -0500
Received: from [220.233.48.98] (helo=nelson)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D0vyH-0003gh-M8
	for grub-devel@gnu.org; Tue, 15 Feb 2005 01:14:06 -0500
Received: from sycophant ([192.168.1.243] ident=paul)
	by nelson with smtp (Exim 3.35 #1 (Debian)) id 1D0vyF-0002Aw-00
	for <grub-devel@gnu.org>; Tue, 15 Feb 2005 17:14:03 +1100
Received: by sycophant (sSMTP sendmail emulation);
	Tue, 15 Feb 2005 17:14:02 +1100
From: "Paul" <paul@lookmumnohands.net>
Date: Tue, 15 Feb 2005 17:14:01 +1100
To: grub-devel@gnu.org
Message-ID: <20050215061401.GC16262@lookmumnohands.net>
References: <200502142225.36773.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200502142225.36773.okuji@enbug.org>
User-Agent: Mutt/1.5.6+20040907i
Subject: Re: some design issues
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
X-List-Received-Date: Tue, 15 Feb 2005 06:57:52 -0000

Hi Okuji et al:

> Currently, GRUB 2 uses grub.cfg as the name of a default config file.

I like grub.cnf.

Precedent is often a useful indicator... so I got to wondering what
others had done given similar circumstances...

I had a quick look through the /etc directory on my Debian (sarge)
system, counting the number of occurances of cnf/conf/rc files, using
the following command:
    find /etc/ | grep rc$

Quick summary of what I found:
  rc$: a fair few, including (parts of) X11, Gimp and OpenOffice
  cnf$: only Tex and MySQL on my system
  conf$: lots of stuff... but then again, I am running Linux.

Despite the fact files matching rc$ where quite common, I would steer
away from this choice, simply because rc files are associated with
user-level customization.  GRUB is not exactly user-level and thus is
more suited to a .conf filename.  Of course, the filename must comply
to 8.3 standard, so it seems only a choice of the best filename...

If it were my choice, and I needed an 8.3 filename, I would choose
grub.cnf.  If distributions want to symlink to grub.conf, no worries.
menu.lst is not obvious to me, and for this reason I am forever
double-checking I have the correct name with GRUB legacy.

> But I don't know if grub.cfg is nice.
It isn't.  But I think it is the best name given the requirements.

Cheers,
Paul.


