Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VLWUp-0005c3-E4
	for mharc-grub-devel@gnu.org; Mon, 16 Sep 2013 06:57:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54775)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VLWUn-0005bt-3T
	for grub-devel@gnu.org; Mon, 16 Sep 2013 06:57:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VLWUm-0000te-38
	for grub-devel@gnu.org; Mon, 16 Sep 2013 06:57:33 -0400
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:38296
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VLWUl-0000tV-TG
	for grub-devel@gnu.org; Mon, 16 Sep 2013 06:57:32 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1VLWUk-0005Dz-HG; Mon, 16 Sep 2013 11:57:30 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1VLWUj-0000xD-Fp; Mon, 16 Sep 2013 11:57:29 +0100
Date: Mon, 16 Sep 2013 11:57:28 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Yang Bai <hamo.by@gmail.com>
Subject: Re: [RFC] [PATCH] Allow user defined key to interupt sleep command
Message-ID: <20130916105728.GE32337@riva.ucam.org>
References: <CAO_0yfO+S5+2jjHZGe1Uh9Q4Nw+t+tx1iLWTWm9M0ZhL0yJSWg@mail.gmail.com>
	<20130916092625.GA1803@riva.ucam.org>
	<CAO_0yfOE=Ep9ErTKxYUPVzzLRn7JSGhQ4p7vjajFcHOTLw3e2w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO_0yfOE=Ep9ErTKxYUPVzzLRn7JSGhQ4p7vjajFcHOTLw3e2w@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Sep 2013 10:57:34 -0000

On Mon, Sep 16, 2013 at 06:46:47PM +0800, Yang Bai wrote:
> On Mon, Sep 16, 2013 at 5:26 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> > On Mon, Sep 16, 2013 at 04:49:46PM +0800, Yang Bai wrote:
> >> At now, sleep --interruptible 3 can only be interupted by ESC key.
> >> With this patch, we can special a key such as sleep --interruptible
> >> f10 3 and we can type F10 to interrupt the sleep. This can work as a
> >> hotkey handler.
> >
> > This patch still duplicates key aliases from
> > grub-core/commands/menuentry.c, only it's slightly out of sync and has
> > its table in a different order for no discernible reason.  This is an
> > excellent illustration of why that table should be in only one place in
> > the source code.
>
> What about moving this table out of the commands/menuentry.c and put
> it into include/grub/term.h as a map from key's name to GRUB_KEY_CODE?
> And every code uses this struct just include this header.

That's not quite how C works.  The storage for the struct has to live in
the kernel (probably unacceptable) or in some module.

(Or it could be a #define expanded in a couple of places to instantiate
the storage in multiple locations, I suppose; but that's awfully
inelegant and should be a last resort.)

> > Changing "sleep --interruptible" to require a string argument breaks a
> > user-visible interface.  Please do not do this.
>
> What about add an repeatable option maybe called "--key" so this will
> not break a user-visible interface and handle multi-key?

This still involves cumbersome duplicate configuration.  I don't think
it's the right answer.  I prefer the option discussed in a previous
thread whereby "sleep --interruptible" could introspect menu entries for
hotkeys; it is clearly much less effort to use even if it's a bit more
work to implement.

> > This patch does not pass hotkeys on to the menu.  As a result, you will
> > in practice end up pressing the hotkey twice to actually boot the
> > hotkeyed menu entry.
>
> Maybe we can use this as:
>
> if sleep --interruptible --key f10 3; then
>   menuentry blahblahblah...
> else
>   set normal_boot=true
> fi
>
> if normal_boot; then
>   blahblahblah
> fi
>
> So that we can map a special hotkey to a special menuentry.

This proposal doesn't scale beyond a single hotkey, and I'm not
convinced by moving the complexity out to grub.cfg.  In particular
having to put all the menu entries inside an if block would massively
complicate the existing configuration structure.

Franz's approach to this is better.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

