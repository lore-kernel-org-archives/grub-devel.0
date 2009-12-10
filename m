Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIXJi-0007Lp-RW
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 19:55:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIXJg-0007Kr-NI
	for grub-devel@gnu.org; Wed, 09 Dec 2009 19:55:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIXJb-0007IW-6P
	for grub-devel@gnu.org; Wed, 09 Dec 2009 19:55:35 -0500
Received: from [199.232.76.173] (port=35534 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIXJa-0007IG-Vf
	for grub-devel@gnu.org; Wed, 09 Dec 2009 19:55:31 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43833 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NIXJa-0003Iu-GM
	for grub-devel@gnu.org; Wed, 09 Dec 2009 19:55:30 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NIXJY-0003lb-Q3
	for grub-devel@gnu.org; Thu, 10 Dec 2009 01:55:29 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NIXJX-00043a-D8
	for grub-devel@gnu.org; Thu, 10 Dec 2009 01:55:27 +0100
Date: Thu, 10 Dec 2009 01:55:27 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091210005527.GB15546@thorin>
References: <20091207142806.GB6439@riva.ucam.org>
	<20091207172522.GA31361@riva.ucam.org>
	<20091209214915.GF7093@thorin>
	<20091209230443.GH6439@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091209230443.GH6439@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Dynamic device.map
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
X-List-Received-Date: Thu, 10 Dec 2009 00:55:36 -0000

On Wed, Dec 09, 2009 at 11:04:43PM +0000, Colin Watson wrote:
> 
> I'm trying to figure out how to make Debian's grub-installer operate
> without a device.map; it has various legacy bits and pieces that need
> conversion, and I'm working on these.
> 
> Along the way, though, I noticed that grub-install still unconditionally
> creates a device.map. This seems likely to become confusing if devices
> are changing around a lot, since it's never updated. I'd like to get to
> the point where it doesn't do this by default. How about we add support
> for an option to disable this, and make grub-installer and the Debian
> maintainer scripts pass it once they're ready? Some time later, we can
> flip the default value.

Why is this option necessary?  If we removed automated generation of
device.map, user can still call grub-mkdevicemap manually.

But first we'd need to figure out what we do with the "set root=xxx"
backward compatibility hack.  Has it been a while long enough that
we can remove support for GRUB installs that didn't come with UUID
support?

If we don't do anything on grub-mkconfig side and remove device.map, we'll
end up with things like "set root=(/dev/sda1)" which is not just useless
but also utterly confusing.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


