Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NODZA-0003dL-1j
	for mharc-grub-devel@gnu.org; Fri, 25 Dec 2009 12:03:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NODZ8-0003cn-Q9
	for grub-devel@gnu.org; Fri, 25 Dec 2009 12:03:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NODZ4-0003aw-22
	for grub-devel@gnu.org; Fri, 25 Dec 2009 12:03:02 -0500
Received: from [199.232.76.173] (port=46418 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NODZ3-0003ar-Gs
	for grub-devel@gnu.org; Fri, 25 Dec 2009 12:02:57 -0500
Received: from moutng.kundenserver.de ([212.227.17.9]:49955)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NODZ2-0002Tf-OD
	for grub-devel@gnu.org; Fri, 25 Dec 2009 12:02:57 -0500
Received: from [85.180.33.184] (e180033184.adsl.alicedsl.de [85.180.33.184])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MIPfz-1NQ9tx2Puh-003fJ0; Fri, 25 Dec 2009 18:02:54 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20091224211728.GG12122@thorin>
References: <20091207142806.GB6439@riva.ucam.org>
	<20091207172522.GA31361@riva.ucam.org> <20091209214915.GF7093@thorin>
	<20091209230443.GH6439@riva.ucam.org> <20091210005527.GB15546@thorin>
	<1260439978.2890.4.camel@fz.local>  <20091224211728.GG12122@thorin>
Content-Type: text/plain; charset="UTF-8"
Date: Fri, 25 Dec 2009 18:02:53 +0100
Message-ID: <1261760573.3156.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18cOvKQIep7934VpvXYlBSUtm21m41VYMdIRQi
	lJuX4uA1v5SxJudpNPDfW/ofI7hm0bqVZc7s1Hsk0Ts7vIoCsQ
	G18Wpx58I069ycu3VnwCqQSAhlVtoS1
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] Dynamic device.map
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
X-List-Received-Date: Fri, 25 Dec 2009 17:03:03 -0000

Am Donnerstag, den 24.12.2009, 22:17 +0100 schrieb Robert Millan:
> On Thu, Dec 10, 2009 at 11:12:58AM +0100, Felix Zielcke wrote:
> > Am Donnerstag, den 10.12.2009, 01:55 +0100 schrieb Robert Millan:
> > > But first we'd need to figure out what we do with the "set
> root=xxx"
> > > backward compatibility hack.  Has it been a while long enough that
> > > we can remove support for GRUB installs that didn't come with UUID
> > > support? 
> > 
> > Well we still have Arthur Marsh' bug open that search --fs-uuid
> fails
> > with right UUID even though ls (hdx,y) shows it.
> 
> Uhm ISTR Vladimir fixed this one.

Yes in the meanwhile he commited the fix.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



