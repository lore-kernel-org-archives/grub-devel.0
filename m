Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXBtj-0001oc-OH
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 06:05:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXBte-0001li-Db
	for grub-devel@gnu.org; Tue, 19 Jan 2010 06:05:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXBtY-0001in-JI
	for grub-devel@gnu.org; Tue, 19 Jan 2010 06:05:17 -0500
Received: from [199.232.76.173] (port=46049 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXBtY-0001iZ-C4
	for grub-devel@gnu.org; Tue, 19 Jan 2010 06:05:12 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:58489)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NXBtX-0001V0-0x
	for grub-devel@gnu.org; Tue, 19 Jan 2010 06:05:11 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NXBtI-0008BE-4V
	for grub-devel@gnu.org; Tue, 19 Jan 2010 11:04:56 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NXBtH-0005iC-00; Tue, 19 Jan 2010 11:04:55 +0000
Date: Tue, 19 Jan 2010 11:04:55 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100119110455.GZ5847@riva.ucam.org>
References: <d019d53c1001140131v7c451e56o9f21e3cd2d2eb3ea@mail.gmail.com>
	<20100118094915.342a0469@svelte>
	<20100118181536.GV5847@riva.ucam.org>
	<d019d53c1001182027l402dddf9u75efa6e70539a73@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d019d53c1001182027l402dddf9u75efa6e70539a73@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Bazaar workflow for GRUB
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
X-List-Received-Date: Tue, 19 Jan 2010 11:05:21 -0000

On Tue, Jan 19, 2010 at 09:57:07AM +0530, BVK Chaitanya wrote:
> On Mon, Jan 18, 2010 at 11:45 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> > I recommend using a checkout for trunk, because that way bzr takes out a
> > write lock on the branch when you start committing and doesn't release
> > it until it's finished; it also warns you immediately if you're out of
> > date rather than making you commit and try to push before you find out.
> > This is a much more robust workflow for shared branches in my
> > experience.
> 
> These are the exact features I want for the trunk branch.  How
> different is a checkout from a branch?

The best answer is probably to point you at 'bzr help checkouts'.

> Can i create feature *branch*es from a *checkout*, like in:
> 
> bzr checkout sftp://bvk@bzr.sv.gnu.org/srv/bzr/grub/trunk/grub trunk
> bzr branch trunk feature-foo

Yes.

> How different would such a feature branch be, from regular branch?

No difference.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


