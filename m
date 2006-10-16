Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GZSpB-0005Qq-CS
	for mharc-grub-devel@gnu.org; Mon, 16 Oct 2006 09:48:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GZSp9-0005QL-Df
	for grub-devel@gnu.org; Mon, 16 Oct 2006 09:48:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GZSp4-0005Kg-Kh
	for grub-devel@gnu.org; Mon, 16 Oct 2006 09:48:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GZSp4-0005KJ-7V
	for grub-devel@gnu.org; Mon, 16 Oct 2006 09:48:06 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GZSyC-0006dD-52
	for grub-devel@gnu.org; Mon, 16 Oct 2006 09:57:32 -0400
Received: from [87.219.167.193] (helo=khazad.dyndns.org)
	by aybabtu.com with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1GZSoo-00042V-9Z; Mon, 16 Oct 2006 15:47:51 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1GZSp7-0006TK-MP; Mon, 16 Oct 2006 15:48:09 +0200
Date: Mon, 16 Oct 2006 15:48:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Otavio Salvador <otavio@debian.org>
Message-ID: <20061016134809.GA24773@khazad.dyndns.org>
References: <20061015101842.GC4265@khazad.dyndns.org>
	<8764elkryd.fsf@neumann.lab.ossystems.com.br>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8764elkryd.fsf@neumann.lab.ossystems.com.br>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
Cc: grub-devel@gnu.org, jason@debian.org,
	pkg-grub-devel@lists.alioth.debian.org
Subject: Re: update-grub2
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
X-List-Received-Date: Mon, 16 Oct 2006 13:48:11 -0000

On Sun, Oct 15, 2006 at 10:46:50PM -0200, Otavio Salvador wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > Hi there,
> >
> > This is my proposal for a new dessign in update-grub.  As you might know,
> > update-grub is a script used in Debian to generate GRUB config file.  Over time,
> > we've found that the monolithic dessign of that script made it difficult to
> > maintain and extend, and it ultimately has become bloated.  I'm redessigning it
> > to be simple, modular and easily extensible.
> 
> It looks great! It's simple and flexible.
> 
> Robert, we could start to implement it on Debian side to start to grab
> "plugins" for other uses. We should also check what's the current
> feature set of update-grub and start a campain inside of Debian to
> grab the need "plugins" to don't have regressions for end user.

I think we should wait to see what upstream (CCed) says.  If upstream GRUB
includes this feature, then it's an upstream issue for the other projects as
well.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


