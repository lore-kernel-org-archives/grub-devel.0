Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZWxK-0002RQ-6C
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 16:58:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZWxG-0002Qg-Sy
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:58:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZWxB-0002QI-0M
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:58:41 -0500
Received: from [199.232.76.173] (port=36156 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZWxA-0002QF-Q1
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:58:36 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:41616
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NZWxA-0002cK-AT
	for grub-devel@gnu.org; Mon, 25 Jan 2010 16:58:36 -0500
Received: from pinux (unknown [82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id 5B10F288FBA28
	for <grub-devel@gnu.org>; Mon, 25 Jan 2010 22:58:33 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 3F4FAF799A; Mon, 25 Jan 2010 21:58:32 +0000 (GMT)
Date: Mon, 25 Jan 2010 21:58:32 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100125215832.GB17675@pina.cat>
References: <20100120233738.GB4749@pina.cat>
 <20100124210543.GC10054@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100124210543.GC10054@thorin>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: comment about grub_error, capitalisation and one commit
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
X-List-Received-Date: Mon, 25 Jan 2010 21:58:43 -0000


Hi,

On Jan/24/2010, Robert Millan wrote:
> On Wed, Jan 20, 2010 at 11:37:38PM +0000, Carles Pina i Estany wrote:
> > a) if someone has a better idea to avoid this mistake again than paying
> > attention I can implement.
> > b) Robert: I reverse it, fine?
> 
> I just removed capitalization of error strings in the whole file.  A
> generic check would be nice.  If you'd like to implement it, I think it
> should be possible to verify this entirely in build time.

I'll think about it "soon". Build time can be a bit difficult: if the
sentence starts with Linux / Unix / MS-DOS / ... then needs to be
capitalized (we can have a blacklist of words)

-- 
Carles Pina i Estany
	http://pinux.info


