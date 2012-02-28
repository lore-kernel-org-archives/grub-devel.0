Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S2Q5t-0003Aj-RU
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2012 11:40:05 -0500
Received: from eggs.gnu.org ([208.118.235.92]:58272)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S2Q5m-000381-Qp
	for grub-devel@gnu.org; Tue, 28 Feb 2012 11:40:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S2Q5O-0005MW-N6
	for grub-devel@gnu.org; Tue, 28 Feb 2012 11:39:58 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:37880)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S2Q5O-0005M8-J5
	for grub-devel@gnu.org; Tue, 28 Feb 2012 11:39:34 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 4D7E8349; Tue, 28 Feb 2012 11:39:32 -0500 (EST)
Date: Tue, 28 Feb 2012 11:39:32 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Frozen
Message-ID: <20120228163932.GO13612@caffeine.csclub.uwaterloo.ca>
References: <4F4C4CE8.6010001@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F4C4CE8.6010001@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Tue, 28 Feb 2012 16:40:04 -0000

On Tue, Feb 28, 2012 at 04:41:28AM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Hello, all. As of now trunk is officially frozen. Now the feature
> patches should be committed to experimental until 2.00 is released.
> Exceptions are still possible but need to be discussed separately.
> Following actions are allowed in trunk:
> - Bugfixes as long as they are unlikely to add more bugs.
> - Documentation updates.
> - Adding TRANSLATORS comments. Please avoid changing strings from
> now on except if they are seriously wrong in order to ensure good
> translations for 2.00
> I'm now running a battery of tests and once they are completed and I
> caught some sleep it will be uploaded to alpha.gnu.org.
> Following pending patches *may* qualify for freeze exceptions:
> - relocatable kernel support due to problems associated with
> overlaying EFI structures.
> - EDID support for EFI. It's small, unintrusive and enhances video
> - Submenus. Late arrival, seems to be unintrusive

I should do another powerpc build of trunk to make sure we got all the
warnings now.

--=20
Len Sorensen

