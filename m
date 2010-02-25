Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nkdvf-0001JP-En
	for mharc-grub-devel@gnu.org; Thu, 25 Feb 2010 08:38:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nkdvd-0001JB-GK
	for grub-devel@gnu.org; Thu, 25 Feb 2010 08:38:57 -0500
Received: from [140.186.70.92] (port=40953 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nkdvc-0001Iq-Kv
	for grub-devel@gnu.org; Thu, 25 Feb 2010 08:38:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Nkdvb-00072y-Q9
	for grub-devel@gnu.org; Thu, 25 Feb 2010 08:38:56 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:60837)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Nkdvb-00072p-KX
	for grub-devel@gnu.org; Thu, 25 Feb 2010 08:38:55 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NkdvZ-0003nD-Iq
	for grub-devel@gnu.org; Thu, 25 Feb 2010 13:38:53 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NkdvZ-0006jo-00; Thu, 25 Feb 2010 13:38:53 +0000
Date: Thu, 25 Feb 2010 13:38:52 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100225133852.GK4409@riva.ucam.org>
References: <4B295EF3.6050401@gmail.com> <20100105110855.GD5847@riva.ucam.org>
	<9dd6c8711001062122r7a8ac7d0ne9058e1380763159@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9dd6c8711001062122r7a8ac7d0ne9058e1380763159@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Problems with grub-reboot/savedefault/default=saved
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
X-List-Received-Date: Thu, 25 Feb 2010 13:38:57 -0000

On Wed, Jan 06, 2010 at 09:22:15PM -0800, Jordan Uggla wrote:
> On Tue, Jan 5, 2010 at 3:08 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> >> 2: Setting GRUB_DEFAULT=saved in /etc/default/grub also enables savedefault
> >> functionality. There are many people who would want to use grub-reboot and
> >> grub-set-default without savedefault. The second patch adds a separate
> >> variable, GRUB_SAVEDEFAULT, for enabling savedefault.
> >
> > How would this interact with setting GRUB_DEFAULT to something other
> > than "saved", and doesn't 00_header.in also need to be changed to
> > actually use the saved entry (it won't be used unless you have
> > GRUB_DEFAULT=saved)?
> 
> That's correct. Perhaps GRUB_SAVEDEFAULT=true should imply GRUB_DEFAULT=saved?
> 
> ( if [ "x${GRUB_DEFAULT}" = "xsaved"  -o x${GRUB_SAVEDEFAULT} =
> "xtrue" ] ; then GRUB_DEFAULT='${saved_entry}' ;  )

I've left them independent for now, since I'm not sure I've thought this
through properly.  (For instance you might want to change the saved
entry but not use it right away for some reason?)

> > In my mind, GRUB_DEFAULT was overloaded for this for a good reason; but
> > perhaps I'm simply not understanding what you mean, so would you mind
> > explaining further how you'd like to see the whole thing laid out?
> 
> I am not set on a single layout ( I'd like input from others on
> exactly how this should work ). But I do think that it should be
> possible to use utilities like grub-set-default and grub-reboot
> without also enabling savedefault. As an example use case:
[...]

Thanks for the explanation.  I agree now, and have committed your patch.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


