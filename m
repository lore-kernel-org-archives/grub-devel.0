Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvdnQ-0006kB-6i
	for mharc-grub-devel@gnu.org; Sat, 27 Mar 2010 17:43:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvdnO-0006io-SM
	for grub-devel@gnu.org; Sat, 27 Mar 2010 17:43:54 -0400
Received: from [140.186.70.92] (port=59143 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvdnM-0006h9-8s
	for grub-devel@gnu.org; Sat, 27 Mar 2010 17:43:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1NvdnK-0005bU-EF
	for grub-devel@gnu.org; Sat, 27 Mar 2010 17:43:52 -0400
Received: from relay2-v.mail.gandi.net ([217.70.178.76]:45749)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1NvdnK-0005bI-6y
	for grub-devel@gnu.org; Sat, 27 Mar 2010 17:43:50 -0400
X-Originating-IP: 217.70.178.45
Received: from mfilter4-d.gandi.net (mfilter4-d.gandi.net [217.70.178.45])
	by relay2-v.mail.gandi.net (Postfix) with ESMTP id A655B135D9
	for <grub-devel@gnu.org>; Sat, 27 Mar 2010 22:43:48 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at mfilter4-d.gandi.net
Received: from relay2-v.mail.gandi.net ([217.70.178.76])
	by mfilter4-d.gandi.net (mfilter4-d.gandi.net [217.70.178.45])
	(amavisd-new, port 10024)
	with ESMTP id aSddkYGuphqr for <grub-devel@gnu.org>;
	Sat, 27 Mar 2010 22:43:45 +0100 (CET)
X-Originating-IP: 80.32.81.197
Received: from mail.pina.cat (197.Red-80-32-81.staticIP.rima-tde.net
	[80.32.81.197]) (Authenticated sender: pina@pina.cat)
	by relay2-v.mail.gandi.net (Postfix) with ESMTPSA id 1BBFF135D7
	for <grub-devel@gnu.org>; Sat, 27 Mar 2010 22:43:39 +0100 (CET)
Received: from pinux (cpc2-hari6-0-0-cust86.hari.cable.virginmedia.com
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id 9193B288F305F
	for <grub-devel@gnu.org>; Sat, 27 Mar 2010 22:43:38 +0100 (CET)
Received: from pinux (localhost.localdomain [127.0.0.1])
	by pinux (Postfix) with ESMTP id B0800723C5
	for <grub-devel@gnu.org>; Sat, 27 Mar 2010 21:43:37 +0000 (GMT)
Received: by pinux (Postfix, from userid 1000)
	id 7C1DF723BB; Sat, 27 Mar 2010 21:42:37 +0000 (GMT)
Date: Sat, 27 Mar 2010 21:42:37 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100327214237.GA19079@pina.cat>
References: <20100319235656.GA1677@pina.cat> <4BACDA08.4050503@gmail.com>
	<20100327005416.GA14529@pina.cat>
	<20100327112954.GA2376@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100327112954.GA2376@nubol.oskuro.net>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext util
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
X-List-Received-Date: Sat, 27 Mar 2010 21:43:55 -0000


Hi,

On Mar/27/2010, Jordi Mallach wrote:

> On Sat, Mar 27, 2010 at 12:54:16AM +0000, Carles Pina i Estany wrote:
> > > According to gettext manual usage messages must be internationalised on
> > > per-option basis to allow reuse of e.g. --help desciption and to avoid
> > > the whole big message to be marked as fuzzy if only one option changes.
> > 
> > I'm surprised, specially because if I get the gettext project as a
> > reference:
> > http://git.savannah.gnu.org/cgit/gettext.git/tree/gettext-runtime/src/gettext.c?id=c81a5234a673f6fbc0f8b7ea8f18ef73021b0a2e#n252
> > 
> > They are not doing. Other projects that I can remember where my LUG has
> > done things (e.g. tar) is not done in this way.
> > 
> > I don't have any probem to change in Grub, I just wonder if people is
> > expecting it :-/
> > 
> > I'm adding Jordi Mallach to the CC
> 
> Whether gettext itself is doing it or not, I'll stick to my
> experience.  As a translator, I am *really* fed up of trying to fish
> in a huge help output to find a tiny change that made the whole string
> fuzzy and so on.

These changes doesn't happen often

> This is now less of a problem with the tools that support showing the
> "previous" string (#|), but it's a huge pain nevertheless.
> 
> If you want to make translator's life easier, I'd totally go with per
> option messages. If alignment is a problem (how?), I guess translation
> comments could be useful to describe how the translated string should
> look like.
> 
> I assume you mean:
> 
>   --help                          Show this help string.
>   --eggs                          Get two eggs from the fridge, crack them
>                                   and put them on hot olive oil.
> 
> It'd be difficult to align "Show" with "Get". I'd say that this
> depends a lot on the editor you use. Emacs at least makes it easy to
> calculate if you got it right or wrong.

I'm not convinced to change it (yet :-) ).

gettext manual says:
"""
Translatable strings should be limited to one paragraph; don't let a
single message be longer ***than ten lines.*** The reason is that when
the translatable string changes, the translator is faced with the task
"""
[...]
( http://www.gnu.org/software/gettext/manual/gettext.html ) 

I have not seen any program (again, yet, maybe Grub will be the first
one) to split the messages in this way. Emacs helps to calculate the
alignment, but other programs helps to compare the current and the
previous message. So the gettext manual is maybe a bit outdated. Plus,
these messages in Grub doesn't change often.

10 lines is reasonable in most cases.

So my concerns:
a) It change a common practise (even when it's not the best one).
Translators expects the way that it has been done until now, and I would
like that somebody that it's not Grub (small i18n project) starts the
change

b) Makes the alignment more difficult

c) Makes the code a bit less clear

Comment: sadly our grub.po already has someo of these long messages.
Would you change it and "force" the translators to change? Or have the
Grub domain with some long strings as short strings?

Maybe Colin has things to say too.

If next messages goes to the same direction (splitting) I'll propose a
way to split some non-gettexted message in Grub and then apply the same
to the other ones.

(Mmm... a nice start would be to split the very-repeated:
"  -h, --help                display this message and exit\n"
"  -V, --version             print version information and exit\n"
"  -v, --verbose             print verbose messages\n"
"\n"
"Report bugs to <%s>.\n"

In different sentences for all messsages.
)

Cheers,

-- 
Carles Pina i Estany
	http://pinux.info


