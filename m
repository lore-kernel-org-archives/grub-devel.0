Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MyxzP-0005hu-8y
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 21:21:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MyxzN-0005hZ-4Y
	for grub-devel@gnu.org; Fri, 16 Oct 2009 21:21:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyxzH-0005gr-Ki
	for grub-devel@gnu.org; Fri, 16 Oct 2009 21:21:43 -0400
Received: from [199.232.76.173] (port=49308 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyxzH-0005go-Eq
	for grub-devel@gnu.org; Fri, 16 Oct 2009 21:21:39 -0400
Received: from c60.cesmail.net ([216.154.195.49]:52504)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MyxzH-0005u1-36
	for grub-devel@gnu.org; Fri, 16 Oct 2009 21:21:39 -0400
Received: from unknown (HELO smtprelay1.cesmail.net) ([192.168.1.111])
	by c60.cesmail.net with ESMTP; 16 Oct 2009 21:21:38 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay1.cesmail.net (Postfix) with ESMTPSA id 8633734C6D;
	Fri, 16 Oct 2009 21:21:37 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: David Miller <davem@davemloft.net>
In-Reply-To: <20091016.054440.193711272.davem@davemloft.net>
References: <20091012.032838.82254107.davem@davemloft.net>
	<4AD70E53.80004@gmail.com> <1255646501.13480.32.camel@mj>
	<20091016.054440.193711272.davem@davemloft.net>
Content-Type: text/plain
Date: Fri, 16 Oct 2009 21:21:36 -0400
Message-Id: <1255742496.2746.26.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: phcoder@gmail.com, bean123ch@gmail.com, grub-devel@gnu.org
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Sat, 17 Oct 2009 01:21:45 -0000

On Fri, 2009-10-16 at 05:44 -0700, David Miller wrote:
> From: Pavel Roskin <proski@gnu.org>
> Date: Thu, 15 Oct 2009 18:41:41 -0400
> 
> > This makes me think that checks for __bswapsi2 and  __bswapdi2 will fail
> > on Sparc64, even if those functions are present and even if
> > --disable-werror is used.
> 
> They worked perfectly fine for me on a real system with
> a real compiler and glibc.
> 
> If you're going to use cross compilation to test, use
> a full cross toolset and glibc build not some hacked
> up uclibc thing.

I have tested the current GRUB on PowerPC.  It's Fedora 11 with a real
glibc.  I added __ashldi3 to the arguments of AC_CHECK_FUNCS.  The check
fails.  Yet __ashldi3 is present in libgcc and is exported
unconditionally.

The reason is that -nostdlib is added to CFLAGS immediately above 
AC_CHECK_FUNCS.  -nostdlib disables linking against libgcc.

I believe the checks for __bswapsi2 __bswapdi2 would fail on sparc64 for
the same reason.

Also, I believe the effect of -Werror on the test will be seen on
sparc64.  Adding -Werror should be after all tests and there should be a
big warning in configure.ac telling not to add tests after that point.

> I also believe that even if it still fails for you,
> native building is more important to work than cross
> building situations.

It is a native build and the current code.

The whole reason I removed the checks is because they stopped working
correctly when the target libc requirement was eliminated.  Restoring
the checks without removing -nostdlib not going to help.

I'm surprised that my code is being reverted immediately before the
release and the result is not tested.  It's one thing to revert the code
that has just been committed, and it's entirely different when the code
has been in the repository for months.

-- 
Regards,
Pavel Roskin


