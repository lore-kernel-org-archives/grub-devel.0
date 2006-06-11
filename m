Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FpVKV-00013r-Jr
	for mharc-grub-devel@gnu.org; Sun, 11 Jun 2006 15:10:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FpVKU-00013S-4T
	for grub-devel@gnu.org; Sun, 11 Jun 2006 15:10:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FpVKR-000133-Gp
	for grub-devel@gnu.org; Sun, 11 Jun 2006 15:10:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FpVKR-000130-BQ
	for grub-devel@gnu.org; Sun, 11 Jun 2006 15:10:31 -0400
Received: from [82.94.249.43] (helo=neonescio.viaisn.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1FpVSz-0005QT-Pa
	for grub-devel@gnu.org; Sun, 11 Jun 2006 15:19:22 -0400
Received: from jeroen by neonescio.viaisn.org with local (Exim 4.50 #1)
	id 1FpVKP-0007oP-RF
	for grub-devel@gnu.org; Sun, 11 Jun 2006 21:10:29 +0200
Date: Sun, 11 Jun 2006 21:10:29 +0200
From: Jeroen Dekkers <jeroen@vrijschrift.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060611191029.GA30009@neonescio.viaisn.org>
References: <86mzcju2xf.fsf@baz.foobar-qux.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <86mzcju2xf.fsf@baz.foobar-qux.org>
User-Agent: Mutt/1.5.9i
Sender: Jeroen Dekkers <jeroen@dekkers.cx>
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
X-List-Received-Date: Sun, 11 Jun 2006 19:10:34 -0000

On Sun, Jun 11, 2006 at 10:28:44AM -0500, Harley D. Eades III wrote:
> Hello, I managed to work up a small patch for grub2.  She makes it
> possible to build grub2 on FreeBSD Release-6.1.  There is one thing
> I am not sure on. In configure.ac I had to move the lines which
> restore the compiler flags above the checks for _start etc..see the
> patch.  I would like as much feedback as possible.  Thanks. :)

The problem with the compiler flags should have been fixed with this
change:

2006-05-31  Jeroen Dekkers  <jeroen@dekkers.cx>

        * configure.ac: Don't set host_m32 for x86_64. Also reset LIBS
        for the target-specific tests. Make sure that we also have the
        up-to-date target variables for those tests.


If I read your patch correctly you haven't updated to recent CVS
yet. Can you try whether this fix also works for you?

Jeroen Dekkers



