Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Cc1wb-0006Oz-LE
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2004 08:33:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Cc1wa-0006Ok-OE
	for grub-devel@gnu.org; Wed, 08 Dec 2004 08:33:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Cc1wa-0006OU-8H
	for grub-devel@gnu.org; Wed, 08 Dec 2004 08:33:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Cc1wa-0006OK-3T
	for grub-devel@gnu.org; Wed, 08 Dec 2004 08:33:24 -0500
Received: from [193.45.208.6] (helo=griffin.skarpodata.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1Cc1mQ-0006MT-Qr
	for grub-devel@gnu.org; Wed, 08 Dec 2004 08:22:55 -0500
Received: from localhost.localdomain (183.201.216.81.s-s.siw.siwnet.net
	[81.216.201.183])
	by griffin.skarpodata.com (8.12.10/8.12.10) with ESMTP id
	iB8El5ld025030; Wed, 8 Dec 2004 15:47:05 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87sm6iqs9s.fsf@night.trouble.net>
	<87acsqp3fe.fsf@marco.marco-g.com> <87k6rtoyrj.fsf@night.trouble.net>
	<87hdmxhufk.fsf@marco.marco-g.com> <87fz2hotzi.fsf@night.trouble.net>
	<87d5xlhtcb.fsf@marco.marco-g.com> <87brd4q5wq.fsf@night.trouble.net>
From: Johan Rydberg <jrydberg@night.trouble.net>
Date: Wed, 08 Dec 2004 14:34:32 +0100
In-Reply-To: <87brd4q5wq.fsf@night.trouble.net> (Johan Rydberg's message of
	"Wed, 08 Dec 2004 14:24:37 +0100")
Message-ID: <877jnsq5g7.fsf@night.trouble.net>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Cc: 
Subject: Re: multiboot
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
X-List-Received-Date: Wed, 08 Dec 2004 13:33:25 -0000

Johan Rydberg <jrydberg@night.trouble.net> writes:

> +#{@name}: #{objs_str}
> +	$(BUILD_CC) -o $@ $^ $(BUILD_LDFLAGS) $(#{prefix}_LDFLAGS)

Should be $(CC) of course.  Anyway, the patch was just to promote my
idea.

~j



