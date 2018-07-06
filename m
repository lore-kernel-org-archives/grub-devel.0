Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbUUU-00010d-U4
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 13:25:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fbUUS-0000ym-Lv
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:25:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fbUUO-0007YP-KL
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:25:52 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45207)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fbUUO-0007WE-8I
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:25:48 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1848996AbeGFRZp (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 6 Jul 2018 19:25:45 +0200
Date: Fri, 6 Jul 2018 19:25:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: awilliam@redhat.com
Cc: pjones@redhat.com, grub-devel@gnu.org
Subject: Re: Patch: allow the 'python' used to run gentpl.py to be configured
Message-ID: <20180706172545.GA14342@router-fw-old.local.net-space.pl>
References: <e112a05b8254cbe1305e7715378ce1b0cf8f4344.camel@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e112a05b8254cbe1305e7715378ce1b0cf8f4344.camel@redhat.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Fri, 06 Jul 2018 17:25:53 -0000

On Wed, Jul 04, 2018 at 10:08:53AM -0700, Adam Williamson wrote:
> gentpl.py is python2/3-agnostic, but there's no way to cause it
> to be run with any interpreter other than 'python', it's just
> hard-coded into Makefile.common that way. Adjust that to allow
> a make variable PYTHONBIN to be set to the desired interpreter.
> This will make it easier in situations where we specifically
> want to build with 'python2' or 'python3' or whatever.
>
> Signed-off-by: Adam Williamson <awilliam@redhat.com>

Thanks for the patch. However, I think that the configure should find
correct python binary and set PYTHON variable (instead of PYTHONBIN)
in the Makefile (good example is BUILD_CC variable in Makefile.in).
And there are more references to the python binary in other makefiles
which should be fixed too.

Daniel

