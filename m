Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cuxo8-0000Zi-UB
	for mharc-grub-devel@gnu.org; Sat, 29 Jan 2005 13:58:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cuxo2-0000WK-H5
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:58:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cuxnt-0000TU-JV
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:58:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cuxns-0000K2-JY
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:58:40 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CuxSP-0006SD-Lh
	for grub-devel@gnu.org; Sat, 29 Jan 2005 13:36:29 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 3530B9DF2
	for <grub-devel@gnu.org>; Sat, 29 Jan 2005 19:36:29 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 02629-06 for <grub-devel@gnu.org>;
	Sat, 29 Jan 2005 19:36:27 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 208D5A115
	for <grub-devel@gnu.org>; Sat, 29 Jan 2005 19:36:27 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id D5A8DC045
	for <grub-devel@gnu.org>; Sat, 29 Jan 2005 19:36:26 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzut3f3c.fsf@marco.marco-g.com>
	<200501291530.37761.okuji@enbug.org>
	<87acqss22c.fsf@marco.marco-g.com>
	<200501291845.57530.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 29 Jan 2005 18:36:21 +0000
In-Reply-To: <200501291845.57530.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sat, 29 Jan 2005 18:45:57 +0100")
Message-ID: <87oef8qdzu.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: New commands (reboot, halt, help)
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
X-List-Received-Date: Sat, 29 Jan 2005 18:58:54 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Saturday 29 January 2005 16:11, Marco Gerards wrote:
>> Right.  What the code does is making sure GRUB_COMMAND_FLAG_CMDLINE
>> and GRUB_COMMAND_FLAG_MENU commands and commands with both set are
>> shown.  I fail to see the redundancy.
>>
>> What do you propose?
>
> Help should show only commands available on the command-line interface.

Ok, fine for me. :)

I will update the patch and send in a new one tomorrow.  I still hope
I can apply that one on Monday because after Monday I won't be hacking
for a while.  I will still be on the list but I just won't hack that
much anymore for some weeks, I think. :-/

>> Is it ok if I add a --description so it works like the patch as it is
>> now?  It's how I like it, that's why I added it this way, but if you
>> don't like it I just remove it.
>
> I have no strong objection, but how useful? You could get all 
> information by "help COMMAND".

I will think more about this when working on it.

Thanks,
Marco



