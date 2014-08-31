Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XOExb-0004RK-I1
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2014 19:55:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50698)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1XOExS-0004PJ-Dn
	for grub-devel@gnu.org; Sun, 31 Aug 2014 19:55:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1XOExK-0007rK-VD
	for grub-devel@gnu.org; Sun, 31 Aug 2014 19:54:54 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:54770)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1XOExK-0007oD-SQ
	for grub-devel@gnu.org; Sun, 31 Aug 2014 19:54:46 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id C28D934F96
	for <grub-devel@gnu.org>; Sun, 31 Aug 2014 19:54:19 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Sun, 31 Aug 2014 19:54:19 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Sun, 31 Aug 2014 19:54:19 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Has anyone integrate openSSL into GRUB?
Message-ID: <20140831235419.GH17690@csclub.uwaterloo.ca>
References: <CAA0a8nXUjyAYqiTneyzm=bE7iuxv5ytY6uTqR9fRs3Yw_0pHhQ@mail.gmail.com>
	<20140830024631.GG17690@csclub.uwaterloo.ca>
	<alpine.GSO.2.00.1408302250270.3503@oretfbsg>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.GSO.2.00.1408302250270.3503@oretfbsg>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Sun, 31 Aug 2014 23:55:02 -0000

On Sat, Aug 30, 2014 at 10:50:51PM -0700, Seth Goldberg wrote:
>   Licenses can always be modified with exceptions.  I believe he was
> mainly asking about from a technical perspective, though.

Well given grub is a gnu project, I highly doubt any exception would
be considered.  So no, licenses can not always be modified (certainly
the linux kernel license isn't going to change).  Sometimes it is worth
considering if the result would ever be useable, before even bothering
to look at the technical bits.

If there is a need for any ssl like stuff in grub I would imagine gnutls
would be the obvious thing to look at instead.

-- 
Len Sorensen

