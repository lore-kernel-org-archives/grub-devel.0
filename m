Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ODBmX-0002VB-TH
	for mharc-grub-devel@gnu.org; Sat, 15 May 2010 03:27:34 -0400
Received: from [140.186.70.92] (port=38449 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ODBl2-0001lH-0w
	for grub-devel@gnu.org; Sat, 15 May 2010 03:27:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <mh+grub-devel@zugschlus.de>) id 1ODBh4-0005W8-AP
	for grub-devel@gnu.org; Sat, 15 May 2010 03:24:35 -0400
Received: from torres.zugschlus.de ([85.214.68.41]:48006)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <mh+grub-devel@zugschlus.de>) id 1ODBh4-0005T9-0e
	for grub-devel@gnu.org; Sat, 15 May 2010 03:21:54 -0400
Received: from mh by torres.zugschlus.de with local (Exim 4.69)
	(envelope-from <mh+grub-devel@zugschlus.de>) id 1ODBgm-00086D-MT
	for grub-devel@gnu.org; Sat, 15 May 2010 09:21:36 +0200
Date: Sat, 15 May 2010 09:21:36 +0200
From: Marc Haber <mh+grub-devel@zugschlus.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100515072136.GB18994@torres.zugschlus.de>
References: <AANLkTilXGzpim5IoA4zEsVH9BkTXw9ABllDOARPn5DAh@mail.gmail.com>
	<AANLkTimE2LigB9CGerONiqCWgF3yVpzQD0u-ZiQ53q3O@mail.gmail.com>
	<20100515071117.GG21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20100515071117.GG21862@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: grub2 back to lilo ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 May 2010 07:27:31 -0000

Hi,

On Sat, May 15, 2010 at 08:11:27AM +0100, Colin Watson wrote:
> On Sat, May 15, 2010 at 08:02:22AM +0530, BVK Chaitanya wrote:
> > I tend to agree.  IIRC, with grub-legacy (on debian), we could simply
> > add any user customizations at the end of the menu.lst (after auto
> > generated list markers) which would remain there even after
> > update-grub operations.  Thus user had an easier way to add his
> > customizations (without even need to run update-grub).
> > 
> > With GRUB2 that simplicity is not there anymore.
> 
> Simplicity ... except when it broke.  Which it did, all the time.  Let's
> not follow the model of those marker comments!

Just for the record, grub 0.x's method of generating configuration in
Debian didn't even break once on me.

Greetings
Marc, who would love to have a possibility to edit grub configuration
from a rescue system

-- 
-----------------------------------------------------------------------------
Marc Haber         | "I don't trust Computers. They | Mailadresse im Header
Mannheim, Germany  |  lose things."    Winona Ryder | Fon: *49 621 72739834
Nordisch by Nature |  How to make an American Quilt | Fax: *49 3221 2323190

