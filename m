Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OiUTq-0000kW-5u
	for mharc-grub-devel@gnu.org; Mon, 09 Aug 2010 11:41:38 -0400
Received: from [140.186.70.92] (port=56031 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OiUTk-0000kJ-1s
	for grub-devel@gnu.org; Mon, 09 Aug 2010 11:41:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OiUTf-0000OM-F9
	for grub-devel@gnu.org; Mon, 09 Aug 2010 11:41:31 -0400
Received: from statsclub.uwaterloo.ca ([129.97.134.17]:47209
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OiUTf-0000Nw-Cx
	for grub-devel@gnu.org; Mon, 09 Aug 2010 11:41:27 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 3D8EB19A6
	for <grub-devel@gnu.org>; Mon,  9 Aug 2010 11:41:26 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 2B85163B7; Mon,  9 Aug 2010 11:41:26 -0400 (EDT)
Date: Mon, 9 Aug 2010 11:41:26 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100809154126.GT2632@caffeine.csclub.uwaterloo.ca>
References: <4C511DF0.3080306@gmail.com> <4C558924.2040201@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4C558924.2040201@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Fallback to scanning OF tree if no devaliases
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
X-List-Received-Date: Mon, 09 Aug 2010 15:41:37 -0000

On Sun, Aug 01, 2010 at 04:48:04PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> As I already told on IRC such a behaviour isn't of a good design. A
> simple example is when one add a devalias and then all other disks
> disappear. Moreover in experimental branch I have a solution for such a
> problem: we scan all the devices and then show only the simpliest form.
> That code just needs some testing. Could you do that? I'm sorry for not
> having been available for last few days and this resulted in a mountain
> of useless work by Doug and Lennart. I assume that the rest of this
> thread is a discussion of this issue and is moot given the code which i=
s
> already in experimental. If it's not a case please start a new thread
> per issue

Where do I find that?  I would love to test it.

I currently have the machine down because someone made a mistake that
killed the box (or so they thought).  Nothing actually wrong with the
box fortunately, but it means I can spend a few hours testing things
before getting back to normal use again.

--=20
Len Sorensen

