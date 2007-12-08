Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0ppy-0002N8-0J
	for mharc-grub-devel@gnu.org; Fri, 07 Dec 2007 21:54:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0ppw-0002Mm-3W
	for grub-devel@gnu.org; Fri, 07 Dec 2007 21:54:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0ppu-0002M2-GJ
	for grub-devel@gnu.org; Fri, 07 Dec 2007 21:54:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0ppu-0002Lz-8S
	for grub-devel@gnu.org; Fri, 07 Dec 2007 21:54:38 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J0ppt-0001Yx-Ux
	for grub-devel@gnu.org; Fri, 07 Dec 2007 21:54:38 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 07 Dec 2007 21:54:30 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 2E00F618FE1
	for <grub-devel@gnu.org>; Fri,  7 Dec 2007 21:54:30 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <871w9yq92y.fsf@lab.ossystems.com.br>
References: <1196963148.15804.44.camel@dv>
	<87mysnwvgn.fsf@lab.ossystems.com.br> <4758A4EA.4070109@casema.nl>
	<4759E011.9040104@nic.fi>  <871w9yq92y.fsf@lab.ossystems.com.br>
Content-Type: text/plain; charset=ISO-8859-1
Date: Fri, 07 Dec 2007 21:54:29 -0500
Message-Id: <1197082469.19352.12.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.1 (2.12.1-3.fc8) 
Content-Transfer-Encoding: 8bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Switching to git?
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
X-List-Received-Date: Sat, 08 Dec 2007 02:54:40 -0000

Hello!

On Fri, 2007-12-07 at 23:16 -0200, Otavio Salvador wrote:
> Vesa J‰‰skel‰inen <chaac@nic.fi> writes:

> > Git indeed has some nice features, but why I would hesitate its usage is
> > that it does not integrate well with some IDE's like Eclipse. I know
> > there has been some plugin (dead now?), but that is not ready for
> > mainstream use.

If you mean egit, it doesn't look dead to me with the last commit two
weeks ago and the last release two months ago:
http://repo.or.cz/w/egit.git

I'm not sure about the mainstream use, but projects in useless state
don't normally make releases.

> > Where as CVS and SVN works nicely. If I am not mistaken,
> > git is quite platform dependant... at least last time I looked at it, it
> > was coded like it.

Things are much better now, as far as I can tell.

> > That being said... I am not too strongly against switching to it.
> 
> That's why GIT has git-cvsserver so you can use plain CVS tools to
> commit in a GIT repository. ;-)

Yes, that may work too.  The git-cvsserver even mentions the Eclipse
plugin.  But perhaps we shouldn't enable git-cvsserver support in the
main repository.  It would be useful on local branches that get reviewed
before merging.

-- 
Regards,
Pavel Roskin


