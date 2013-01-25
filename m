Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TyrSH-0005Gw-JR
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 17:09:01 -0500
Received: from eggs.gnu.org ([208.118.235.92]:48559)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TyrSC-0005Gn-8j
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:09:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TyrSB-0003DX-AZ
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:08:56 -0500
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:33281)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TyrSB-0003DT-69
	for grub-devel@gnu.org; Fri, 25 Jan 2013 17:08:55 -0500
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id DD6CD2374F
	for <grub-devel@gnu.org>; Fri, 25 Jan 2013 17:08:53 -0500 (EST)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 25 Jan 2013 17:08:53 -0500
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 25 Jan 2013 17:08:53 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: SCO Unix
Message-ID: <20130125220853.GL1767@csclub.uwaterloo.ca>
References: <op.wrg22kxixh0hze@dell>
	<20130125215414.GK1767@csclub.uwaterloo.ca>
	<CB60CB1A-B47D-4710-9C7A-BBCC5B3833EE@colorremedies.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CB60CB1A-B47D-4710-9C7A-BBCC5B3833EE@colorremedies.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Fri, 25 Jan 2013 22:09:00 -0000

On Fri, Jan 25, 2013 at 03:06:32PM -0700, Chris Murphy wrote:
> Fedora 15 and older, is GRUB 0.9x, and the grub.conf was manually produced except for the Fedora entries (initially anaconda, and then after that for kernel updates, grubby).
> 
> Fedora 16 and newer, it's GRUB 2, and anaconda calls grub-mkconfig to produce the initial grub.cfg, and uses grubby to add entries for kernel updates.
> 
> So actually I don't understand the question because Fedora itself would not ever have detected another OS. Either it's manually added to grub.conf in the old days, or it's autodetected (or not autodetected) by os-prober via grub-mkconfig on more recent Fedoras.

I suspect your theory is even better than mine was.

-- 
Len Sorensen

