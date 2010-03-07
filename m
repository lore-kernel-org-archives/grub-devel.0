Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NoO8f-00028C-3o
	for mharc-grub-devel@gnu.org; Sun, 07 Mar 2010 16:35:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NoO8c-00027X-PU
	for grub-devel@gnu.org; Sun, 07 Mar 2010 16:35:50 -0500
Received: from [140.186.70.92] (port=51883 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NoO8a-00027O-E1
	for grub-devel@gnu.org; Sun, 07 Mar 2010 16:35:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NoO8T-0005Y7-Tx
	for grub-devel@gnu.org; Sun, 07 Mar 2010 16:35:48 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:41439)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NoO8T-0005Xp-OF
	for grub-devel@gnu.org; Sun, 07 Mar 2010 16:35:41 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NoO8R-0002Zf-Sc
	for grub-devel@gnu.org; Sun, 07 Mar 2010 21:35:40 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NoO8Q-0000C9-00; Sun, 07 Mar 2010 21:35:38 +0000
Date: Sun, 7 Mar 2010 21:35:37 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100307213537.GW4409@riva.ucam.org>
References: <0e64124582f7b0f75407b97a98fb788a.squirrel@linuxbsdos.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0e64124582f7b0f75407b97a98fb788a.squirrel@linuxbsdos.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub-devel Digest, Vol 73, Issue 9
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
X-List-Received-Date: Sun, 07 Mar 2010 21:35:51 -0000

On Sun, Mar 07, 2010 at 01:34:15PM -0700, finid@linuxbsdos.com wrote:
> "Encrypted password support, with a new utility `grub-mkpasswd-pbkdf2'."
> 
> Dose this mean that GRUB 1.98 now has support for password-protection (of
> the bootloader), or is this something completely different?

1.97 had basic authentication support, but the password had to be in
cleartext in grub.cfg.  1.98 permits encrypting the password in
grub.cfg.  It's not hooked up for convenient use in grub-mkconfig yet,
so will require some manual work.

For directions on use, see:

  http://grub.enbug.org/Authentication

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


