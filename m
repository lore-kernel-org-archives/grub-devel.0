Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGfeZ-0005CG-HX
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 16:25:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGfeX-0005CB-UE
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:25:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGfeT-0005Al-5v
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:25:25 -0500
Received: from [199.232.76.173] (port=38351 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGfeS-0005Ai-Vy
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:25:21 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43287 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NGfeS-0005iV-I4
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:25:20 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGfeQ-0003j9-RR
	for grub-devel@gnu.org; Fri, 04 Dec 2009 22:25:19 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGfeQ-0000dH-77
	for grub-devel@gnu.org; Fri, 04 Dec 2009 22:25:18 +0100
Date: Fri, 4 Dec 2009 22:25:18 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091204212518.GM1528@thorin>
References: <4B157A71.5060402@gmail.com> <4B157B51.2060402@gmail.com>
	<4B1582CD.2020906@gmail.com> <4B159308.3050503@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B159308.3050503@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Customization of GRUB2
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
X-List-Received-Date: Fri, 04 Dec 2009 21:25:26 -0000

On Tue, Dec 01, 2009 at 11:04:56PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Bruce Dubbs wrote:
> > Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> >> Bruce Dubbs wrote:
> >>> I am trying to provide documentation about GRUB2 (1.97.1)
> >>> customization for the Linux From Scratch book.  I am having quite a
> >>> bit of trouble finding anything describing how to set up a splash
> >>> screen directly in grub.cfg.
> >
> >> Could you help us with documenting grub better? Patches against texinfo
> >> manual are welcome
> >
> > I may be able to do that, however, I need to learn it myself.
> > I don't really mind reading code either, but a general idea about
> > where the drawing of the menu entries is located would be helpful.
> >
> > I quick check shows that GRUB2 has 287 .c files, but I suspect that
> > most of the menu customization is handled in the term/ directory.
> >
> Actually most is in normal/ and gfxmenu/. Some stuff is in term/gfxterm.c

And util/ (notably, util/grub.d) for the menu generation scripts.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


