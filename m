Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DuXEm-0005r0-Nh
	for mharc-grub-devel@gnu.org; Mon, 18 Jul 2005 11:08:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DuXEg-0005nu-9w
	for grub-devel@gnu.org; Mon, 18 Jul 2005 11:08:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DuXEa-0005kL-8l
	for grub-devel@gnu.org; Mon, 18 Jul 2005 11:08:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DuXEZ-0005jQ-Pq
	for grub-devel@gnu.org; Mon, 18 Jul 2005 11:08:43 -0400
Received: from [216.148.227.89] (helo=rwcrmhc12.comcast.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DuXKL-0000kF-0b
	for grub-devel@gnu.org; Mon, 18 Jul 2005 11:14:41 -0400
Received: from [192.168.1.102]
	(c-24-61-140-138.hsd1.ma.comcast.net[24.61.140.138])
	by comcast.net (rwcrmhc14) with SMTP
	id <20050718150128014009s2k0e>; Mon, 18 Jul 2005 15:01:29 +0000
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <200507171739.31922.okuji@enbug.org>
References: <200507171739.31922.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <4cb126a7b4c84b969c8959bf8fb239af@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 18 Jul 2005 11:01:10 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: release planning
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
X-List-Received-Date: Mon, 18 Jul 2005 15:08:51 -0000

On Jul 17, 2005, at 11:39 AM, Yoshinori K. Okuji wrote:
>
> If there is no objection, I'd like to release the first version of 
> GRUB 2 for
> developers at the beginning of August, whatever status it is in. At the
> moment, I'm devoting myself into bugfixes and incorporation of 
> workarounds
> from GRUB Legacy. I'm also going to implement a simple installer for
> GNU/Linux within this month.

Great!

> After that, I'd like to keep releasing new versions constantly. 
> Hopefully, one
> per two or three months. The version numbers will be 1.9x, until we 
> make GRUB
> 2 stable enough on PC.

For me, for PowerPC, the question has been first "can we replace 
current bootloaders?" and second "what features can we add to compel 
people to switch?" I think releasing GRUB2 without all the features of 
GRUB 0.9x would be a tough sell... but of course, I'm talking about end 
users here. Developers and early adopters may find it interesting 
enough even in its current state.

-Hollis



