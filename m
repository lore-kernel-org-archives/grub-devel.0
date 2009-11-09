Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7Wh5-0007Um-A1
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 11:02:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7Wh2-0007Tv-Cm
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:02:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7Wgw-0007T0-OX
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:02:11 -0500
Received: from [199.232.76.173] (port=40706 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7Wgv-0007Sl-HT
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:02:05 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47891 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N7Wgu-00072Z-Go
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:02:04 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N7Wgs-0000Dr-3M
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:02:02 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N7Wgr-0001Cq-It
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:02:01 +0100
Date: Mon, 9 Nov 2009 17:02:01 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091109160201.GA4584@thorin>
References: <20091022203206.GA6773@thorin> <4AE1C046.8000404@gmail.com>
	<20091024123656.GA28987@thorin> <4AE38810.3040707@gmail.com>
	<20091108161342.GA6803@thorin>
	<a5d587fb0911090749t65d5a45aobcda29475971c6d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a5d587fb0911090749t65d5a45aobcda29475971c6d@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Bazaar as main repository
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
X-List-Received-Date: Mon, 09 Nov 2009 16:02:12 -0000

On Mon, Nov 09, 2009 at 04:49:58PM +0100, Michal Suchanek wrote:
> 2009/11/8 Robert Millan <rmh@aybabtu.com>:
> >
> > Hi,
> >
> > Vladimir would like to do this move;  I would like too, and can only assume
> > that Colin Watson would be satisfied with it.
> >
> > So far nobody protested, and we finally sorted out the corruption problems.
> >
> > I stop resyncing with SVN now.  All developers are encouraged to commit
> > directly to Bazaar (either trunk, experimental or personal branch depending
> > on the nature of changes).
> 
> Hello,
> 
> is there a tool similar to git-svn that would import bzr repository into git?

I think there is, but I'll let someone who knows better reply on that.

> Or will the be the bzr development mirrored in the svn repository?

No plans for that.

> brz is very obscure system and even if it's good it may be hard to get
> started with.

Can you be more specific?  I've only used it for a few weeks, and let aside
the problems related to svn->bzr conversion or bzr+ssh:// interaction, I
found it very easy to figure out.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


