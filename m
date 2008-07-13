Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHsoF-0006g1-BZ
	for mharc-grub-devel@gnu.org; Sun, 13 Jul 2008 00:03:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHsoD-0006fo-SB
	for grub-devel@gnu.org; Sun, 13 Jul 2008 00:03:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHsoC-0006fN-Q7
	for grub-devel@gnu.org; Sun, 13 Jul 2008 00:03:37 -0400
Received: from [199.232.76.173] (port=53918 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHsoC-0006fK-MM
	for grub-devel@gnu.org; Sun, 13 Jul 2008 00:03:36 -0400
Received: from gateway12.websitewelcome.com ([69.93.82.6]:52900)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KHsoC-0008H8-7O
	for grub-devel@gnu.org; Sun, 13 Jul 2008 00:03:36 -0400
Received: (qmail 19435 invoked from network); 13 Jul 2008 04:08:28 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway12.websitewelcome.com with SMTP; 13 Jul 2008 04:08:28 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:42635
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KHso6-0002ZO-Gb; Sat, 12 Jul 2008 23:03:30 -0500
Date: Sat, 12 Jul 2008 21:03:20 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080712210320.47af8453@gibibit.com>
In-Reply-To: <200807130354.44386.okuji@enbug.org>
References: <200807130354.44386.okuji@enbug.org>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.10; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: okuji@enbug.org
Subject: Re: subversion repository structure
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
X-List-Received-Date: Sun, 13 Jul 2008 04:03:38 -0000

On Sun, 13 Jul 2008 03:54:44 +0200
"Yoshinori K. Okuji" <okuji@enbug.org> wrote:

> Hello,
> 
> Thank all of you for making effort on moving the version control
> system to Subversion. I think this is a big improvement, and I like
> it.
> 
> Now, I would like to talk about the structure. Currently, it looks
> like this:
> 
> trunk/
>       grub/
>       grub2/
> tags/
>       release*/
> branches/
>       prepare*/
> 
> IMO, this is not very convenient. This means that, when we want to
> create, say, version 1.99, we would tag both grub and grub2. This
> does not sound good to me.
> 
> So, I think that this would be more appropriate:
> 
> grub/
>       trunk/
>       tags/
>       branches/
> grub2/
>       trunk/
>       tags/
>       branches/
> 
> Since grub and grub2 are totally different, it would be better to
> segregate them completely this way.
> 
> What is your opinion?

I agree!  Your suggestion seems very logical.

Can we simply copy trunk/grub2 to grub2/trunk (and so on for the other
"branches")?  Then those of us mirroring the subversion tree might be
able to just switch to the new URL for trunk... I hope.

Regards,
Colin


