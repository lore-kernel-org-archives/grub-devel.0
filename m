Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CKFFu-0002L3-UI
	for mharc-grub-devel@gnu.org; Wed, 20 Oct 2004 08:07:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CKFFt-0002JU-5F
	for grub-devel@gnu.org; Wed, 20 Oct 2004 08:07:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CKFFs-0002Ih-4S
	for grub-devel@gnu.org; Wed, 20 Oct 2004 08:07:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CKFFA-0001x6-8t
	for grub-devel@gnu.org; Wed, 20 Oct 2004 08:07:04 -0400
Received: from [193.45.208.6] (helo=griffin.skarpodata.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CKF7h-0007J9-HZ
	for grub-devel@gnu.org; Wed, 20 Oct 2004 07:59:22 -0400
Received: from localhost.localdomain (183.201.216.81.s-s.siw.siwnet.net
	[81.216.201.183])
	by griffin.skarpodata.com (8.12.10/8.12.10) with ESMTP id
	i9KDS9GE024725; Wed, 20 Oct 2004 15:28:09 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20041015223500.GA8099@miracle>
	<A6BCF5FC-2237-11D9-AB55-000A95A0560C@penguinppc.org>
	<874qkpsr5x.fsf@marco.marco-g.com>
From: Johan Rydberg <jrydberg@night.trouble.net>
Date: Wed, 20 Oct 2004 14:02:04 +0200
In-Reply-To: <874qkpsr5x.fsf@marco.marco-g.com> (Marco Gerards's message of
	"Wed, 20 Oct 2004 08:57:30 +0000")
Message-ID: <87brexa98j.fsf@night.trouble.net>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Cc: 
Subject: Re: [ppc patch] remove BAT mappings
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
X-List-Received-Date: Wed, 20 Oct 2004 12:07:50 -0000

Marco Gerards <metgerards@student.han.nl> writes:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> Any comments on this patch?
>
> I hope Johan can tell us more about this, he wrote this code.

No, I do not have any comments.  I just added the mappings to have a
known state when entering my OS (where the code originally came from.)

If removing them enables us to boot Linux?  Good.  Make them go away.

~j



