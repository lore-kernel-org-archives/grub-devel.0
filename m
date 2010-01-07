Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSuHS-0005Sk-Ia
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 10:28:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSuHP-0005RJ-KJ
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:28:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSuHK-0005Mr-1R
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:28:06 -0500
Received: from [199.232.76.173] (port=60917 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSuHJ-0005Mg-Oz
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:28:01 -0500
Received: from moutng.kundenserver.de ([212.227.17.8]:65171)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NSuHJ-0006sz-7U
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:28:01 -0500
Received: from [85.180.17.203] (e180017203.adsl.alicedsl.de [85.180.17.203])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0M8pEi-1Ncl61390W-00Ckos; Thu, 07 Jan 2010 16:27:57 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100107151345.GE3010@turki.gavron.org>
References: <20100107195957.793f75e7@shiva.selfip.org>
	<20100107151345.GE3010@turki.gavron.org>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 07 Jan 2010 16:27:56 +0100
Message-ID: <1262878076.11765.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/rZ5zJYt7Q1fLaUnrCM4sJrTBPiEMuiFx0Kfn
	pZ2x/+B+LrHbMwVzfwHVYdQaXSj80bYKTJFgArUot7cJVkV9N/
	e7W4NBLRogfie9cEJCdelLNQasfC0tT
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB 1.98 available in debian lenny, How to get fancy terminal ?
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
X-List-Received-Date: Thu, 07 Jan 2010 15:28:08 -0000

Am Donnerstag, den 07.01.2010, 10:13 -0500 schrieb Chris Jones:
> On Thu, Jan 07, 2010 at 09:29:57AM EST, J. Bakshi wrote:
> 
> > Hello everyone,
> > 
> > I am happy to see the availability of grub 1.98 in debian lenny
> after
> > the up-gradation I did yesterday night. The /boot/grub folder now
> > contains  unicode.pf2, unicode.ppf as well as GRUBtheme folder
> > containing winter etc. theme. Is there any doc to configure the
> > themes, vga terminal etc, so that I can do some experiment with all
> > these cool features ?
> 
> debian lenny?
[...]
> or are you talking about testing or unstable?
> 
> CJ

Even lenny backports still has 1.97 beta3.
I already thought I totally missed something but the usual Debian pages
don't tell about some mysterious upload.
Only Debian experimental (and my PPA for Ubuntu though) has Colin
Bennets theming code (gfxmenu).
But we don't ship them.

The only docs about it that exist currently are the ones on Colin's site
AFAIK:
http://grub.gibibit.com/
But they're outdated now, the theme format has been changed and Colin's
current themes don't work anymore AFAIK
-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



