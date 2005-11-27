Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EgUuF-0006mg-Tx
	for mharc-grub-devel@gnu.org; Sun, 27 Nov 2005 17:22:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EgUuD-0006mR-Uu
	for grub-devel@gnu.org; Sun, 27 Nov 2005 17:21:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EgUuC-0006mD-9D
	for grub-devel@gnu.org; Sun, 27 Nov 2005 17:21:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EgUuC-0006mA-6W
	for grub-devel@gnu.org; Sun, 27 Nov 2005 17:21:56 -0500
Received: from [207.69.195.71] (helo=pop-siberian.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EgUuC-0002Cx-6E
	for grub-devel@gnu.org; Sun, 27 Nov 2005 17:21:56 -0500
Received: from user-0vvde2g.cable.mindspring.com ([63.246.184.80]
	helo=[192.168.0.131])
	by pop-siberian.atl.sa.earthlink.net with esmtp (Exim 3.36 #10)
	id 1EgUuB-0000dZ-00
	for grub-devel@gnu.org; Sun, 27 Nov 2005 17:21:55 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20051127210602.GD13283@schottelius.org>
References: <200510201547.51345.T.E.Baldwin99@members.leeds.ac.uk>
	<200511081920.13335.T.E.Baldwin99@members.leeds.ac.uk>
	<877jbclelh.fsf@student.han.nl>
	<20051127210602.GD13283@schottelius.org>
Content-Type: text/plain
Date: Sun, 27 Nov 2005 16:17:30 -0600
Message-Id: <1133129850.6205.14.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.4.1 
Content-Transfer-Encoding: 7bit
Subject: Re: VCS [Was: Linux/ADFS partition table support]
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
X-List-Received-Date: Sun, 27 Nov 2005 22:21:58 -0000

On Sun, 2005-11-27 at 22:06 +0100, Nico -telmich- Schottelius wrote:
> Sorry to misuse this thread, but I've a small question to this
> regarding something different, the VCS (version control system):
> 
> Marco Gerards [Sun, Nov 13, 2005 at 05:03:38PM +0100]:
> > [...]
> > Please include the Changelog entry every time you send in a patch,
> > otherwise I can't reply to in the a single mail.  I've included it
> > this time
> 
> Wouldn't it be much easier, if we work with a distributed VCS like
> monotone, arch or git? This way people can do their work, we can
> pull it or modify it much better than in discussing code on the ML.
> 
> This way you could easily move acorn.c to another place without needing
> to modify the patch, simply move it in your tree.

I would greatly prefer some VCS other than CVS. However, that wouldn't
solve the problem of getting patches reviewed and corrected.

> It's my general idea to let people do the work how they want to do and
> if they want their code in a mainstream project they or we have to simply
> include it with our coding standards. And this process, again imho,
> is much better supported by distributed version control systems.

CVS doesn't make it easy, but for a small project like this, there
aren't many barriers to keeping a local fork if you want to.

-Hollis



