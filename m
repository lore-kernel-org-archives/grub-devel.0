Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Knxub-0004kS-Ai
	for mharc-grub-devel@gnu.org; Thu, 09 Oct 2008 11:58:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KnxuZ-0004hn-Rb
	for grub-devel@gnu.org; Thu, 09 Oct 2008 11:58:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KnxuY-0004fW-2H
	for grub-devel@gnu.org; Thu, 09 Oct 2008 11:58:47 -0400
Received: from [199.232.76.173] (port=41824 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KnxuX-0004eh-Cv
	for grub-devel@gnu.org; Thu, 09 Oct 2008 11:58:45 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:52432)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KnxuV-0007Uu-8f
	for grub-devel@gnu.org; Thu, 09 Oct 2008 11:58:44 -0400
Received: from fz (e180061180.adsl.alicedsl.de [85.180.61.180])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KnxuU0mS5-0005Is; Thu, 09 Oct 2008 17:58:42 +0200
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
References: <20080801144818.GA17609@thorin>
	<20080801153934.GA20000@thorin>	<CA8D6422F1E0436399F3A76CD929DE91@fz>	<200810072124.47987.okuji@enbug.org>	<1223546020.4143.1.camel@fz.local>
	<1223566611.28088.30.camel@dv>
In-Reply-To: <1223566611.28088.30.camel@dv>
Date: Thu, 9 Oct 2008 17:58:38 +0200
Message-ID: <001801c92a27$e5a61dd0$b0f25970$@de>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Office Outlook 12.0
Thread-Index: AckqJPEp3KOGetwiSn6laRSipCAytwAAfLog
Content-Language: de
X-Provags-ID: V01U2FsdGVkX18BKDol9JVg/RncuiCX6iA6PMOTTGe3pW1W6UE
	Xc3wyCkFtjnw2+Vc4h018uq1X3UaVWd52PB1PJ0Pj4etv6Rj9F
	5krVNNnyJ8gQa9wp0sOQehlFJkvAvXt
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: rename grub to grub-legacy ?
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
X-List-Received-Date: Thu, 09 Oct 2008 15:58:48 -0000

> -----Original Message-----
> From: grub-devel-bounces+fzielcke=3Dz-51.de@gnu.org =
[mailto:grub-devel-
> bounces+fzielcke=3Dz-51.de@gnu.org] On Behalf Of Pavel Roskin
> Sent: Thursday, October 09, 2008 5:37 PM
> To: The development of GRUB 2
> Subject: Re: rename grub to grub-legacy ?
>=20
> I believe Okuji wanted to use a different naming scheme, that would =
put
> "grub2" or "grub-legacy" above trunk.  You may want to check it to
> avoid
> moving things twice.

Right, there was already a topic about the SVN structure I totally =
forgot about:

http://lists.gnu.org/archive/html/grub-devel/2008-07/msg00248.html

> All the above notwithstanding, I'm still skeptical about the whole
> moving idea based on my experience with other projects.  Repositories
> are for developers and should be used in the way that minimizes
> troubles
> for developers rather than reduces the entry barrier for newbies.

I think grub-legacy is dead from developer POV or am I wrong?

But you're right if we change things then we should do this only once,
so I'm now not that sure what to do now.



