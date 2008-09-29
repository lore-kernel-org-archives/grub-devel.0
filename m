Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkReQ-0007tn-Up
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2008 18:55:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkReO-0007th-AK
	for grub-devel@gnu.org; Mon, 29 Sep 2008 18:55:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkReN-0007t1-34
	for grub-devel@gnu.org; Mon, 29 Sep 2008 18:55:31 -0400
Received: from [199.232.76.173] (port=50097 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkReM-0007ss-VN
	for grub-devel@gnu.org; Mon, 29 Sep 2008 18:55:31 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:32977
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KkReM-0007rm-9h
	for grub-devel@gnu.org; Mon, 29 Sep 2008 18:55:30 -0400
Received: from pinux (60.61.221.87.dynamic.jazztel.es [87.221.61.60])
	by mail.pina.cat (Postfix) with ESMTP id 968AD288F30C6
	for <grub-devel@gnu.org>; Tue, 30 Sep 2008 00:55:27 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id D36A831C; Tue, 30 Sep 2008 00:55:15 +0200 (CEST)
Date: Tue, 30 Sep 2008 00:55:15 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080929225515.GB13509@pina.cat>
References: <20080926081627.GA8732@pina.cat> <20080926083411.GA8845@pina.cat>
	<1222427611.4210.1.camel@fz.local> <20080926121909.GB9530@pina.cat>
	<20080928133907.GC23805@thorin> <20080928214954.GB5259@pina.cat>
	<20080929145911.GB12979@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080929145911.GB12979@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: localization of Grub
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
X-List-Received-Date: Mon, 29 Sep 2008 22:55:32 -0000


Hi,

On Sep/29/2008, Robert Millan wrote:
> On Sun, Sep 28, 2008 at 11:49:54PM +0200, Carles Pina i Estany wrote:
> > >   - gettextise the util tools, so they can be translated as normal
> > >   programs.
> > 
> > ok! (I guess/hope that will be more "burocratic" work than new work)
> 
> It _is_ technical work I think, but less fun than the other part :-/

When I said burocratic it was not like "Spanish burocracy" :-)
I added locale support in another program (Python based). By
"burocratic" I was thinking the part adding _(    ) in all strings :-)

(adding locale support to a non locale program has been quite much
difficult and work... also I guess that there will be some problems
adding locale dependencies in Grub too)

> > I don't expect to have time until 22th October (aprox.). I have more
> > interest in the second part (it's "newer") than first part, but first
> > part has a practical and fast effects with (I think) less investment.
> 
> The second part also builds on the first, to some extent.  I.e. if you want
> to test gettext support in GRUB itself, you need some strings to translate,
> and these are provided by the .mo files which are only built if the build
> system supports that, etc.

I know

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


