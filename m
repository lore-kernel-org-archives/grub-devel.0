Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVtng-00062c-Iq
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVtnc-00060F-Vo
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVtnT-0005uW-SI
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:24 -0400
Received: from [199.232.76.173] (port=40411 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVtnT-0005uP-IJ
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:19 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47914 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MVtnS-0007jx-Sq
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:19 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MVtn5-0001DX-CQ
	for grub-devel@gnu.org; Tue, 28 Jul 2009 21:00:55 +0000
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MVqw2-00007z-MS
	for grub-devel@gnu.org; Tue, 28 Jul 2009 19:57:58 +0200
Date: Tue, 28 Jul 2009 19:57:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090728175758.GF32726@thorin>
References: <a5d587fb0907241233o770643e5wf1244907aa5ae703@mail.gmail.com>
	<20090725164216.GO12326@thorin>
	<a5d587fb0907251303n2cd8b23cye5cd1408b6868cf9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a5d587fb0907251303n2cd8b23cye5cd1408b6868cf9@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Rotated menu on EFI?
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
X-List-Received-Date: Tue, 28 Jul 2009 21:01:29 -0000

On Sat, Jul 25, 2009 at 10:03:50PM +0200, Michal Suchanek wrote:
> 2009/7/25 Robert Millan <rmh@aybabtu.com>:
> > On Fri, Jul 24, 2009 at 09:33:45PM +0200, Michal Suchanek wrote:
> >> Hello
> >>
> >> Is there some chance that the grub menu could be drawn rotated on
> >> graphical devices like the efi graphics interface?
> >
> > I'm not sure what you mean by rotation.  You mean that arrow keys
> > navigate back to the top when pressing "down" in the bottom?
> >
> 
> 
> No, I mean that the arrow keys work normally but the menu is drawn
> rotated to match the screen orientation.

As Vladimir points out, this can eventually work on EFI too, but EFI is
lagging behind when it comes to graphical support.  In any case, if we
really want to support rotation it should be generic.

Btw, were you thinking about rotation in multiples of PI/2, or arbitrary
floats?  The former is not too hard, but the latter can be a PITA, I don't
think it's worth it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


