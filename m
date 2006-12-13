Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuLTE-0001LL-1O
	for mharc-grub-devel@gnu.org; Tue, 12 Dec 2006 23:11:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuLTA-0001IL-2F
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:11:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuLT4-0001Dt-43
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:11:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuLT3-0001Df-LH
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:11:41 -0500
Received: from [207.69.195.63] (helo=pop-satin.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuLT3-0001et-Am
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:11:41 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-satin.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GuLSy-0004QD-00
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:11:36 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200612122346.23678.okuji@enbug.org>
References: <20061204144520.GL3690@schottelius.org>
	<200612052046.53034.okuji@enbug.org> <1165623424.23364.74.camel@basalt>
	<200612122346.23678.okuji@enbug.org>
Content-Type: text/plain
Date: Tue, 12 Dec 2006 22:11:27 -0600
Message-Id: <1165983087.10549.7.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: disk vs partition numbering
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
X-List-Received-Date: Wed, 13 Dec 2006 04:11:48 -0000

On Tue, 2006-12-12 at 23:46 +0100, Yoshinori K. Okuji wrote:
> 
> The critical thing is how to reduce new things that people would have to study 
> for using a program. GRUB Legacy made a mistake, since nearly all operating 
> systems use 0-based for disks, and 1-based for partitions.

Since I'm used to Linux, which assigns disks letters rather than
numbers, I was unaware that other OSs like BSD number disks from 0.
Since that's the case, and neither 0 nor 1 will make sense to people
expecting "a", I'm OK with 0.

> Now, some people say that this is inconsistent against GRUB Legacy. OK. I 
> admit it. But which is more important in a long run: easy for existing users 
> to migrate to GRUB 2, or easy for new comers to adapt GRUB 2? How difficult 
> is it that existing users know GRUB now follows the same rule as others? How 
> difficult is it that beginners study a rule different from others, so not 
> intuitive at all?

Yes, I definitely agree with the decision to number partitions from 1.
(Hopefully we can do the same with menu entries too. :) Making this
change at a time when the config file syntax changes is the only good
opportunity.

-Hollis



