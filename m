Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MISk9-0000Z5-Uo
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 15:30:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MISk9-0000Z0-0h
	for grub-devel@gnu.org; Sun, 21 Jun 2009 15:30:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MISk3-0000Yn-KC
	for grub-devel@gnu.org; Sun, 21 Jun 2009 15:30:19 -0400
Received: from [199.232.76.173] (port=45596 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MISk3-0000Yk-F4
	for grub-devel@gnu.org; Sun, 21 Jun 2009 15:30:15 -0400
Received: from mx20.gnu.org ([199.232.41.8]:28213)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MISk2-0003yB-W6
	for grub-devel@gnu.org; Sun, 21 Jun 2009 15:30:15 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MISk2-0002Uw-Cm
	for grub-devel@gnu.org; Sun, 21 Jun 2009 15:30:14 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIRh8-0004cz-2i
	for grub-devel@gnu.org; Sun, 21 Jun 2009 20:23:10 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MISjz-0005iC-TZ
	for grub-devel@gnu.org; Sun, 21 Jun 2009 21:30:11 +0200
Date: Sun, 21 Jun 2009 21:30:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090621193011.GC21827@thorin>
References: <20090621181748.GA21152@thorin> <1245610842.4250.6.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245610842.4250.6.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 1)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] i386-qemu port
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
X-List-Received-Date: Sun, 21 Jun 2009 19:30:21 -0000

On Sun, Jun 21, 2009 at 03:00:42PM -0400, Pavel Roskin wrote:
> > The result is you can do e.g.
> > 
> >   $ sudo grub-mkrawimage at_keyboard normal etc -o /usr/share/qemu/grub
> 
> Please consider if we can call it grub-mkimage unless grub-mkimage would
> make sense as a separate executable for that platform.

Well, calling it grub-mkrawimage makes life a bit easier for packagers as
it brings us closer to a situation in which two ports don't conflict with
each other.  In debian we already ship a single copy of grub-mkelfimage
this way (grub-common package).

That said, in practice it isn't yet possible for two ports to coexist in
the same system, so it doesn't bring much benefit in short term.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


