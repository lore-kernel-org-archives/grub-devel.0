Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QvPsB-0005p1-3R
	for mharc-grub-devel@gnu.org; Mon, 22 Aug 2011 04:28:43 -0400
Received: from eggs.gnu.org ([140.186.70.92]:54151)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1QvPs8-0005ob-Aq
	for grub-devel@gnu.org; Mon, 22 Aug 2011 04:28:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1QvPs7-0002RM-Ba
	for grub-devel@gnu.org; Mon, 22 Aug 2011 04:28:40 -0400
Received: from mailout-de.gmx.net ([213.165.64.23]:35765)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1QvPs6-0002RD-UZ
	for grub-devel@gnu.org; Mon, 22 Aug 2011 04:28:39 -0400
Received: (qmail invoked by alias); 22 Aug 2011 08:28:35 -0000
Received: from 165.126.46.212.adsl.ncore.de (HELO 192.168.2.69)
	[212.46.126.165]
	by mail.gmx.net (mp067) with SMTP; 22 Aug 2011 10:28:35 +0200
X-Authenticated: #2145628
X-Provags-ID: V01U2FsdGVkX18MYd1z7i4MLeNR29YpaxehkA1CeLjg9OKPW3n8io
	FfE/Gqe+KNfsuv
Date: Mon, 22 Aug 2011 10:28:41 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: Request for review of attached patches for hybrid GPT/MBR
Message-Id: <98928026131716@192.168.2.69>
X-Y-GMX-Trusted: 0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 213.165.64.23
Cc: cjwatson@ubuntu.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 22 Aug 2011 08:28:41 -0000

Hi,

Josh Triplett wrote:
> > Do you know if the approach you use for hybrid images could also work
> > (with adaptation) for the existing hybrid images bootable via USB or CD
> > .iso?  I'd love to create combination images which can work via all the
> > methods you mention and also work as a CD .iso.

Colin Watson wrote:
> While that would indeed be really useful, I think the work for that
> needs to be done in xorriso (in addition to the work Matthew Garrett has
> been doing in isohybrid).

Vladimir Serbinenko wrote:
> His work has nothing to do with creating hybrid images. And it's only
> about GRUB accepting broken partition tables.

So xorriso is not really involved in this thread ?

If there is interest in GPT production by xorriso, then i would be
willing to implement it. Just describe the desired feature and give
me pointers to background informations.

I am not aware of pending wishes for isohybrid production.
So Colin, please give me some more hints in private, if there is anything
that xorriso should learn.


Have a nice day :)

Thomas
 

