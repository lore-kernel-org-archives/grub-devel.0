Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FpVag-0005ue-Bb
	for mharc-grub-devel@gnu.org; Sun, 11 Jun 2006 15:27:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FpVae-0005uV-G4
	for grub-devel@gnu.org; Sun, 11 Jun 2006 15:27:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FpVac-0005uI-QT
	for grub-devel@gnu.org; Sun, 11 Jun 2006 15:27:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FpVac-0005uF-Nw
	for grub-devel@gnu.org; Sun, 11 Jun 2006 15:27:14 -0400
Received: from [207.152.70.127] (helo=baz.foobar-qux.org)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FpVjB-0006al-5l
	for grub-devel@gnu.org; Sun, 11 Jun 2006 15:36:05 -0400
Received: from baz.foobar-qux.org (localhost.foobar-qux.org [127.0.0.1])
	by baz.foobar-qux.org (8.13.3/8.13.3) with ESMTP id k5BJR7EP040660
	for <grub-devel@gnu.org>; Sun, 11 Jun 2006 14:27:10 -0500 (CDT)
	(envelope-from hde@foobar-qux.org)
Received: (from hde@localhost)
	by baz.foobar-qux.org (8.13.3/8.13.3/Submit) id k5BJR6wJ040657;
	Sun, 11 Jun 2006 14:27:06 -0500 (CDT)
	(envelope-from hde@foobar-qux.org)
X-Authentication-Warning: baz.foobar-qux.org: hde set sender to
	hde@foobar-qux.org using -f
Sender: hde@baz.foobar-qux.org
Mail-Copies-To: hde@gnu.org
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <86mzcju2xf.fsf@baz.foobar-qux.org>
	<20060611191029.GA30009@neonescio.viaisn.org>
From: hde@foobar-qux.org (Harley D. Eades III)
Date: 11 Jun 2006 14:27:06 -0500
In-Reply-To: <20060611191029.GA30009@neonescio.viaisn.org>
Message-ID: <86hd2rtrw5.fsf@baz.foobar-qux.org>
User-Agent: Gnus/5.09 (Gnus v5.9.0) Emacs/21.3
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: Re: Patch for successful compilation on FreeBSD Release-6.1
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
X-List-Received-Date: Sun, 11 Jun 2006 19:27:16 -0000

Jeroen Dekkers <jeroen@vrijschrift.org> writes:

> On Sun, Jun 11, 2006 at 10:28:44AM -0500, Harley D. Eades III wrote:
> > Hello, I managed to work up a small patch for grub2.  She makes it
> > possible to build grub2 on FreeBSD Release-6.1.  There is one thing
> > I am not sure on. In configure.ac I had to move the lines which
> > restore the compiler flags above the checks for _start etc..see the
> > patch.  I would like as much feedback as possible.  Thanks. :)
> 
> The problem with the compiler flags should have been fixed with this
> change:
> 
> 2006-05-31  Jeroen Dekkers  <jeroen@dekkers.cx>
> 
>         * configure.ac: Don't set host_m32 for x86_64. Also reset LIBS
>         for the target-specific tests. Make sure that we also have the
>         up-to-date target variables for those tests.
> 
> 
> If I read your patch correctly you haven't updated to recent CVS
> yet. Can you try whether this fix also works for you?
> 
Sure thing. :)  Thanks for the reply.

Cheers
Harley


