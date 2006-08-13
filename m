Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GCJ9F-0001A8-DA
	for mharc-grub-devel@gnu.org; Sun, 13 Aug 2006 12:49:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GCJ9D-00017z-Nq
	for grub-devel@gnu.org; Sun, 13 Aug 2006 12:49:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GCJ9D-00017I-6l
	for grub-devel@gnu.org; Sun, 13 Aug 2006 12:49:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GCJ9D-00017A-02
	for grub-devel@gnu.org; Sun, 13 Aug 2006 12:49:11 -0400
Received: from [207.69.195.71] (helo=pop-siberian.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GCJEp-0003mg-JH
	for grub-devel@gnu.org; Sun, 13 Aug 2006 12:54:59 -0400
Received: from user-0vvde2g.cable.mindspring.com ([63.246.184.80]
	helo=[192.168.0.103])
	by pop-siberian.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GCJ9C-000264-00
	for grub-devel@gnu.org; Sun, 13 Aug 2006 12:49:10 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87lkpszn0s.wl%jeroen@vrijschrift.org>
References: <87lkpszn0s.wl%jeroen@vrijschrift.org>
Content-Type: text/plain
Date: Sun, 13 Aug 2006 11:49:06 -0500
Message-Id: <1155487746.18244.2.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.2 (2.6.2-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: Support for reading LVM volumes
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
X-List-Received-Date: Sun, 13 Aug 2006 16:49:11 -0000

On Sun, 2006-08-13 at 17:13 +0200, Jeroen Dekkers wrote:
> I've just commited the code for reading LVM volumes. The only issue
> that I know of is that it currently doesn't support reading snapshot
> volumes. All the normal LVM volumes (striped and linear) are supported
> however.

Very nice. :)

> I'm going to work on adding support for LVM to grub-setup now. That's
> the last remaining thing in my SoC project.

What will happen to the google-soc2006 CVS branch when you're done?

-Hollis



