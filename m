Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBEQy-00005Z-BG
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 16:48:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBEQx-000051-1c
	for grub-devel@gnu.org; Mon, 01 Jun 2009 16:48:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBEQs-0008Um-Lb
	for grub-devel@gnu.org; Mon, 01 Jun 2009 16:48:38 -0400
Received: from [199.232.76.173] (port=39521 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBEQs-0008Ug-DZ
	for grub-devel@gnu.org; Mon, 01 Jun 2009 16:48:34 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:47866)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MBEQr-0003eT-Pa
	for grub-devel@gnu.org; Mon, 01 Jun 2009 16:48:34 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MBEQq-00008K-8q
	for grub-devel@gnu.org; Mon, 01 Jun 2009 20:48:32 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MBEQp-0001rm-00; Mon, 01 Jun 2009 21:48:31 +0100
Date: Mon, 1 Jun 2009 21:48:31 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20090601204831.GO7367@riva.ucam.org>
References: <1243863443.11160.10.camel@mj>
	<d7ead6de0906010722r77ccc56fw9931ccc6e234fbba@mail.gmail.com>
	<200906011650.42413.michael@gorven.za.net>
	<d7ead6de0906010759o254ca14fu5b3c1678f7cf1748@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0906010759o254ca14fu5b3c1678f7cf1748@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Mon, 01 Jun 2009 20:48:39 -0000

On Mon, Jun 01, 2009 at 04:59:05PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Mon, Jun 1, 2009 at 4:50 PM, Michael Gorven <michael@gorven.za.net> wrote:
> > I've found Bazaar the nicest to work with out of the major DVCSs. I also think
> > that it has the lowest learning curve from Subversion (e.g. bound branches
> > basically behave like SVN checkouts).
> 
> git has advantage of being supported on savannah

Not that it's really any of my business, but just as a point of
information since you raised this as a point in git's favour over
Bazaar: Bazaar works fine on Savannah too. From another project:

  $ bzr push
  Using saved push location: bzr+ssh://bzr.sv.gnu.org/man-db/trunk

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


