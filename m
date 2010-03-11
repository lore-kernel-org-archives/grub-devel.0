Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NpjoD-0001r0-TK
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2010 09:56:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NpjoC-0001q2-LO
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:56:20 -0500
Received: from [140.186.70.92] (port=55210 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NpjoB-0001ox-IK
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:56:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NpjoA-0004t6-6V
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:56:19 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:55466)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NpjoA-0004sh-1q
	for grub-devel@gnu.org; Thu, 11 Mar 2010 09:56:18 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Npjo8-0002eB-6G
	for grub-devel@gnu.org; Thu, 11 Mar 2010 14:56:16 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Npjo7-0002vN-00; Thu, 11 Mar 2010 14:56:15 +0000
Date: Thu, 11 Mar 2010 14:56:15 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100311145615.GD23806@riva.ucam.org>
References: <3c6a49541003110620q186fca42ka92b66380598194f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3c6a49541003110620q186fca42ka92b66380598194f@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GIT mirror of BZR repo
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
X-List-Received-Date: Thu, 11 Mar 2010 14:56:21 -0000

On Thu, Mar 11, 2010 at 07:50:58PM +0530, KESHAV P.R. wrote:
> Is it possible to update the GIT repo git://repo.or.cz/grub2.git to be
> in sync with BZR repo. Since grub2 changed from svn to bzr it has not
> been updated. BZR is very, very slow to update. It downloads about 3
> MB for very few changes.

The git repository was only used before we switched to bzr.  To my
knowledge, it has not been used since.

> These are the changes that bzr did, for which it downloaded 3 MB of
> data (for what?).

This is a bug in the Savannah hosting service, not in bzr.  A fix for it
appears to be in progress:

  https://savannah.gnu.org/support/?107077

Until this is fixed, if you have difficulty with the download size of
updates, you can use the bzr mirror on Launchpad, which is updated
several times a day:

  https://code.launchpad.net/~vcs-imports/grub/grub2-bzr
  bzr get lp:grub/grub2

> I connect to net using GPRS and I get only about 3-5 kbps speed. It
> took 20 mins to just update from rev 2249 to 2250. What exactly is bzr
> downloading for such a small patch? I used "bzr pull" . Git is much
> faster, it wouldn't take 30 seconds for git to update download and
> update the above patch if grub2 was git repo.

It would if git were artificially limited to an inferior transport
mechanism the way that bzr currently is on Savannah.  Right now, you are
not comparing like with like.  With sftp, bzr basically ends up forced
to redownload much of the branch metadata for every operation; it can do
much, much better with bzr+ssh.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


