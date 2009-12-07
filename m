Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHl24-0007zB-2t
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 16:22:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHl21-0007yE-Oo
	for grub-devel@gnu.org; Mon, 07 Dec 2009 16:22:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHl1x-0007v2-3r
	for grub-devel@gnu.org; Mon, 07 Dec 2009 16:22:09 -0500
Received: from [199.232.76.173] (port=46747 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHl1w-0007uu-PP
	for grub-devel@gnu.org; Mon, 07 Dec 2009 16:22:04 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:39077
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NHl1w-0006In-DF
	for grub-devel@gnu.org; Mon, 07 Dec 2009 16:22:04 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 7511028415526
	for <grub-devel@gnu.org>; Mon,  7 Dec 2009 22:22:03 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 18D24CF117; Mon,  7 Dec 2009 21:22:14 +0000 (GMT)
Date: Mon, 7 Dec 2009 21:22:14 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091207212214.GD30719@pina.cat>
References: <20091205193102.GA25867@pina.cat> <20091205202423.GB32638@thorin>
	<20091205204324.GA7066@pina.cat> <20091206002810.GA12045@pina.cat>
	<20091207132412.GA4991@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091207132412.GA4991@nubol.oskuro.net>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: normal/*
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
X-List-Received-Date: Mon, 07 Dec 2009 21:22:10 -0000


Hi,

On Dec/07/2009, Jordi Mallach wrote:
> On Sun, Dec 06, 2009 at 12:28:11AM +0000, Carles Pina i Estany wrote:
> > Is it fine to have a translatable string ended with a space? I think
> > that it's fine (same case than \n, even thought in this case msgfmt is
> > not warning).

[...]

> IME, if it's not difficult to get rid of it, it better to do it for
> safety, because it's a common translator mistake.

I will remove the spaces. Only in one place is not straight but it's not
difficult.

Thanks,

-- 
Carles Pina i Estany
	http://pinux.info


