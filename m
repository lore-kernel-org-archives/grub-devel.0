Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUkI6-0001be-Rg
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 11:35:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUkI5-0001bE-K2
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:35:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUkI3-0001b2-C5
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:35:36 -0400
Received: from [199.232.76.173] (port=42675 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUkI3-0001az-81
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:35:35 -0400
Received: from aybabtu.com ([69.60.117.155]:58782)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUkI2-0001M5-N2
	for grub-devel@gnu.org; Sun, 17 Aug 2008 11:35:34 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUk9W-0007Up-9V
	for grub-devel@gnu.org; Sun, 17 Aug 2008 17:26:46 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUkGp-0002jN-2V
	for grub-devel@gnu.org; Sun, 17 Aug 2008 17:34:19 +0200
Date: Sun, 17 Aug 2008 17:34:19 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080817153419.GB9696@thorin>
References: <1218648926.9951.12.camel@fz.local> <87ljz021w9.fsf@xs4all.nl>
	<1218654844.10474.13.camel@fz.local> <87zlngyszj.fsf@xs4all.nl>
	<1218699584.4065.26.camel@fz.local> <87r68syqeo.fsf@xs4all.nl>
	<20080814175415.GA5614@thorin> <1218899178.4036.3.camel@fz.local>
	<20080817150708.GC9153@thorin> <1218986647.4080.19.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1218986647.4080.19.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Sun, 17 Aug 2008 15:35:38 -0000

On Sun, Aug 17, 2008 at 05:24:07PM +0200, Felix Zielcke wrote:
> Am Sonntag, den 17.08.2008, 17:07 +0200 schrieb Robert Millan:
> > > fz:~# update-grub
> > >         error: out of disk
> > >         error: out of disk
> > >         Updating /boot/grub/grub.cfg ...
> > 
> > This just means someone is reporting this error and shouldn't.  It's a bug.
> > 
> Hi Robert,
> 
> Marco already said on IRC before I even send the mail that the error
> shouldn't be displayed if a dmraid is detected on it.
> Maybe too complicated and the error shouldn't be shown at all.

Hiding errors is a very bad practice.  And hiding them because the output
is ugly or because something is reporting false positives is even worse
IMHO.

This "out of disk" sounds like a false positive indeed.  It's a bug,
somewhere.  Something is handling errors in a place where this particular
error shouldn't be reported.  Maybe it should handle them somewhere else,
or maybe they should be handled selectively.

> The error won't be shown on real GRUB anyway.

Why not?

> Maybe just grub-install and update-grub should be a little changed to
> supress repeating the errors that much, i.e. not on every grub-probe
> run?

That's difficult to archieve due to current design, but sounds to me as
a minor problem in comparison with what we had before.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


