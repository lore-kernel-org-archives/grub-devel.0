Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLRjW-0004kT-Mj
	for mharc-grub-devel@gnu.org; Mon, 29 Jun 2009 21:02:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLRjU-0004jg-Bp
	for grub-devel@gnu.org; Mon, 29 Jun 2009 21:02:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLRjP-0004hr-DM
	for grub-devel@gnu.org; Mon, 29 Jun 2009 21:01:59 -0400
Received: from [199.232.76.173] (port=58989 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLRjP-0004hn-2e
	for grub-devel@gnu.org; Mon, 29 Jun 2009 21:01:55 -0400
Received: from c60.cesmail.net ([216.154.195.49]:30085)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MLRjO-0004nu-8u
	for grub-devel@gnu.org; Mon, 29 Jun 2009 21:01:54 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 29 Jun 2009 21:01:49 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 29 Jun 2009
	21:01:49 -0400
Message-ID: <20090629210149.pemwy94is08ssk4w-cebfxv@webmail.spamcop.net>
Date: Mon, 29 Jun 2009 21:01:49 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090627112521.GA28637@thorin> <1246248175.22661.19.camel@mj>
	<20090629133315.GB20463@thorin>
In-Reply-To: <20090629133315.GB20463@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: at_keyboard flush on i386-qemu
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
X-List-Received-Date: Tue, 30 Jun 2009 01:02:00 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Mon, Jun 29, 2009 at 12:02:55AM -0400, Pavel Roskin wrote:
>>
>> I would just read and discard the keyboard data from the port at startup
>> without embedding at_keyboard.
>
> Seems fine.
>
>> > I don't like that we have a race here.  Suggestions welcome on how to
>> > improve that, but TTBOMK if there's more than one event you can't tell
>> > when you're processing the last one.
>>
>> I think there is at most one event.
>
> Actually, you need two events for a single key press (MAKE + BREAK), and
> I've seen it print two keys sometimes.

OK, let's read e.g. 8 events to be safe.

>> And I suspect it's due to a qemu
>> bug.
>
> Well, other firmwares (coreboot, bios.bin) don't have this problem.  It's
> probably something that you need to do on real hardware anyway (which we
> might want to support someday).

That's what coreboot is for.  Otherwise we would need to reimplement coreboot.

-- 
Regards,
Pavel Roskin


