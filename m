Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVlAY-00009u-0t
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2014 13:11:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55346)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WVlAW-00009D-3u
	for grub-devel@gnu.org; Thu, 03 Apr 2014 13:11:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WVlAV-0004n2-54
	for grub-devel@gnu.org; Thu, 03 Apr 2014 13:11:12 -0400
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:39792
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WVlAU-0004mw-V1
	for grub-devel@gnu.org; Thu, 03 Apr 2014 13:11:11 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1WVlAT-0007nz-KQ; Thu, 03 Apr 2014 18:11:10 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1WVlAR-0001kM-MZ; Thu, 03 Apr 2014 18:11:07 +0100
Date: Thu, 3 Apr 2014 18:11:06 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Prarit Bhargava <prarit@redhat.com>
Subject: Re: [PATCH] Clarify "Press any key to continue..." message
Message-ID: <20140403171106.GV32733@riva.ucam.org>
References: <20140403142317.GT32733@riva.ucam.org>
	<533D912E.6060102@redhat.com>
	<20140403165257.GU32733@riva.ucam.org>
	<533D92F2.1000602@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <533D92F2.1000602@redhat.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Thu, 03 Apr 2014 17:11:13 -0000

On Thu, Apr 03, 2014 at 12:57:22PM -0400, Prarit Bhargava wrote:
> On 04/03/2014 12:52 PM, Colin Watson wrote:
> > On Thu, Apr 03, 2014 at 12:49:50PM -0400, Prarit Bhargava wrote:
> >> I have mixed feelings about changing this message since it is such a
> >> well known message.  OTOH, I've never really liked it myself.
> > 
> > Surely nobody can really be depending on it; I don't see a problem with
> > changing that kind of text, in and of itself.
> 
> Yeah ... but it is one of those things like the NMI dazed and confused message.
>  Everyone knows about it, everyone agrees it could be better, but no one wants
> to change it because so much open documentation references it.
> 
> Try googling linux + "Press any key to continue" and you'll see what I mean.

Of the first two pages of hits, only two relate to GRUB 2; and given
that there's still another instance of "Press any key to continue" in
the code, even those might not be relevant.

Anyway, I really don't think this is at all important given that most of
those hits are not exactly very informative anyway, and we should not
shy away from improving messages just because people have made terrible
attempts to explain what's going on with a previous version of the
message with an open-ended set of causes.

> > It's not necessarily "for menu" - you get this for errors after a menu
> > item has been selected too, and then it's just a delay before booting.
> 
> Hmm ... really?  After a menu item has been selected?  I've never done that before.

Yes; for instance save_env in a menu item when /boot isn't writeable by
GRUB will do it.

> > Seems like a lot of effort.  The actual delay is 2.5 seconds so a
> > countdown would look jumpy at the end ...
> 
> Just do a countdown and change the delay to an even 3 seconds.  Who is really
> going to care about a 1/2 second?

I don't think a countdown is necessary here, so I'm not going to spend
time writing code for it.  But of course you're free to do so ...

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

