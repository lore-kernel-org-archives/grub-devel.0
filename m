Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnWOm-0004Ns-QM
	for mharc-grub-devel@gnu.org; Wed, 08 Aug 2018 17:53:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60199)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <brobecker@adacore.com>) id 1fnWOk-0004Nd-Ek
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:53:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <brobecker@adacore.com>) id 1fnWOf-0006E7-JV
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:53:42 -0400
Received: from rock.gnat.com ([205.232.38.15]:54429)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <brobecker@adacore.com>)
	id 1fnWOf-0006Dd-EF
	for grub-devel@gnu.org; Wed, 08 Aug 2018 17:53:37 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by filtered-rock.gnat.com (Postfix) with ESMTP id 8F790560F6;
	Wed,  8 Aug 2018 17:53:36 -0400 (EDT)
X-Virus-Scanned: Debian amavisd-new at gnat.com
Received: from rock.gnat.com ([127.0.0.1])
	by localhost (rock.gnat.com [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id EqxsrIOy3mZx; Wed,  8 Aug 2018 17:53:36 -0400 (EDT)
Received: from joel.gnat.com (localhost.localdomain [127.0.0.1])
	by rock.gnat.com (Postfix) with ESMTP id 374041164C8;
	Wed,  8 Aug 2018 17:53:36 -0400 (EDT)
Received: by joel.gnat.com (Postfix, from userid 1000)
	id 829EF87BD7; Wed,  8 Aug 2018 14:53:34 -0700 (PDT)
Date: Wed, 8 Aug 2018 14:53:34 -0700
From: Joel Brobecker <brobecker@adacore.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Paul Koning <paulkoning@comcast.net>,
	"Maciej W. Rozycki" <macro@linux-mips.org>,
	Cary Coutant <ccoutant@gmail.com>, Alan Modra <amodra@gmail.com>,
	Binutils <binutils@sourceware.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Recent removal of a.out and COFF support for sparc
Message-ID: <20180808215334.GO2432@adacore.com>
References: <20180808131659.GA1544@bubble.grove.modra.org>
	<643f686e-d568-978d-07ab-31a62336966f@physik.fu-berlin.de>
	<CAJimCsF6t4Py4wdAt0FevvO=E8RAEmfpKh0zFGLE5z12yxd7qA@mail.gmail.com>
	<91ae25c5-4af2-575f-b167-7e46027de7df@physik.fu-berlin.de>
	<CAJimCsG4ZhU0ftFGhPtAzpss7eE+D4YGFEH0rKOKEFMA5rckHQ@mail.gmail.com>
	<f13572f7-ffbd-fd17-11d0-56663dcdd7de@physik.fu-berlin.de>
	<alpine.LFD.2.21.1808081919380.18023@eddie.linux-mips.org>
	<e52e64e1-c770-e7bd-3877-2c409bec92d9@physik.fu-berlin.de>
	<6F5DD3AB-F40F-4353-B7DB-1C8C2B30EF87@comcast.net>
	<e24daec4-29df-6e60-1b9b-5c79abe219d8@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e24daec4-29df-6e60-1b9b-5c79abe219d8@physik.fu-berlin.de>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 205.232.38.15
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
X-List-Received-Date: Wed, 08 Aug 2018 21:53:43 -0000

> > There are also targets that do not support ELF.  And I know of no plans to remove those targets, or to remove the a.out support they rely on.  I'm maintainer for one of them.  
> 
> The SPARC OBP firmware is a target that does not support ELF which is why
> it is no longer possible to build binaries for this target despite being
> it an actively used target.
> 
> > Nor are there plans to trim the target set of gcc down to "current mainstream targets", whatever that might mean.
> 
> Well, yes, I just linked one of those gcc targets - the e500 target - earlier
> today. The m68k target in gcc is also constantly under threat because of the
> planned cc0 removal. Both the e500 and the m68k targets in gcc are actively
> used. The m68k target is still very popular despite its age.

These targets are actively used -- I get that. However, it is only a part
of the equation. What you are asking is that "someone" who does not have
a stake on these targets to bear the cost of maintaining those targets
alive. No matter how active the users are on that target, if no one
steps up to maintain them, these targets become a burden to the rest
of the community.

I don't think you have much chances of getting that decision to be
reverted by arguing how used the target was, simply because it doesn't
address the concern of resource drain. The only way I see it being
reversed is if someone shows that they are capable of maintaining
the target and commits to it.

-- 
Joel

