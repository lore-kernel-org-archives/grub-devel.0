Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2jZY-0007jL-Vq
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2004 00:51:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2jZV-0007jF-Qg
	for grub-devel@gnu.org; Thu, 02 Sep 2004 00:51:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2jZU-0007iq-Kg
	for grub-devel@gnu.org; Thu, 02 Sep 2004 00:51:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2jZU-0007iZ-Gr
	for grub-devel@gnu.org; Thu, 02 Sep 2004 00:51:40 -0400
Received: from [207.217.120.220] (helo=asmtp-a063f35.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2jU2-0007k5-9S
	for grub-devel@gnu.org; Thu, 02 Sep 2004 00:46:02 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by asmtp-a063f35.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C2jU1-0004bV-CN
	for grub-devel@gnu.org; Wed, 01 Sep 2004 21:46:01 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <873c218zjn.fsf@marco.marco-g.com>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
	<2DBF90B3-FC22-11D8-806D-000A95A0560C@penguinppc.org>
	<873c218zjn.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <F4C96158-FC9A-11D8-8626-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 1 Sep 2004 23:45:46 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec792a7812d90cb3c6b6c68a4152d17802bf350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.104
Subject: Re: Open Firmware: search devalias children for disks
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
X-List-Received-Date: Thu, 02 Sep 2004 04:51:42 -0000

On Sep 1, 2004, at 4:11 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>>
>> The code present now explicitly adds ":0" inside grub_ofdisk_open().
>
> I do remember it now.  For example, hd:2 means the second partition.
> When you use ":0" it means use the full disk.  AFAIK it is required
> normally, but I can have a look at this and what happens if it is not
> used on the new world OF.

I couldn't find where ":0" was documented until I looked at the 
disk-label package in the CHRP OF binding. There it indeed says 
partition 0 means "whole disk".

However, I discovered that quik stage1 goes out of its way to omit the 
":0" when calling "open"! Old World Open Firmware is not claimed to be 
CHRP-compliant... (New World OF is at least much closer, but I doubt it 
is claimed to be exactly CHRP-compliant either.)

Since I assume the ":0" is needed on CHRP and New World systems (and 
after all it is in the spec), I'm thinking we need a global flag set in 
cmain() and read in grub_ofdisk_open(). Later on we may discover 
similar problems elsewhere. I'd suggest feature-based flags like 
"GRUB_NO_PARTITION_0".

That was easy to implement; I haved rolled that into my accumulating 
patches. It ends up looking like this:
   if (! (grub_of_flags & GRUB_NO_PARTITION_0))
     {
       /* To access the complete disk add `:0'.  */
       devpath = grub_strndup(name, grub_strlen(devpath) + 2);
       grub_strcat (devpath, ":0");
     }
   else
     {
       devpath = (char *)name;
     }

grub_of_flags could be wrappered by accessors if you prefer.

>> One more possibility is that the ":0" partition can only be opened
>> once at a time. As I mentioned, my stage1 seems to load from ":0" but
>> I notice it does not close the ihandle after that. Perhaps that is
>> causing a problem.
>
> Is it easy to change this?

I added the "close" to stage1 but it didn't help.

Actually I noticed that my stage1 changes were overflowing the space 
available (712 B), so I moved the "claim" calls into cmain(). They fit 
there very naturally, and as a bonus now I'm using an unmodified quik 
stage1 again.

(I'd really like to be able to use the pre-existing quik packages, as 
everybody has those installed already. But sadly I don't think that can 
be done for the quik installer, as it has a hardcoded constant we can't 
live with.) :(

-Hollis



