Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIS00-0006ZL-Io
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 14:42:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIRzz-0006ZG-Ms
	for grub-devel@gnu.org; Sun, 21 Jun 2009 14:42:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIRzu-0006Yy-Ks
	for grub-devel@gnu.org; Sun, 21 Jun 2009 14:42:38 -0400
Received: from [199.232.76.173] (port=55868 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIRzu-0006Yv-Ep
	for grub-devel@gnu.org; Sun, 21 Jun 2009 14:42:34 -0400
Received: from aybabtu.com ([69.60.117.155]:41727)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIRzu-0000Jc-33
	for grub-devel@gnu.org; Sun, 21 Jun 2009 14:42:34 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIQwy-0004Tu-Pm
	for grub-devel@gnu.org; Sun, 21 Jun 2009 19:35:29 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIRzq-0005as-1J
	for grub-devel@gnu.org; Sun, 21 Jun 2009 20:42:30 +0200
Date: Sun, 21 Jun 2009 20:42:30 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090621184230.GA21495@thorin>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090621172236.GA23270@pina.cat>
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
X-List-Received-Date: Sun, 21 Jun 2009 18:42:39 -0000

On Sun, Jun 21, 2009 at 06:22:36PM +0100, Carles Pina i Estany wrote:
> > > It's not a problem. We need two locations anyway: one where make install
> > > copies them and the other one where ./grub-install copies them. Would it be
> > > possible to use /usr/share/grub/locale/$LANG.mo rather than
> > > /usr/share/locale/$LANG/LC_MESSAGES/grub.mo? It would make grub-install
> > > easier
> > 
> > No, for system locales we need to use standard locations, or the userland
> > gettext won't find them.
> 
> No, for example:

Uhm, okay.  But I'd really prefer if we could stick to the standard paths
anyway :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


