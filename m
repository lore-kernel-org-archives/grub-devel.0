Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRA43-0006wT-BJ
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 14:18:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRA42-0006vK-B9
	for grub-devel@gnu.org; Thu, 07 Aug 2008 14:18:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRA3z-0006rY-On
	for grub-devel@gnu.org; Thu, 07 Aug 2008 14:18:17 -0400
Received: from [199.232.76.173] (port=33358 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRA3z-0006rO-Jx
	for grub-devel@gnu.org; Thu, 07 Aug 2008 14:18:15 -0400
Received: from gateway13.websitewelcome.com ([67.18.72.140]:54878)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KRA3z-0000NQ-Gy
	for grub-devel@gnu.org; Thu, 07 Aug 2008 14:18:15 -0400
Received: (qmail 1160 invoked from network); 7 Aug 2008 18:24:36 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway13.websitewelcome.com with SMTP; 7 Aug 2008 18:24:36 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:53675
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1KRA3v-0001kg-Em
	for grub-devel@gnu.org; Thu, 07 Aug 2008 13:18:11 -0500
Date: Thu, 7 Aug 2008 11:17:14 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080807111714.2b1f36e9@gibibit.com>
In-Reply-To: <ca0f59980808071052h2c94ba23qa30057c934dd1545@mail.gmail.com>
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
	<20080806113530.GA2718@thorin>
	<ca0f59980808060809q795e484arb8b1181fcc717ac4@mail.gmail.com>
	<20080806195736.GA30755@thorin>
	<ca0f59980808070105w56c4fd23uc0345c6bc2b6f8f5@mail.gmail.com>
	<20080807102150.GB23424@thorin>
	<ca0f59980808070419n4500babfh4fc5a2016b4199d2@mail.gmail.com>
	<ca0f59980808071052h2c94ba23qa30057c934dd1545@mail.gmail.com>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.11; i686-pc-linux-gnu)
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
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Thu, 07 Aug 2008 18:18:18 -0000

I just have a couple of suggestions:

On Fri, 8 Aug 2008 01:52:07 +0800
Bean <bean123ch@gmail.com> wrote:

> On Thu, Aug 7, 2008 at 7:19 PM, Bean <bean123ch@gmail.com> wrote:
> 1.  date [MMDDhhmm[[CC]YY][.ss]]
> 
> Set/Display current datetime, to set date, The format is the same as
> the date command, you can also use - or : to seperate the numbers. For
> example:
> 
> date 0902
> Sep, 2.
> 
> date 10-05-13-15
> Oct 5, 13:15

I know the reason for using that format is to be compatible with the
Unix 'date' command, but I find it impossible to remember the arcane
format it accepts.  Do you think it would be more straightforward to
accept the ISO standard date format (ISO 8601).  For instance:

   date 2008-10-05T13:15
   (5 October 2008)

or, as syntactic sugar, let each argument be either a time or date:

   date 2008-10-05 13:15


> 2. crontab min hour day_of_month month day_of_week

This really doesn't allow you to edit a crontab, does it?  If not, is
there a more appropriate name we could use instead of 'crontab'?
Perhaps 'testdate' or something?

Regards,
Colin


