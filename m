Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIKu8-0007Hr-SQ
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 07:08:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIKu6-0007GX-LQ
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:08:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIKu2-0007Eu-5q
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:08:06 -0400
Received: from [199.232.76.173] (port=56031 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIKu2-0007En-2l
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:08:02 -0400
Received: from aybabtu.com ([69.60.117.155]:34339)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIKu0-0005tO-Jc
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:08:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIJr7-0002wy-Ic
	for grub-devel@gnu.org; Sun, 21 Jun 2009 12:00:58 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIKtx-0007Dt-TQ
	for grub-devel@gnu.org; Sun, 21 Jun 2009 13:07:57 +0200
Date: Sun, 21 Jun 2009 13:07:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090621110757.GB27710@thorin>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Sun, 21 Jun 2009 11:08:06 -0000

On Fri, Jun 19, 2009 at 12:42:26PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Fri, Jun 19, 2009 at 12:37 PM, Robert Millan <rmh@aybabtu.com> wrote:
> 
> > On Thu, Jun 18, 2009 at 09:56:07PM +0100, Carles Pina i Estany wrote:
> > > > >         -Copy ca.mo to /usr/share/locale/ca/LC_MESSAGES/grub.mo
> > > >
> > > > Languages files should go to a subdir of $PREFIX. E.g. to
> > > > $PREFIX/langs/$LANG.mo linux directories may be inaccessible
> > >
> > > Now the gettext module will search in $prefix/locale/lang.mo, where lang
> > > is the variable that the user will setup in grub.cfg (e.g. ca for
> > > catalan) and $prefix is usually /boot/grub
> >
> > Uhm I'm not sure I agree on this one.  Sure, they may be inaccessible, but
> > only in very rare setups.  On the other hand, we _still_ need a .mo in the
> > standard directory, because some strings in grub-mkconfig are critical
> > (they generate text that populates menu entry titles).  So that would mean
> > installing two .mo files.  Is it really worth the hassle?
> >
> It's not a problem. We need two locations anyway: one where make install
> copies them and the other one where ./grub-install copies them. Would it be
> possible to use /usr/share/grub/locale/$LANG.mo rather than
> /usr/share/locale/$LANG/LC_MESSAGES/grub.mo? It would make grub-install
> easier

No, for system locales we need to use standard locations, or the userland
gettext won't find them.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


