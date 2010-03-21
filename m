Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NtUF8-0005FJ-H7
	for mharc-grub-devel@gnu.org; Sun, 21 Mar 2010 19:07:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NtUF6-0005F6-La
	for grub-devel@gnu.org; Sun, 21 Mar 2010 19:07:36 -0400
Received: from [140.186.70.92] (port=45576 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NtUF2-0005Ey-Ba
	for grub-devel@gnu.org; Sun, 21 Mar 2010 19:07:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NtUEz-0007l5-NC
	for grub-devel@gnu.org; Sun, 21 Mar 2010 19:07:32 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:59190)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NtUEz-0007kt-BL
	for grub-devel@gnu.org; Sun, 21 Mar 2010 19:07:29 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NtUEv-0003wD-GI
	for grub-devel@gnu.org; Sun, 21 Mar 2010 23:07:25 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NtUEu-0007e4-00; Sun, 21 Mar 2010 23:07:24 +0000
Date: Sun, 21 Mar 2010 23:07:24 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100321230724.GB20777@riva.ucam.org>
References: <20100319115008.GV20777@riva.ucam.org>
	<20100319203523.GA7679@pina.cat>
	<20100319222120.GA20777@riva.ucam.org>
	<20100319222816.GA25289@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100319222816.GA25289@pina.cat>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix locale installation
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
X-List-Received-Date: Sun, 21 Mar 2010 23:07:36 -0000

On Fri, Mar 19, 2010 at 10:28:16PM +0000, Carles Pina i Estany wrote:
> On Mar/19/2010, Colin Watson wrote:
> > $localedir/*/LC_MESSAGES/grub.mo.  My code will copy (e.g.)
> > /usr/share/locale/es/LC_MESSAGES/grub.mo to /boot/grub/locale/es.mo.
> > This seems better than creating lots of subdirectories of
> > /boot/grub/locale/.
> 
> Yeap, in that case you are right and the code looks fine :-)

Thanks.  I've gone ahead and committed this, then.

I'm still not quite sure about what to do about packages like memtest86+
that want to install translations of their menu entries; but perhaps
that is a problem for another day.  (grub-install could
msgunfmt/msgmerge/msgfmt multiple .mo files together if it knew which
ones to use, for example.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


