Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5AUf-0003Um-A4
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 01:32:29 -0400
Received: from [140.186.70.92] (port=40950 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4bJa-0000TI-TZ
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:58:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bugzilla@colorremedies.com>) id 1Q4bJX-0001Xn-6k
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:58:40 -0400
Received: from qmta06.emeryville.ca.mail.comcast.net ([76.96.30.56]:49882)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bugzilla@colorremedies.com>) id 1Q4bJW-0001X0-R1
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:58:39 -0400
Received: from omta12.emeryville.ca.mail.comcast.net ([76.96.30.44])
	by qmta06.emeryville.ca.mail.comcast.net with comcast
	id R3qG1g0080x6nqcA63ybDs; Tue, 29 Mar 2011 15:58:35 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.119.66])
	by omta12.emeryville.ca.mail.comcast.net with comcast
	id R3yY1g00R1S2VG88Y3yZSL; Tue, 29 Mar 2011 15:58:34 +0000
Mime-Version: 1.0 (Apple Message framework v1082.1)
Content-Type: text/plain; charset=us-ascii
From: Chris Murphy <bugzilla@colorremedies.com>
In-Reply-To: <imst9c$qmh$1@dough.gmane.org>
Date: Tue, 29 Mar 2011 09:58:32 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <2913A42B-33C4-4FE1-8826-52626032F566@colorremedies.com>
References: <239CEBDEE83EB949A48B6DB812AA19F602C47A30@ex2.zuv.uni-muenchen.de>
	<imst9c$qmh$1@dough.gmane.org>
To: Patrick Strasser <patrick.strasser@tugraz.at>
X-Mailer: Apple Mail (2.1082.1)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.56
X-Mailman-Approved-At: Thu, 31 Mar 2011 01:32:26 -0400
Cc: help-grub@gnu.org, grub-devel@gnu.org
Subject: Re: Full documentation for GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Mar 2011 15:58:44 -0000


On Mar 29, 2011, at 9:19 AM, Patrick Strasser wrote:
>=20
> Moreover googling is no alternative to proper documentation.
> I'd like to contribute examples that I found to the grub docs, but the
> manual gives no hint how to do so... ;-)

GRUB Legacy documentation is a severe mind bender. It is made up for by =
users posting solutions in various locations. Learning GRUB took me more =
effort than it should have given its limited scope and I attribute it =
entirely to incoherent documentation.

And GRUB2 documentation is vastly worse, made all the more problematic =
by massive architectural changes in GRUB2. Personally I find this to =
demonstrate a total lack of discipline and leadership that a hammer was =
not laid down by someone to say, effectively, "thou shalt not add in new =
features or change things, unless you are willing to document them in =
some coherent manner." Only GRUB developers understand this now. It's an =
insider's job. It's simply not possible for willing 3rd party technical =
writers (I am one) to come in and sort through the train wreck.

> It's the developers task and skill to document features.

I agree, but from this outsider's perspective, it's abundantly clear the =
developers have totally abdicated on this. And the consequences are =
unsurprising. Users are complaining, even though they should not have to =
really interact with GRUB if it is working correctly. But more =
importantly it has totally fractured support among distributions. Those =
developers looked at GRUB and found the documentation to be so hideous, =
and the changes so non-obvious and non-trivial that many (maybe most) =
have decided not to implement. It is not due to laziness that Red Hat =
continues to hack GRUB Legacy, even for EFI support.

Chris Murphy=

