Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CEBPF-0004hM-7s
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2004 14:48:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CEBPD-0004hA-H4
	for grub-devel@gnu.org; Sun, 03 Oct 2004 14:48:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CEBPC-0004gl-Oy
	for grub-devel@gnu.org; Sun, 03 Oct 2004 14:48:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CEBPC-0004gi-MA
	for grub-devel@gnu.org; Sun, 03 Oct 2004 14:48:22 -0400
Received: from [207.217.120.253] (helo=audiogram.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CEBIK-000554-IV
	for grub-devel@gnu.org; Sun, 03 Oct 2004 14:41:16 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by audiogram.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CEBIK-0008MM-Af
	for grub-devel@gnu.org; Sun, 03 Oct 2004 11:41:16 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87zn33ekpv.fsf@marco.marco-g.com>
References: <Pine.LNX.4.44.0410012051570.11723-100000@localhost.localdomain>
	<87oejkf974.fsf@marco.marco-g.com>
	<68697116-1564-11D9-8D2A-000A95A0560C@penguinppc.org>
	<87zn33ekpv.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <CC8BD181-156B-11D9-8D2A-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 3 Oct 2004 13:41:12 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec797fa4ee48951c8504fcae03e17d87abba350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] support SCSI disks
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
X-List-Received-Date: Sun, 03 Oct 2004 18:48:23 -0000

On Oct 3, 2004, at 1:10 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> On Oct 3, 2004, at 4:21 AM, Marco Gerards wrote:
>>>
>>> Isn't it possible to make this a bit more generic?  So not iterating
>>> over only scsi but also over `ide' when it is available, for example?
>>> That way it is more likely the code will work on other machines as
>>> well.
>>
>> A given SCSI device could be either a byte-oriented tape or a
>> block-oriented disk. However, I do not believe that the ATA protocol
>> allows you to read a single byte, so ATA tape drives must implement
>> blocking in the hardware. In other words, it is not possible to have
>> both block- and byte-oriented device nodes representing an ATA
>> device. That is probably why I have never seen an IDE/ATA "tape" node
>> in a device tree.
>
> I never mentioned tapes...  All I currently care about are block
> devices.

Ok. I was submitting this code to solve a specific problem: on Old 
World Macintosh, I don't have a "disk" or "hd" devalias. Instead I have 
a "scsi" alias, which has the disk and tape nodes below it. The disk 
node is type block; the tape node is type char.

>> If a system does turn up later in which some additional searching is
>> needed, the problem can be resolved then. For now, my preference is
>> not to write and maintain code that isn't needed, as unneeded code can
>> only cause bugs.
>
> What I mean is not writing unneeded code, just making it a bit more
> generic.  For example scan from all the childs of aliases for block
> devices.  In your case scsi/foo will show up.

Keep in mind that on my New World Mac, I have both an "ide1" and an 
"hd" devalias. That will mean that GRUB will find and list both "hd" 
and "ide1/disk" as separate devices, even though they are just 
different names for the same thing. If you're happy with that then it's 
ok with me. Just make sure to check for both device_type == "ide" and 
"ata"; my New World says "ata" but my briQ says "ide".

-Hollis



