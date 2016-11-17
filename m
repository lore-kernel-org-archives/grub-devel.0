Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c7RU3-0004oz-T4
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2016 13:32:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33088)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c7RU1-0004nU-8g
	for grub-devel@gnu.org; Thu, 17 Nov 2016 13:32:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c7RTy-0005GE-37
	for grub-devel@gnu.org; Thu, 17 Nov 2016 13:32:25 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:35674)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c7RTx-0005FV-OI
	for grub-devel@gnu.org; Thu, 17 Nov 2016 13:32:22 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1669363AbcKQScQ (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 17 Nov 2016 19:32:16 +0100
Date: Thu, 17 Nov 2016 19:32:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: hufman@gmail.com, grub-devel@gnu.org
Cc: arvidjaar@gmail.com, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: Patch: Improve HTTP time by sending Connection:close
Message-ID: <20161117183216.GA5612@router-fw-old.local.net-space.pl>
References: <CAFfisSxz7=6+3_45198omJRRO58Sa2aXX-dwguZToLHfrMyEBQ@mail.gmail.com>
	<20161115132157.GD16470@router-fw-old.local.net-space.pl>
	<CAA91j0Xq+wzOM=Y=eESTbEnSDNujoy9oNw-nbTkDVmw8VXM8LQ@mail.gmail.com>
	<20161115204451.GF16470@router-fw-old.local.net-space.pl>
	<CAFfisSyqUcPG9GEhzQri1zzoEmMc=yHtz=n=NEnEPoC03apgYA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFfisSyqUcPG9GEhzQri1zzoEmMc=yHtz=n=NEnEPoC03apgYA@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 17 Nov 2016 18:32:26 -0000

On Tue, Nov 15, 2016 at 01:43:16PM -0800, Walter Huf wrote:
> GRUB has a bug where it waits a minimum of 400ms for every file it fetches
> over HTTP, unless the server serves it with Transfer-Encoding:chunked or
> the file just happens to be split into 20 TCP packets. When using
> pxeboot.img built with just pxe and http module (following instructions
> from https://www.gnu.org/software/grub/manual/html_node/Network.html), this
> causes an initial text menu to take about 7 seconds to load with all the
> modules being dynamically fetched.

I agree that this looks like a bug.

> The SOB (statement of benefit?) of this patch is to fix this bug with the
> smallest change to existing data structures and logic.

I meant Signed-off-by: ...
In your case it should look like:

Signed-off-by: Walter Huf <hufman@gmail.com>

> GRUB specifically checks for existing connections that are attached to file
> objects when seeking and closes them. New file requests don't have any
> sockets attached, and so it always opens a new connection to fetch new
> files. Adding the Connection:close header does not reduce performance.

I am not sure that I correctly understand what is written above but it seems
to me that we have a problem with HTTP connection close. So, I think that
there are two ways to fix it:
  - if server accepts Connection:keepalive then we should use existing
    connection as long as possible and transfer all/(maximum number of?)
    files,
  - if it does not then we should close HTTP connection immediately
    after file transfer and open another one for a new transfer.

> The alternate patch on that bug ticket is a larger change, involving
> changing a (module-internal) data structure. I was also less sure of the
> flow of logic in http_receive(), so I did not immediately suggest it. It
> seems that the GRUB project is understandably conservative about changes,
> so I first provided the change that would have the smallest side-effect.

Patch size is important factor but not crucial one. First of all it
should properly fix a given bug and do not introduce regressions.

> I couched my phrasing with "I believe" and "I think" because I am not sure
> if I've fully understood the 3000+ lines of undocumented C code in net.c,
> netbuff.c, http.c, and tcp.c in only one week. I submitted this bug to

I prefer to spend more time on code/functionality analysis than provide fix which
is based on vague imagination. So, that is why I am asking for more details.

> bring a performance problem to your attention, and included a possible

Thanks for doing that!

> patch that fixes it for me, in the hope that someone on the project who is
> familiar with this code can review it and offer feedback.

I think that we are doing that right now.

> If the suggestion is to instead implement a more complete implementation of
> Connection:keepalive, I can try that out and offer a rough patch to improve

I am not convinced that we should play with Connection:keepalive.
Please look above.

> that. As a newcomer to this project, I would feel more comfortable
> contributing a small change to fix the problem immediately instead of a
> large possibly-breaking change.

As I said earlier, size of a given patch is not very important (at least for me).
It have to be correct. So, please dive into the code and understand how it works.
If you are not sure send questions to the list then somebody familiar with a given
chunk will try to explain what is going on. We are happy to help. Though you must
put some effort to provide correct patch too. Otherwise it does not work.

Daniel

