Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2KzI-0001Sb-HV
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2005 23:41:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2KzD-0001Oj-5I
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:41:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2Kz9-0001Mi-V4
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:41:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2Kz9-0001Lk-9A
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:41:03 -0400
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E2L90-0000Q6-Rx
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:51:14 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1E2KvB-0006oz-8O
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:36:57 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <200508071615.08363.okuji@enbug.org>
References: <200508061704.47518.okuji@enbug.org>
	<200508071615.08363.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <857725666e3cacec7ab10a6f1d4c690d@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 8 Aug 2005 22:37:00 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79770b5fd471e6db8102f550fc124d78f1350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: arch-specific files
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
X-List-Received-Date: Tue, 09 Aug 2005 03:41:09 -0000

On Aug 7, 2005, at 9:15 AM, Yoshinori K. Okuji wrote:

> On Saturday 06 August 2005 17:04, Yoshinori K. Okuji wrote:
>> Hollis put ieee1275.c under the directory kern directly, and I don't 
>> feel
>> comfortable with this. Even if that file is shared by multiple cpu 
>> types,
>> it is still arch-dependent.
>>
>> I'm thinking what directory should be used for this. Usually, we use
>> CPU/PLATFORM, so these are possible:
>>
>> generic/ieee1275
>> common/ieee1275
>> any/ieee1275
>>
>> I don't know which is good. What is your opinion?
>
> For now, I just put it in kern/ieee1275.

Since "of" is a very common English word, it is not a good file or 
variable name. We have standardized on the full "ieee1275" for both, so 
I have renamed this file.

-Hollis



