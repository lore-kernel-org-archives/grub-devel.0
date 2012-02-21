Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzsRY-0007I5-9z
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 11:19:56 -0500
Received: from eggs.gnu.org ([140.186.70.92]:41955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzsRT-0007HL-9s
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:19:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzsRN-00025y-IM
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:19:51 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:33231)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzsRN-000249-G1
	for grub-devel@gnu.org; Tue, 21 Feb 2012 11:19:45 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 1805BD23A; Tue, 21 Feb 2012 11:19:43 -0500 (EST)
Date: Tue, 21 Feb 2012 11:19:43 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Freeze on 27 February
Message-ID: <20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F43C25C.2040106@gmail.com>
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
X-List-Received-Date: Tue, 21 Feb 2012 16:19:55 -0000

On Tue, Feb 21, 2012 at 05:12:12PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Hello, it's to announce that from 27th of February the GRUB will be
> frozen for 2.00 release. From that date on, no new features will be
> committed only bugfixes.
> If you have a patch which you think should be included in 2.00 you
> can ping me about it but I might answer that it's postponed after
> 2.00
> @Richard Laager: Which of ZFS patches aren't committed yet? It's a
> bit tricky to see which ones were superseeded.

Any chance all these warnings will get fixed so powerpc can compile
without using --disable-werror?

At this point I can't figure out what to do to convince gcc that aliasing
the list structure should be allowed.  It looks like the way lists are
done in grub is simply a big hack that gcc doesn't like.

--=20
Len Sorensen

