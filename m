Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZrKj-0008Sz-Cf
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2010 14:44:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZrKh-0008QZ-Fz
	for grub-devel@gnu.org; Tue, 26 Jan 2010 14:44:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZrKc-0008JF-BP
	for grub-devel@gnu.org; Tue, 26 Jan 2010 14:44:14 -0500
Received: from [199.232.76.173] (port=49490 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZrKc-0008J3-5k
	for grub-devel@gnu.org; Tue, 26 Jan 2010 14:44:10 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:56978
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NZrKb-0002r5-K7
	for grub-devel@gnu.org; Tue, 26 Jan 2010 14:44:09 -0500
Received: from pinux (unknown [82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id 23D97288F305F
	for <grub-devel@gnu.org>; Tue, 26 Jan 2010 20:44:08 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 3427027CA4; Tue, 26 Jan 2010 19:44:07 +0000 (GMT)
Date: Tue, 26 Jan 2010 19:44:07 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100126194407.GB31591@pina.cat>
References: <dd80fa511001210519t1a866220v7eb909868ae0cda7@mail.gmail.com>
	<4B585690.8090602@gmail.com> <1264160815.29881.61.camel@EK>
	<4B5EB1A5.5040200@gmail.com> <1264500247.3195.22.camel@EK>
	<4B5ED93A.4040000@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B5ED93A.4040000@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Antialiased fonts patch.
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
X-List-Received-Date: Tue, 26 Jan 2010 19:44:16 -0000


Hi,

On Jan/26/2010, Vladimir '??-coder/phcoder' Serbinenko wrote:
> Evgeny Kolesnikov wrote:

> > So I can suggest to make division: 1-bit & indexed text layer vs
> > 8(32)-bit & RGBA layer. First is for speed, second (and third) 
> > is for beauty 
> Splitting speed/niceness is ok as long as they share most of the code
> and "speed" is default.

how much slower would be? (just for curiosity). 10 ms per screen or 20
seconds?

> Perhaps we can have a variable:
> set i_want_to_waste_time_in_booter=yes

I suggest "set i_want_high_quality_fonts=yes" (well, withought i_want).
I would say that mainly everybody knows that "high quality something"
usually has some payback.

> But before we can go to such length for beauty we would need native
> drivers first. No matter how you antialias if VBE accepts only
> 1024x768 which is stretched to 1280x800, it won't have any effect.
> Hence you need to port native drivers to grub.

I understand and agree.

-- 
Carles Pina i Estany
	http://pinux.info


