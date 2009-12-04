Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGfnc-0004TV-Ig
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 16:34:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGfnb-0004Sc-BQ
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:34:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGfna-0004S1-Ns
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:34:47 -0500
Received: from [199.232.76.173] (port=48829 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGfna-0004Rs-IA
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:34:46 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:32827 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NGfna-0006cY-0A
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:34:46 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 1A04824C5DC;
	Fri,  4 Dec 2009 13:34:40 -0800 (PST)
Date: Fri, 04 Dec 2009 13:34:39 -0800 (PST)
Message-Id: <20091204.133439.20496286.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20091204205825.GF1528@thorin>
References: <4B181E03.4080600@gmail.com>
	<20091203.130309.159359980.davem@davemloft.net>
	<20091204205825.GF1528@thorin>
X-Mailer: Mew version 6.2 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: Fix sparc64 build...
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Dec 2009 21:34:47 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Fri, 4 Dec 2009 21:58:25 +0100

> On Thu, Dec 03, 2009 at 01:03:09PM -0800, David Miller wrote:
>> 
>> Thanks, but I don't feel comfortable enough with bzr yet.
>> 
>> I had to struggle just to get things checked out, as the bzr
>> package in Debian stable is too old to use to access to repo.
>> 
>> (For the record I disagree with the source control system choosen,
>>  and the fact that a common current Linux distribution doesn't even
>>  provide a version of the tool necessary to access the repo really
>>  convinces me further of that.)
> 
> For a Lenny system the following should do the trick:
> 
>   echo "deb http://backports.org/debian lenny-backports main" | sudo tee -a /etc/apt/sources.list
>   gpg --keyserver pgp.mit.edu --recv-keys 16BA136C
>   gpg --export -a 16BA136C | sudo apt-key add -
>   sudo apt-get update
>   sudo apt-get install -t lenny-backports bzr

That's not a straightforward and low barrier of entry for new
developers who want to simply check out the grub code and start
contributing.  That's my point.

Do you want lots of people involved, or do you want people to have
to jump through hoops and go out of their way to get at your tree?

Heck, for this reason alone, subversion was a better situation.

Mercurial, GIT, or pretty any other distributed source control system
would have worked out of the box with the client versions provided in
debian stable and other distributions.

So, I still believe BZR was a bad choice of a source control system.

And how many times have you guys wrecked your repository already?
:-)


