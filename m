Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EWCG6-0007Ys-Bm
	for mharc-grub-devel@gnu.org; Sun, 30 Oct 2005 07:25:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EWCG4-0007YF-PC
	for grub-devel@gnu.org; Sun, 30 Oct 2005 07:25:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EWCG2-0007Y3-NL
	for grub-devel@gnu.org; Sun, 30 Oct 2005 07:25:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EWCG2-0007Y0-HS
	for grub-devel@gnu.org; Sun, 30 Oct 2005 07:25:54 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EWCG2-0000Lu-Fy
	for grub-devel@gnu.org; Sun, 30 Oct 2005 07:25:54 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id A5AEA82F7
	for <grub-devel@gnu.org>; Sun, 30 Oct 2005 13:17:14 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 03985-06 for <grub-devel@gnu.org>;
	Sun, 30 Oct 2005 13:17:14 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id DCAEB82C8
	for <grub-devel@gnu.org>; Sun, 30 Oct 2005 13:17:13 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 9D572C046
	for <grub-devel@gnu.org>; Sun, 30 Oct 2005 13:17:13 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87u0f0t30k.fsf@student.han.nl>
	<200510300625.22134.okuji@enbug.org> <874q6zl4np.fsf@student.han.nl>
	<200510301255.11617.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 30 Oct 2005 13:17:13 +0100
In-Reply-To: <200510301255.11617.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 30 Oct 2005 13:55:11 +0200")
Message-ID: <87oe57jj1y.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Scripting support (PATCH)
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
X-List-Received-Date: Sun, 30 Oct 2005 12:25:57 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Sunday 30 October 2005 10:45 am, Marco Gerards wrote:
>> Right, I felt it hard to explain the direction I'd like to take on
>> this list.  So I have implemented the core functionality because that
>> definitely has to be right.
>
> I don't know what direction you would like yet. It is hard to figure out all 
> of your ideas from the implementation. I only know that it is differently 
> implemented.

Sure, but I have explained it in detail in the emails I sent to the
list a week ago.  My most important point was that I did not want to
use pcode.

>> > - What are disadvantages in Vladimir's implementation?
>>
>> In my opinion it is not clean enough and does not integrate with GRUB
>> like I would like it to.  And Vladimir's patch was way too hard to
>> maintain when I started working on this a week ago.
>
> Can you elaborate on those points? I still don't understand.

That was about the previous patch Vladimir wrote.  His current patch
is based on my code, AFAICS.

I had a review of his previous ( > 1 week ago) code, and had some
problems with it:

- It was very hard to understand.
- It was all handwritten (later bison was used, which is a good
  thing).
- Poorly documented.
- Little reuse or adoption of existing GRUB code.
- No well known design and execution model.  I just based my design on
  the model bash uses.

>> > - What are disadvantages in Marco's implementation?
>> >
>> > Fewer features are implemented. The kernel is bloated.
>>
>> What do you mean with the kernel is bloated?  My patch moves a lot of
>> responsibility to commands.  I would say it is less bloated.
>
> I mentioned this, because your parser is built into the kernel. This is 
> unnecessary, as the rescue mode does not need fancy features.

It is build into normal mode.  And even much is not put in normal
mode, but in commands like `['.

The thing you see in the kernel is a replacement for the command to
split lines into arguments.  The old code for this was removed.  So
some code was removed and some was added, the end result is about the
same, but more reusable code.

--
Marco



