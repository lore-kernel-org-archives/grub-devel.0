Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8alx-00045M-Nh
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 09:35:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8alu-00043o-I2
	for grub-devel@gnu.org; Thu, 12 Nov 2009 09:35:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8alo-00041A-TI
	for grub-devel@gnu.org; Thu, 12 Nov 2009 09:35:37 -0500
Received: from [199.232.76.173] (port=33485 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8alo-00040m-8o
	for grub-devel@gnu.org; Thu, 12 Nov 2009 09:35:32 -0500
Received: from moutng.kundenserver.de ([212.227.17.10]:63270)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N8aln-0002uZ-KP
	for grub-devel@gnu.org; Thu, 12 Nov 2009 09:35:32 -0500
Received: from [85.180.46.174] (e180046174.adsl.alicedsl.de [85.180.46.174])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MLQwc-1N990431wA-0005O4; Thu, 12 Nov 2009 15:35:30 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20091112121234.GA28300@thorin>
References: <20091111215002.GA17025@thorin>
	<1257976838.2864.73.camel@fz.local> <20091112104247.GB27359@thorin>
	<20091112121234.GA28300@thorin>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 12 Nov 2009 15:35:29 +0100
Message-ID: <1258036529.4591.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+lh5OiAQsuKd48FBH7j+GIZNs2PImyR4Xf5nf
	dYCQhydOoP9n6R4QPatjRna0NK08DbtLyhYwRgbXy3+Ri86nVz
	kqFUgX+3MuM2ZXY5eeIZD1h3OfIpPV5
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Unification of grub-mkrescue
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
X-List-Received-Date: Thu, 12 Nov 2009 14:35:39 -0000

Am Donnerstag, den 12.11.2009, 13:12 +0100 schrieb Robert Millan:
> On Thu, Nov 12, 2009 at 11:42:47AM +0100, Robert Millan wrote:
> > > and support for floppy
> > > images.
> > 
> > I didn't consider this critical, but I'm fine with adding it back if
> > someone finds a way to do it cleanly.
> 
> Sorry, I confused this with something else.  It's actually trivial;  I
> will
> do this before commit.
> 

Thanks. Even in my opinion this isn't that critical.
Todays computers probable rarely have a floppy drive.
But if you have one and a spare floppy it's pretty useful.
Oh why do I _now_ get this idea only and not before. *sigh*
(See #grub why ;))

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



