Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EZj5x-0000vH-AF
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2005 01:06:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EZj5v-0000uk-Gc
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:06:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EZj5t-0000ty-FS
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:06:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EZj5t-0000tr-Au
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:06:01 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EZj5s-0005xc-Py
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:06:01 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EZj5r-0007sk-T1
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:06:00 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87br0vknls.fsf@student.han.nl>
References: <28ec5adc7b401784d274908e3a641565@penguinppc.org>
	<87br0vknls.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <5e55439d23ec4717ebdaa5f33e54a7d1@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 9 Nov 2005 00:05:59 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec794c204ebaa7bc7187da41508b01483f21350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [ppc patch] fix line-wrapping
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
X-List-Received-Date: Wed, 09 Nov 2005 06:06:03 -0000

On Nov 8, 2005, at 12:20 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> Index: ChangeLog
>> ===================================================================
>> RCS file: /cvsroot/grub/grub2/ChangeLog,v
>> retrieving revision 1.193
>> diff -u -p -r1.193 ChangeLog
>> --- ChangeLog	7 Nov 2005 22:28:55 -0000	1.193
>> +++ ChangeLog	8 Nov 2005 04:50:12 -0000
>> @@ -1,3 +1,12 @@
>> +2005-11-03  Hollis Blanchard  <hollis@penguinppc.org>
>> +
>> +	* term/ieee1275/ofconsole.c (grub_ofconsole_width): New variable.
>> +	(grub_ofconsole_height): Likewise.
>> +	(grub_ofconsole_putchar): If grub_curr_x exceeds console width,
>> +	manually insert a '\n'.
>
> This won't work if the width can not be read from the firmware.  IIRC
> the pegasos has such bug.  I should have a look at that...

Well, if the firmware does not reveal the size of the console, it 
defaults to 80x24 (that's in existing code). I can't think of any 
better behavior for this case. The patch stills "works"... :)

> Feel free to apply the patch. :-)

Ok, will do.

-Hollis



