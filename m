Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2Uol-0005Bp-IE
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2005 10:10:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2UoM-000567-Kn
	for grub-devel@gnu.org; Tue, 09 Aug 2005 10:10:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2UoB-0004zV-Lw
	for grub-devel@gnu.org; Tue, 09 Aug 2005 10:10:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2Uo8-0004sb-HJ
	for grub-devel@gnu.org; Tue, 09 Aug 2005 10:10:20 -0400
Received: from [32.97.182.143] (helo=e3.ny.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1E2UxB-0008Ho-I7
	for grub-devel@gnu.org; Tue, 09 Aug 2005 10:19:41 -0400
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by e3.ny.us.ibm.com (8.12.11/8.12.11) with ESMTP id j79E5H26008482
	for <grub-devel@gnu.org>; Tue, 9 Aug 2005 10:05:17 -0400
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay02.pok.ibm.com (8.12.10/NCO/VERS6.7) with ESMTP id
	j79E5HRF240316
	for <grub-devel@gnu.org>; Tue, 9 Aug 2005 10:05:17 -0400
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.12.11/8.13.3) with ESMTP id j79E5HeW015634
	for <grub-devel@gnu.org>; Tue, 9 Aug 2005 10:05:17 -0400
Received: from [192.168.0.103] (sig-9-65-60-194.mts.ibm.com [9.65.60.194])
	by d01av03.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j79E5DbZ015155
	for <grub-devel@gnu.org>; Tue, 9 Aug 2005 10:05:13 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <87acjrqm61.fsf@student.han.nl>
References: <200508061704.47518.okuji@enbug.org>
	<200508071615.08363.okuji@enbug.org>
	<857725666e3cacec7ab10a6f1d4c690d@penguinppc.org>
	<200508090836.30891.okuji@enbug.org>
	<87acjrqm61.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <5c20dc6be24afd613fa0e676f4b8fceb@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 9 Aug 2005 09:05:10 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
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
X-List-Received-Date: Tue, 09 Aug 2005 14:10:58 -0000

On Aug 9, 2005, at 8:23 AM, Marco Gerards wrote:

> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>
>> On Tuesday 09 August 2005 05:37, Hollis Blanchard wrote:
>>> Since "of" is a very common English word, it is not a good file or
>>> variable name. We have standardized on the full "ieee1275" for both, 
>>> so
>>> I have renamed this file.
>>
>> OK. That makes sense. Just a question: why do we still use "of" in 
>> some places
>> then? Like ofconsole.c. Why isn't it just console.c?
>
> It can be renamed if you think it is important..  I have chosen this
> name in case another type of console is required for powerpc/ieee1275.
> For example on the old world mac there is no console support in open
> firmware AFAIK.  But the old world port related things do belong in
> powerpc/ieee1275.

That's not true; Old World Macs do have some sort of console support. 
The problems are varied: some systems don't have a working video driver 
(but if you know what you're doing, you can use the serial ports). 
Other systems default to the serial ports, so a user expecting an 
interface on their monitor will be disappointed. But technically these 
are not console driver issues.

I agree that "ofconsole" is named inconsistently.

-Hollis



