Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OnpXz-0007fT-9v
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 05:11:59 -0400
Received: from [140.186.70.92] (port=43234 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OnpXv-0007eY-KQ
	for grub-devel@gnu.org; Tue, 24 Aug 2010 05:11:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OnpXt-0007ql-Ec
	for grub-devel@gnu.org; Tue, 24 Aug 2010 05:11:54 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:48018)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OnpXt-0007qY-AH
	for grub-devel@gnu.org; Tue, 24 Aug 2010 05:11:53 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OnpXq-0001bA-83
	for grub-devel@gnu.org; Tue, 24 Aug 2010 09:11:51 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OnpXl-00077q-00; Tue, 24 Aug 2010 10:11:45 +0100
Date: Tue, 24 Aug 2010 10:11:45 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100824091144.GW21862@riva.ucam.org>
References: <AANLkTiks-h0psAB2wE4+4YJEAJTH6yNRs++9k8h=C5XU@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTiks-h0psAB2wE4+4YJEAJTH6yNRs++9k8h=C5XU@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: next release of grub2?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Aug 2010 09:11:57 -0000

On Tue, Aug 24, 2010 at 11:55:43AM +0530, KESHAV P.R. wrote:
> The link for new version
> http://www.gnu.org/software/grub/manual/grub.html#Obtaining-and-Building-GRUB
> - ftp://alpha.gnu.org/gnu/grub/grub-1.98-r2613.tar.gz does not exist.

I noticed this when building that version of the manual, but since we
don't have snapshot tarballs it seems as good a link as any ...

> In my system I manually compile the bzr version but I cannot do the
> same for packaging, I need a release version accoding to Archlinux
> Guidelines.

You're out of luck then, unless you want to roll a tarball manually and
that would be acceptable.  I'm not sure what the 1.99 plans are at this
point - Vladimir?

> The GRUB manual has good info, but only for bios systems. It does not
> talk about compiling and setting up grub2 for efi, coreboot and other
> firmwares grub2 supports. Those info are still available only at
> http://grub.enbug.org . Maybe you guys should move that site to
> http://www.gnu.org/software/grub .

Please propose changes to the GRUB manual as diffs against
docs/grub.texi, if there are things you feel need to be included there.
I've been doing quite a bit of work on it of late, but most of my
experience is on PC BIOS systems and I need assistance from others to
document other platforms effectively.

I don't feel that simply moving the wiki pages to a new location would
be much of an improvement.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

