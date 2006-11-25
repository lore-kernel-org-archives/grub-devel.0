Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GnnHT-0007Kf-Ue
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 21:28:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GnnHS-0007KQ-Qw
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:28:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GnnHS-0007K4-3C
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:28:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GnnHR-0007K1-U9
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:28:37 -0500
Received: from [207.69.195.66] (helo=pop-canoe.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gnmz0-0006iu-IN
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:09:34 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-canoe.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1Gnmyy-0004Zk-00
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:09:32 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4564B959.10102@sun.com>
References: <iss.8f960c3c.4ebf.45648480.44026.78@relay0i.sun.com>
	<4564B959.10102@sun.com>
Content-Type: text/plain
Date: Fri, 24 Nov 2006 20:09:30 -0600
Message-Id: <1164420570.3827.16.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: multiboot2: variable data size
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
X-List-Received-Date: Sat, 25 Nov 2006 02:28:39 -0000

On Wed, 2006-11-22 at 12:55 -0800, Joe Bonasera wrote:
> If grub2 really needs to make the
> format/content variant, I would much rather see it vary based on the
> target OS type. Or better yet, just always use the larger size data
> types/content - even for 32 bit booting. 

I agree; I think experience has shown that not changing the data size at
all is the best solution. That will also simplify the GRUB
implementation, and I will make that change (to code and spec) soon.

-Hollis



