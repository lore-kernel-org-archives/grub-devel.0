Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXO2k-0008GR-ND
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 19:03:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXO2j-0008Fn-FY
	for grub-devel@gnu.org; Tue, 19 Jan 2010 19:03:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXO2e-0008D7-I0
	for grub-devel@gnu.org; Tue, 19 Jan 2010 19:03:29 -0500
Received: from [199.232.76.173] (port=59122 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXO2e-0008Cx-70
	for grub-devel@gnu.org; Tue, 19 Jan 2010 19:03:24 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:60858
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NXO2d-0006KC-LN
	for grub-devel@gnu.org; Tue, 19 Jan 2010 19:03:23 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id 588D9288F3017
	for <grub-devel@gnu.org>; Wed, 20 Jan 2010 01:03:20 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 86B5ECB9AA; Wed, 20 Jan 2010 01:03:19 +0100 (CET)
Date: Wed, 20 Jan 2010 00:03:19 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100120000319.GC32001@pina.cat>
References: <20100118001016.GA12122@pina.cat> <4B54600A.4050904@gmail.com>
	<20100118135335.GA28365@pinux.info> <4B547786.7050509@gmail.com>
	<20100118192537.GA14242@pina.cat> <20100119232130.GM8599@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100119232130.GM8599@thorin>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: keyboard layout patches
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
X-List-Received-Date: Wed, 20 Jan 2010 00:03:29 -0000


Hi,

On Jan/20/2010, Robert Millan wrote:
> On Mon, Jan 18, 2010 at 07:25:37PM +0000, Carles Pina i Estany wrote:
> > > Also keyboard_layouts is pretty small. Perhaps we can just make
> > > *_keyboard depend on it and put US keyboard into it as default and shave
> > > some complexity this way
> > 
> > How it would work in rescue mode and at_keyboard? I mean, extreme cases
> > that Grub for some reason could not reach the keyboard layout file.
> 
> What's the total size we're talking about?

Layout files are 268 bytes (128 for standard layout, 128 for shift and
some headers, 8 bytes for filemagic, 4 bytes for version)

keyboard_layouts.mod is 3164. Aprox 520 with error messages, maybe now
is too much detailed.

-- 
Carles Pina i Estany
	http://pinux.info


