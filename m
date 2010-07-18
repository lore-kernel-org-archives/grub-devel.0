Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OaYO5-0005s9-Ka
	for mharc-grub-devel@gnu.org; Sun, 18 Jul 2010 14:14:53 -0400
Received: from [140.186.70.92] (port=35940 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OaYO1-0002P2-G9
	for grub-devel@gnu.org; Sun, 18 Jul 2010 14:14:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OaYKN-00008F-FQ
	for grub-devel@gnu.org; Sun, 18 Jul 2010 14:11:04 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:58450)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OaYKN-000083-8B
	for grub-devel@gnu.org; Sun, 18 Jul 2010 14:11:03 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OaYKM-0002jE-E0
	for grub-devel@gnu.org; Sun, 18 Jul 2010 18:11:02 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OaYKL-0005P9-00; Sun, 18 Jul 2010 19:11:01 +0100
Date: Sun, 18 Jul 2010 19:11:01 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100718181101.GL21862@riva.ucam.org>
References: <AANLkTim9k8JPgeFy9HQ9wkReHkk6aE6oAbmb_zkpc2ZI@mail.gmail.com>
	<4C42CB2D.1080003@duboucher.eu> <4C432627.7050701@jamadots.com>
	<20100718174201.GJ21862@riva.ucam.org>
	<4C434166.3010106@jamadots.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C434166.3010106@jamadots.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub update?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 18 Jul 2010 18:14:51 -0000

On Sun, Jul 18, 2010 at 02:01:10PM -0400, Henry W. Peters wrote:
> On 07/18/2010 01:42 PM, Colin Watson wrote:
>> The next screen after that should have a set of drives to select; this
>> has worked perfectly in my testing.  If it doesn't then that's a problem
>> at some other layer ...
>>
>> (You may have to use Tab to get to the OK button before pressing Return,
>> or something.)
>>
>> In any case, this isn't really a GRUB problem, but more a problem with
>> Debian; you should ask about it in some Debian context, perhaps
>> debian-user.
>
> Thanks for reply Colin.
>
> I needed to hit the tab button to highlight "<OK>" but now I get the  
> list, & it has a red cursor, that when I hit return in the appropriate  
> item, it goes to "<OK>" & I hit return, & get this:
[...]
> Of course, I select <No> & it brings me back to the option lists, etc.  
> again.How do I select an option?

Press Space with the relevant checkbox highlighted.

> I think this is a grub problem (insufficient (& rather non standard (?)  
> instructions to select options!).

This list deals with the upstream GRUB code.  The problems you are
having are with the Debian packaging (or, more strictly, with debconf's
dialog frontend, which isn't a part of the Debian GRUB packaging at all
although it does make use of it due to Debian packaging standards).  I
appreciate that it is not always easy for a user to tell the difference,
but that is why I am advising you.

The problem with having the dialog advise you to press Space is that the
method for selecting a checkbox varies depending on the frontend in use.
Many people will be using (e.g.) the GNOME frontend and if I made the
packaging advise you to press Space then this would make no sense to
them.

If you wish to continue this discussion, then perhaps you could file a
Debian bug report on the grub-pc package?  It's not really on-topic for
this list.

Cheers,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

