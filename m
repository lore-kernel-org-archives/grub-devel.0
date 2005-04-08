Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJkWC-0005Jn-9k
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2005 23:50:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJkVy-0005Dw-3U
	for grub-devel@gnu.org; Thu, 07 Apr 2005 23:50:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJkVp-00058B-Ns
	for grub-devel@gnu.org; Thu, 07 Apr 2005 23:50:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJkVp-00054i-EP
	for grub-devel@gnu.org; Thu, 07 Apr 2005 23:50:29 -0400
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJknP-0003Bh-FY
	for grub-devel@gnu.org; Fri, 08 Apr 2005 00:08:39 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DJkmd-0005gv-1B
	for grub-devel@gnu.org; Fri, 08 Apr 2005 00:07:51 -0400
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <20050407214610.GF5211@schottelius.org>
References: <20050407214610.GF5211@schottelius.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 7 Apr 2005 23:07:27 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79e071f0038bfd2e99e66ba92ba66cafd6350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [BUG+Experiences] grub2 on ppc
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
X-List-Received-Date: Fri, 08 Apr 2005 03:50:42 -0000

Thanks very much for your report, Nico! (Note to others: I have updated 
the PPC wiki info based on some IRC questions from Nico.)

On Apr 7, 2005, at 4:46 PM, Nico -telmich- Schottelius wrote:
>
> 2. The second thing which is a bit ugly is that grub2 lists
> (hd) (hd,...) _AND_ (ultra0) (ultra0,...)
>
> which describes the same harddisk. This is a bit confusing for me.

It is possible to fix this; we could walk the devalias list and create 
a list of the resolved device paths, then walk *that* list to find 
valid devices. I think it is worthwhile.

> 3. grub once killed itself/hangup: I typed
>    linux (hd,3)/usr<TAB> (hda4 == my /)
>    But I cannot reproduce it!

Hopefully the debug print patch will aid in problem determination in 
the future. In this case I guess it wouldn't have helped, but if the 
problem is at all reproducible then running again with "debug=all" 
would be quite helpful. I hope to dust off Vincent's patch soon, as 
I've just had to remove some debug prints that I would much rather have 
left in for future use. :)

> 5. When loading grub after the _first_ yaboot prompt
>    (where one can select openfirmware, macos, linux) grub
>    does not cleanly overwrite the text written before!

I see lots of screen garbage, especially when command tab-completion 
wraps to the next line, or when returning from "suspend". This is on my 
list to investigate, but lower than some other things. Is this also 
present on x86?

-Hollis



