Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVkt4-00018A-QE
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2014 12:53:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48348)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WVkt2-00012V-Cc
	for grub-devel@gnu.org; Thu, 03 Apr 2014 12:53:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WVkt1-0006Tg-1K
	for grub-devel@gnu.org; Thu, 03 Apr 2014 12:53:08 -0400
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:38982
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1WVkt0-0006TW-Rq
	for grub-devel@gnu.org; Thu, 03 Apr 2014 12:53:06 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1WVksz-00056h-QY; Thu, 03 Apr 2014 17:53:05 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1WVkss-0001dp-6R; Thu, 03 Apr 2014 17:52:58 +0100
Date: Thu, 3 Apr 2014 17:52:57 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Prarit Bhargava <prarit@redhat.com>
Subject: Re: [PATCH] Clarify "Press any key to continue..." message
Message-ID: <20140403165257.GU32733@riva.ucam.org>
References: <20140403142317.GT32733@riva.ucam.org>
	<533D912E.6060102@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <533D912E.6060102@redhat.com>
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
X-List-Received-Date: Thu, 03 Apr 2014 16:53:09 -0000

On Thu, Apr 03, 2014 at 12:49:50PM -0400, Prarit Bhargava wrote:
> On 04/03/2014 10:23 AM, Colin Watson wrote:
> > When grub_wait_after_message says "Press any key to continue...", it
> > really means that it will continue anyway after a short delay, but that
> > you can press a key to skip the delay.  Unfortunately, the delay is just
> > long enough that in practice a number of users have time to see it,
> > press a key, and then report a bug saying that their system won't boot
> > without manual intervention, even though it would have booted just fine
> > if they'd left it alone.  Rephrase this message to make it clearer
> > what's really happening.
> 
> I have mixed feelings about changing this message since it is such a
> well known message.  OTOH, I've never really liked it myself.

Surely nobody can really be depending on it; I don't see a problem with
changing that kind of text, in and of itself.

> Maybe a better idea is to do a timeout message
> 
> Press any key for menu (boot will continue in 5 seconds) ...
> Press any key for menu (boot will continue in 4 seconds) ...
> ...
> etc.
> 
> ?

It's not necessarily "for menu" - you get this for errors after a menu
item has been selected too, and then it's just a delay before booting.

Seems like a lot of effort.  The actual delay is 2.5 seconds so a
countdown would look jumpy at the end ...

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

