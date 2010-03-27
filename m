Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvfFa-0006lM-IX
	for mharc-grub-devel@gnu.org; Sat, 27 Mar 2010 19:17:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvfFY-0006kY-Nh
	for grub-devel@gnu.org; Sat, 27 Mar 2010 19:17:04 -0400
Received: from [140.186.70.92] (port=41758 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvfFX-0006je-2u
	for grub-devel@gnu.org; Sat, 27 Mar 2010 19:17:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NvfFV-00040o-3e
	for grub-devel@gnu.org; Sat, 27 Mar 2010 19:17:03 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:35773)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NvfFU-00040d-Q4
	for grub-devel@gnu.org; Sat, 27 Mar 2010 19:17:01 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NvfFT-0000Ud-FU
	for grub-devel@gnu.org; Sat, 27 Mar 2010 23:16:59 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NvfFS-0003ia-00; Sat, 27 Mar 2010 23:16:58 +0000
Date: Sat, 27 Mar 2010 23:16:58 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100327231658.GM20468@riva.ucam.org>
References: <20100319235656.GA1677@pina.cat> <4BACDA08.4050503@gmail.com>
	<20100327005416.GA14529@pina.cat>
	<20100327112954.GA2376@nubol.oskuro.net>
	<20100327214237.GA19079@pina.cat>
	<20100327222050.GL20468@riva.ucam.org>
	<20100327223639.GA20496@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100327223639.GA20496@pina.cat>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext util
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
X-List-Received-Date: Sat, 27 Mar 2010 23:17:05 -0000

On Sat, Mar 27, 2010 at 10:36:39PM +0000, Carles Pina i Estany wrote:
> On Mar/27/2010, Colin Watson wrote:
> > On Sat, Mar 27, 2010 at 09:42:37PM +0000, Carles Pina i Estany wrote:
> > > I have not seen any program (again, yet, maybe Grub will be the first
> > > one) to split the messages in this way.
> > 
> > man-db does this, and it's fantastic.  It vastly reduces the number of
> > translation changes I have to deal with.  It wasn't practical until I
> > switched to the argp option parsing library which deals with a lot of
> > the presentation issues, so that may be why a lot of programs that just
> > use simple help output functions don't do it, but certainly as a
> > maintainer it's vastly easier once it's done, and I haven't heard any
> > complaints from translators.
> 
> I understand that you mean to use something like:
> http://www.faqs.org/docs/learnc/x948.html

I haven't read that particular document in detail, but yes, that's the
library and general pattern of code I mean.

Here's one of my examples, from a file chosen because it doesn't contain
very much else other than option parsing:

  http://bazaar.launchpad.net/~cjwatson/man-db/trunk/annotate/head%3A/src/lexgrog_test.c

> > > Comment: sadly our grub.po already has someo of these long messages.
> > > Would you change it and "force" the translators to change?
> > 
> > Well, such a change would be one-time and would be not much more
> > painful than any addition of an option under the long-message system.
> 
> So, how it looks if I try to migrate to argp for the utils/* programs?
> 
> Probably I will not have lot of time on next days/weeks, but I will try
> to migrate one of the utils/ program to discuss on it and then do the
> same with the other ones.

I'm not one of the maintainers, but I think that would be a good idea.

> Unless someone complains (please, do soon rather than later :-) ) that
> argp would introduce some problems. I'm thinking with portability
> problems or something like this.

As far as I know it should be fine; it's in Gnulib, which strives for
portability and is generally much more clueful about it than most
projects, so I'd give it good odds of being portable.  I'm not deeply
familiar with how GRUB imports Gnulib code; it can't be quite standard
since we don't use Automake, so perhaps Vladimir should comment on
whether there are difficulties with any particular modules.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


