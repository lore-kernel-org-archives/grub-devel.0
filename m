Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4odl-0008Fo-9g
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 22:58:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4odj-0008EH-9s
	for grub-devel@gnu.org; Fri, 06 Jun 2008 22:58:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4odh-0008BA-Ai
	for grub-devel@gnu.org; Fri, 06 Jun 2008 22:58:46 -0400
Received: from [199.232.76.173] (port=44212 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4odh-0008An-57
	for grub-devel@gnu.org; Fri, 06 Jun 2008 22:58:45 -0400
Received: from c60.cesmail.net ([216.154.195.49]:4689)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K4odg-0003Hk-TT
	for grub-devel@gnu.org; Fri, 06 Jun 2008 22:58:45 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 06 Jun 2008 22:58:43 -0400
Received: from c-76-98-11-151.hsd1.pa.comcast.net
	(c-76-98-11-151.hsd1.pa.comcast.net [76.98.11.151]) by
	webmail.spamcop.net
	(Horde MIME library) with HTTP; Fri, 06 Jun 2008 22:58:43 -0400
Message-ID: <20080606225843.r2e8ndxtq844ckcc-cebfxv@webmail.spamcop.net>
Date: Fri, 06 Jun 2008 22:58:43 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080604233536.GA21711@thorin> <20080606155649.GA13255@thorin>
	<1212792832.1893.17.camel@dv> <20080606233843.GB7956@thorin>
In-Reply-To: <20080606233843.GB7956@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Sat, 07 Jun 2008 02:58:47 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Fri, Jun 06, 2008 at 06:53:52PM -0400, Pavel Roskin wrote:
>> On Fri, 2008-06-06 at 17:56 +0200, Robert Millan wrote:
>> > Committed.
>>
>> I believe it's wrong.
>
> You mean that the lines I removed were wrong, or that my commit is wrong?

The commit is wrong.

> I thought you agreed that those lines were bogus.

No, I explained why they were needed.  Sorry, I must have been unclear.

> If not, then we'd have
> to figure out why sector 0 of the partition can be accessed directly via
> hexdump.

Absolutely.

>> By the way, the current GRUB just failed to install on my test system.
>> After I rebooted it, GRUB hung on startup after showing "GRUB".
>
> Please run a regression test, if you can.

I could boot from the rescue CD, so it's not that bad.

I'm looking at the problem now.

-- 
Regards,
Pavel Roskin


