Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NjBq0-0007bw-Jw
	for mharc-grub-devel@gnu.org; Sun, 21 Feb 2010 08:27:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NjBpy-0007bb-KO
	for grub-devel@gnu.org; Sun, 21 Feb 2010 08:27:06 -0500
Received: from [140.186.70.92] (port=33522 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NjBpx-0007bT-SV
	for grub-devel@gnu.org; Sun, 21 Feb 2010 08:27:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjBpx-0006oX-4g
	for grub-devel@gnu.org; Sun, 21 Feb 2010 08:27:05 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:39233)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjBpw-0006oF-W0
	for grub-devel@gnu.org; Sun, 21 Feb 2010 08:27:05 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjBpw-0000c7-2J
	for grub-devel@gnu.org; Sun, 21 Feb 2010 13:27:04 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NjBpv-0006uv-00; Sun, 21 Feb 2010 13:27:03 +0000
Date: Sun, 21 Feb 2010 13:27:03 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100221132703.GR4409@riva.ucam.org>
References: <28516313.21266477214420.JavaMail.root@wombat>
	<4B7FC1E1.9040703@gmail.com>
	<a5d587fb1002210432i4b323661n73c0af39bf933523@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5d587fb1002210432i4b323661n73c0af39bf933523@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [patch] search for partition using GPT GUID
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
X-List-Received-Date: Sun, 21 Feb 2010 13:27:06 -0000

On Sun, Feb 21, 2010 at 01:32:15PM +0100, Michal Suchanek wrote:
> It has been explained that using the NTFS UUID is about equivalent of
> using the volume label. If it is sufficient why are we using UUIDs at
> all? We can use the much more readable labels everywhere and get rid
> of those long and impractical UUIDs completely.

Volume labels (in the general case; I don't know specifically about
NTFS) are set by system administrators by hand.  GRUB cannot assume that
any filesystem has a volume label, or that they don't clash.  (For
example, Red Hat's installer used to have the unwise policy of setting
labels to match the mount point; thus two Red Hat installations on the
same machine would produce label collisions.)

The appropriate policy for use of labels is to permit them to be used
when requested by the system administrator, but not to use them by
default.

I posted an analysis of all the generic available methods for filesystem
identification to debian-boot a while back:

  http://lists.debian.org/debian-boot/2008/12/msg00338.html

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


