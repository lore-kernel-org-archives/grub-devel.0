Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CP0Ab-0003yE-RK
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2004 10:02:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CP0Aa-0003xd-2W
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:02:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CP0AZ-0003wv-7E
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:01:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CP0AZ-0003wp-2M
	for grub-devel@gnu.org; Tue, 02 Nov 2004 10:01:59 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CP02S-00028g-VR
	for grub-devel@gnu.org; Tue, 02 Nov 2004 09:53:37 -0500
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CP02S-0005bz-IZ
	for grub-devel@gnu.org; Tue, 02 Nov 2004 09:53:36 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87y8hkehma.fsf@marco.marco-g.com>
References: <FB6B44E7-2C9A-11D9-8335-000A95A0560C@penguinppc.org>
	<87y8hkehma.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <F7CA7D0E-2CDE-11D9-8335-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 2 Nov 2004 08:53:33 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec790d18eb8d0d3f39e4fac2f0dbd2bc10b8350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] fix keyboard read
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
X-List-Received-Date: Tue, 02 Nov 2004 15:02:00 -0000

On Nov 2, 2004, at 3:15 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> This patch fixes keyboard input on the briQ; with the existing code it
>> tends to loop forever printing the same character. The "read" method
>> returns 0 *or* a negative number on failure. Apparently CodeGen uses
>> negative numbers in their firmware, while I guess Apple does not (or
>> we would have seen this problem long ago).
>
> Did you test the patch on both the old world and new world
> macintoshes?

No I didn't. I would certainly hope that no firmware would return a 
negative number to indicate success, but I will test this evening.

>> 2004-11-02  Hollis Blanchard  <hollis@penguinppc.org>
>>
>>          * term/powerpc/ieee1275/ofconsole.c (grub_ofconsole_readkey):
>> Test
>>          `actual' for negativity.
>
> The changelog does not seem to be formatted correctly, or why does it
> looks messed up here?

My mailer line-wrapped it.

-Hollis



