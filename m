Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPksr-00056C-R0
	for mharc-grub-devel@gnu.org; Sat, 01 Apr 2006 13:31:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPksq-000567-ES
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:31:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPksn-00055v-Vk
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:31:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPksn-00055s-RM
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:31:33 -0500
Received: from [209.86.89.70] (helo=elasmtp-banded.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPkvT-0003EJ-C1
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:34:19 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by elasmtp-banded.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1FPksi-0000Jy-3U
	for grub-devel@gnu.org; Sat, 01 Apr 2006 13:31:28 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87u09d8dhf.fsf@xs4all.nl>
References: <87y7yp8e6o.fsf@xs4all.nl> <200604011825.15250.okuji@enbug.org>
	<87u09d8dhf.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <6d34f88ca003c35fd5b2a062aad2ade4@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 1 Apr 2006 12:31:20 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79611a2b83a7bf3bf83d00004e69a9d1b4350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: TCP timers and telnet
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
X-List-Received-Date: Sat, 01 Apr 2006 18:31:37 -0000

On Apr 1, 2006, at 10:30 AM, Marco Gerards wrote:

> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>
>> On Saturday 01 April 2006 18:15, Marco Gerards wrote:
>>> So I was thinking, why not add such functionality to GRUB 2?  It's
>>> easy to implement with the networking code I currently have.  The 
>>> only
>>> thing about it that sucks is that we have to implement multitheading,
>>> kinda...
>>
>> I object to multithreading. It makes our life just harder. I prefer an
>> event-driven approach as you suggested before.
>
> My previous suggestion would have worked, if you didn't telnet into
> GRUB.  The current discussion is about having multiple different GRUB
> sessions simultaniously.  So in that case you will need locking, etc.

What about allowing only a single telnet connection? Or multiple 
connections, but they all show the same session?

-Hollis



