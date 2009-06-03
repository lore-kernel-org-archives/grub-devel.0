Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBszx-0004AB-Bf
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 12:07:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBszw-00049L-DJ
	for grub-devel@gnu.org; Wed, 03 Jun 2009 12:07:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBszr-00046l-6l
	for grub-devel@gnu.org; Wed, 03 Jun 2009 12:07:27 -0400
Received: from [199.232.76.173] (port=57039 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBszq-00046X-VX
	for grub-devel@gnu.org; Wed, 03 Jun 2009 12:07:23 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:54163)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MBszq-0002nL-Et
	for grub-devel@gnu.org; Wed, 03 Jun 2009 12:07:22 -0400
Received: from [85.180.52.120] (e180052120.adsl.alicedsl.de [85.180.52.120])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0MKuxg-1MBszp1ePw-000cPE; Wed, 03 Jun 2009 18:07:21 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090504203150.GB6649@thorin>
References: <20090504161048.GA16967@thorin>
	<ca0f59980905041040y5dc9ca70h1482a1d70124a091@mail.gmail.com>
	<d7ead6de0905041052m5fbd128bn75547f4a15f0fb08@mail.gmail.com>
	<20090504180015.GB18301@thorin>
	<ca0f59980905041200y35757cdeob8fb47a855a74c1a@mail.gmail.com>
	<ca0f59980905041215i5c6fcf9ele2e286dc1bd932a3@mail.gmail.com>
	<ca0f59980905041244u67cbe22avb221e67f55ff1484@mail.gmail.com>
	<20090504203150.GB6649@thorin>
Content-Type: text/plain
Date: Wed, 03 Jun 2009 18:07:20 +0200
Message-Id: <1244045240.3407.9.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/QJsMmxCR4FU5Upsm2PrsbQ96yvGtAGY9PjsC
	eUC3a+wBOnaRgVKua0SDbeoMIKbMVa9g3hh/ZgIteM9NUPZu6t
	KeNxLz1zMjCNR3iyROiUg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Copyright lines not being updated!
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
X-List-Received-Date: Wed, 03 Jun 2009 16:07:28 -0000

Am Montag, den 04.05.2009, 22:31 +0200 schrieb Robert Millan:
> On Tue, May 05, 2009 at 03:44:27AM +0800, Bean wrote:
> > Hi,
> > 
> > git users can add this at the beginning of .git/hooks/pre-commit to
> > run the copyright update test before committing:
> > 
> > L1=`git diff --cached --stat 2>/dev/null | gawk '{ if (($2 == "|") &&
> > ($3 > 5)) print $1}'`
> > L2=`grep -lie "Copyright (C).*\(199[0-9]\|200[^9]\) *Free" $L1 2>/dev/null`
> > 
> > if test ! -z $L2 ; then
> >  	echo You should update copyright information for the following files:
> > 	git diff --cached --stat $L2 2>/dev/null
> > 	exit 1
> > fi
> 
> Note that copyright lines don't _always_ have to be updated.  It's
> detrimental to do it when there's no need (bogus copyright assertions
> weaken the legitimate ones).

Well actually the FSF recommendes in the GNU maintainer docs [0] to
update it at the beginning of a year for all files and then be done with
it
By the way I just noticed that emacs has a feaure to update it
automatically on save.
With the GTK version it's at Options -> Customize Emacs -> Top-level
customization group
and then Files -> Before Save Hook -> copyright-update

[0] http://www.gnu.org/prep/maintain/maintain.html#Copyright-Notices
"To update the list of year numbers, add each year in which you have
made nontrivial changes to the package. (Here we assume you're using a
publicly accessible revision control server, so that every revision
installed is also immediately and automatically published.) When you add
the new year, it is not required to keep track of which files have seen
significant changes in the new year and which have not. It is
recommended and simpler to add the new year to all files in the package,
and be done with it for the rest of the year."
-- 
Felix Zielcke



