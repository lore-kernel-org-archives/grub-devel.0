Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkJWo-0003sY-49
	for mharc-grub-devel@gnu.org; Sun, 06 Sep 2009 11:19:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkJWl-0003r4-4K
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:19:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkJWg-0003oc-18
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:19:38 -0400
Received: from [199.232.76.173] (port=41943 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkJWf-0003oS-Tt
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:19:33 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:60600 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MkJWf-00056t-Jq
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:19:33 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MkJWc-00011a-PO
	for grub-devel@gnu.org; Sun, 06 Sep 2009 17:19:31 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MkJWc-000121-6o
	for grub-devel@gnu.org; Sun, 06 Sep 2009 17:19:30 +0200
Date: Sun, 6 Sep 2009 17:19:30 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090906151930.GF3548@thorin>
References: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
	<ca0f59980909010704l4d8bee3ewfa723212c0999c88@mail.gmail.com>
	<d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
	<20090901.152301.07080588.davem@davemloft.net>
	<20090903142155.GD6656@thorin>
	<20090906150328.GA2394@csmail.ucc.ie>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090906150328.GA2394@csmail.ucc.ie>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Sun, 06 Sep 2009 15:19:40 -0000

On Sun, Sep 06, 2009 at 04:03:28PM +0100, Neil Cafferkey wrote:
> 
> No offence, but this proposal strikes me as slightly lazy. In other words,
> I think these bugs should be identified instead of being "fixed" by
> declaring "your compiler is too old".

In this case, we weren't speaking about bugs we had, which would need to be
fixed, but about bugs in GCC, which had been presumably fixed in GCC, and for
which we were being dragged into keeping workarounds.

It turns out the problem in GCC is not really considered to be "fixable", and
therefore might not be seen as a bug.  So this discussion is now moot, but the
general principle stands.

> FWIW, I still use i386-elf-gcc 3.4.3 under Mac OS X, because (last time I
> checked) it's the most recent version available from macports.

I just checked.  There's now GCC 4.4, and even 4.5 snapshots.

> The fact is
> that a lot of people outside those who install a new version of Linux
> every six months or so are still using these old compilers.

Debian etch was released more than 2 years ago, and it already had GCC 4.1.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


