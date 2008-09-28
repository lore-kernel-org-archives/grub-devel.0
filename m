Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kjx87-0007zD-6z
	for mharc-grub-devel@gnu.org; Sun, 28 Sep 2008 10:20:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kjx85-0007yQ-2k
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:20:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kjx83-0007y6-84
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:20:08 -0400
Received: from [199.232.76.173] (port=53117 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kjx83-0007y3-5K
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:20:07 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:57854)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Kjx82-0001u8-EB
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:20:07 -0400
Received: from [85.180.4.148] (e180004148.adsl.alicedsl.de [85.180.4.148])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1Kjx7n0kXy-0007fz; Sun, 28 Sep 2008 16:19:51 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080928133239.GB23805@thorin>
References: <1222355826.4395.7.camel@fz.local> <20080928133239.GB23805@thorin>
Content-Type: text/plain
Date: Sun, 28 Sep 2008 16:19:50 +0200
Message-Id: <1222611590.4086.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18qKlGyTL14Jx79+qG3vlxV1i33+Hk5Ne5tmMY
	+dpvwUMp/AnzzQbtk6NBk8H3EOkv3HkQe3Rc/k0A5soAGwdK/F
	bOqVKZdn5i+8R5Q5HyBjaTlMguFvUwd
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] treat multiple slashes like one for JFS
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
X-List-Received-Date: Sun, 28 Sep 2008 14:20:09 -0000

Am Sonntag, den 28.09.2008, 15:32 +0200 schrieb Robert Millan:
> On Thu, Sep 25, 2008 at 05:17:06PM +0200, Felix Zielcke wrote:
> > Here's a patch to handle things like //boot/// for JFS which doestn't do
> > it currently but Linux does it.
> > 
> > This was already brought up 2004 but I wonder why this isn't included
> > http://lists.gnu.org/archive/html/grub-devel/2004-08/msg00043.html
> > 
> > Probable this can be right now commited but as always I just want to be
> > on the safe side.
> 
> Assuming you tested it works, I don't see anything wrong in the code.

Yep I tested it first :)

> > +      while (*next == '/')
> > +	{
> > +	  next[0] = '\0';
> > +	  next++;
> > +	}
> 
> This seems to incorporate a one-liner of code from Tomas Ebenlendr, I'd
> recommend to mention that in the changelog.

Ok commited with a hint that it's based on code from Tomas Ebenlendr.



