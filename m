Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCBqJ-0000hd-9x
	for mharc-grub-devel@gnu.org; Sun, 22 Nov 2009 07:47:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCBqG-0000gL-NH
	for grub-devel@gnu.org; Sun, 22 Nov 2009 07:47:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCBqC-0000e0-Tt
	for grub-devel@gnu.org; Sun, 22 Nov 2009 07:47:00 -0500
Received: from [199.232.76.173] (port=39666 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCBqC-0000dv-P0
	for grub-devel@gnu.org; Sun, 22 Nov 2009 07:46:56 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:41500
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NCBqB-0007X9-Vs
	for grub-devel@gnu.org; Sun, 22 Nov 2009 07:46:56 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 11BF5288FBA1E
	for <grub-devel@gnu.org>; Sun, 22 Nov 2009 13:46:55 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 486B8DDFFA; Sun, 22 Nov 2009 12:47:00 +0000 (GMT)
Date: Sun, 22 Nov 2009 12:47:00 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091122124700.GA9795@pina.cat>
References: <20091121212712.GA25254@pina.cat> <20091121220054.GA29354@thorin>
	<20091121221410.GA26442@pina.cat> <20091121230904.GA29740@thorin>
	<4B08754B.5000108@gmail.com> <20091121234025.GA30211@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091121234025.GA30211@thorin>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: merging of gettext branch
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
X-List-Received-Date: Sun, 22 Nov 2009 12:47:01 -0000


Hi,

On Nov/22/2009, Robert Millan wrote:
> On Sun, Nov 22, 2009 at 12:18:35AM +0100, Vladimir '??-coder/phcoder' Serbinenko wrote:
> > If it doesn't hurt to support them, then we should.
> > BTW it's
> >   file = grub_gzfile_open (argv[0], 1);
> > actually. But what with seeking in .gz ? Is it efficient?
> 
> Let's enable it in the code, but not make the user scripts use it
> untill someone has time to verify efficiency.

this is included in gettext08.patch (tries to open without .gz and if it
fails with .gz)

-- 
Carles Pina i Estany
	http://pinux.info


