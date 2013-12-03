Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vnp1i-0007bF-KS
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2013 07:24:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41263)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vnp1c-0007Qc-39
	for grub-devel@gnu.org; Tue, 03 Dec 2013 07:24:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vnp1X-0002gt-3O
	for grub-devel@gnu.org; Tue, 03 Dec 2013 07:24:24 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:44030
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vnp1W-0002gj-UT
	for grub-devel@gnu.org; Tue, 03 Dec 2013 07:24:19 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1Vnp1V-0002oz-Om
	for grub-devel@gnu.org; Tue, 03 Dec 2013 12:24:17 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vnp1U-0004kX-IN
	for grub-devel@gnu.org; Tue, 03 Dec 2013 12:24:16 +0000
Date: Tue, 3 Dec 2013 12:24:15 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: GIT workflow
Message-ID: <20131203122415.GB7810@riva.ucam.org>
References: <527FBC01.5010509@gmail.com> <5284CE0A.6090703@peda.net>
	<20131125222642.0f84c87b@opensuse.site>
	<CAEaD8JO4cNnvkA4J3Cvj2Wxn_rzXaK=LNZEjn+TQhw8ONg4iBw@mail.gmail.com>
	<20131128212636.61e5bbbe@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20131128212636.61e5bbbe@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Dec 2013 12:24:28 -0000

On Thu, Nov 28, 2013 at 09:26:36PM +0400, Andrey Borzenkov wrote:
> В Thu, 28 Nov 2013 07:45:00 +0100
> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> пишет:
> > I don't like the idea of double work to essentially have 2 commit messages.
> > But it's possible to remove Changelog file. I'd like to know if any other
> > major gnu projects made the move.
> 
> Oh, I did not dare to ask but if you mention it :)
> 
> Yes, ChangeLog is the major source of merge conflicts and makes it
> impossible to cleanly cherry-pick patches for package maintenance.

gnulib (which we're already using elsewhere) has a "gitlog-to-changelog"
module that allows you to autogenerate ChangeLog; basically we'd move
ChangeLog to ChangeLog-2013 and then add a dist-hook that autogenerates
everything after that.  I quite like that approach, and it's used by
major GNU projects such as coreutils and diffutils.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

