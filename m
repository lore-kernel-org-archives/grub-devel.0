Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Onrp1-0005iM-99
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 07:37:43 -0400
Received: from [140.186.70.92] (port=40072 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Onroy-0005go-6I
	for grub-devel@gnu.org; Tue, 24 Aug 2010 07:37:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Onrow-0001oH-Vz
	for grub-devel@gnu.org; Tue, 24 Aug 2010 07:37:40 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:47906)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Onrow-0001o1-NP
	for grub-devel@gnu.org; Tue, 24 Aug 2010 07:37:38 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Onrou-0003sS-Pi
	for grub-devel@gnu.org; Tue, 24 Aug 2010 11:37:36 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Onrot-0008DH-00; Tue, 24 Aug 2010 12:37:35 +0100
Date: Tue, 24 Aug 2010 12:37:35 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100824113735.GA21862@riva.ucam.org>
References: <AANLkTik3JNoyx=PFgJZyJTWzParZOmF7+TDnAWRn1hRd@mail.gmail.com>
	<AANLkTinKiF0fjx8S5Wvjz0KLiKW9uwFLpChLXLmL7ui9@mail.gmail.com>
	<AANLkTikn-inWp0DakoDxasUnHc2Y5tTML0NJFBa6GmT6@mail.gmail.com>
	<20100824105447.GY21862@riva.ucam.org>
	<AANLkTi=05-O8gp8GY0ByirUMdJb44FtAS3Nz_Zb3T-TR@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <AANLkTi=05-O8gp8GY0ByirUMdJb44FtAS3Nz_Zb3T-TR@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Automake build system merge into mainline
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
X-List-Received-Date: Tue, 24 Aug 2010 11:37:41 -0000

On Tue, Aug 24, 2010 at 04:31:14PM +0530, KESHAV P.R. wrote:
> On Tue, Aug 24, 2010 at 16:24, Colin Watson <cjwatson@ubuntu.com> wrote:
> > On Tue, Aug 24, 2010 at 03:40:42PM +0530, KESHAV P.R. wrote:
> >> I want btrfs support
> >> https://code.launchpad.net/~csurbhi/btrfs-grub2/btrfs-grub2 or
> >> grub-devel patches to be integrated into grub-extras for the time
> >> being,
> >
> > You can't just ignore legal issues like that.  We can't do this until
> > the legal issues are resolved.
> 
> I am sorry, but I am not well versed with all the legal issues
> concerning licenses. But that was the main reason you guys created
> grub-extras, because of licensing issues right. Thats also the reason
> why zfs is in grub-extras instead of being in the main repo, because
> of CDDL license.

No, this is completely untrue.

The purpose of grub-extras is not as you describe.  Rather, its purpose
is to contain code which is *licence-compatible* with GRUB but whose
*copyright* has not been assigned to the Free Software Foundation.  The
zfs module in grub-extras is licensed under the GPLv3, but some of its
copyright is held by Sun rather than by the FSF, and therefore it's in
grub-extras.  (I don't know the history of the zfs module in grub-extras
and how we arranged for it to be licensed under the GPLv3 rather than
under the CDDL, but that's what the licence notices on the code say.)

Surbhi's btrfs code contains portions which are copyrighted (variously)
by Oracle and Intel.  As such, it will need to live in grub-extras.
However, those portions are licensed under the GPLv2 without the "or (at
your option) any later version" text, which means that they cannot be
distributed as part of a combined work unless the work as a whole is
distributed under the terms of the GPLv2; GRUB plus anything from
grub-extras is clearly a combined work.  GRUB is distributed under the
GPLv3; although it's a different version of the same licence, its terms
are not the same.

We've discussed this situation with relevant developers from Oracle and
Intel, and they've indicated an informal willingness to permit that code
to be distributed under the terms of the GPLv3, which will resolve this.
Unfortunately, we have not yet got formal permission, and until we do we
can't distribute btrfs in grub-extras at all.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

