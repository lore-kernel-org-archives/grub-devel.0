Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CaaHS-0003P9-AR
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2004 08:48:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CaaHQ-0003OI-G0
	for grub-devel@gnu.org; Sat, 04 Dec 2004 08:48:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CaaHP-0003Ns-O6
	for grub-devel@gnu.org; Sat, 04 Dec 2004 08:48:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CaaHP-0003Np-L7
	for grub-devel@gnu.org; Sat, 04 Dec 2004 08:48:55 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Caa7U-0007X2-G8
	for grub-devel@gnu.org; Sat, 04 Dec 2004 08:38:40 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 96D8697F1
	for <grub-devel@gnu.org>; Sat,  4 Dec 2004 14:15:51 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 20564-04 for <grub-devel@gnu.org>;
	Sat,  4 Dec 2004 14:15:49 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 0A8DA8F97
	for <grub-devel@gnu.org>; Sat,  4 Dec 2004 14:15:49 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A7C28C046
	for <grub-devel@gnu.org>; Sat,  4 Dec 2004 14:15:48 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200411231701.07309.T.E.Baldwin99@members.leeds.ac.uk>
	<200411270136.33598.T.E.Baldwin99@members.leeds.ac.uk>
	<87is7jlf04.fsf@marco.marco-g.com>
	<200412041027.59074.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 04 Dec 2004 13:14:41 +0000
In-Reply-To: <200412041027.59074.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Sat, 4 Dec 2004 10:27:58 +0000")
Message-ID: <87653iyzlq.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: RISC OS port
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
X-List-Received-Date: Sat, 04 Dec 2004 13:48:56 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

> On Friday 03 Dec 2004 12:53, Marco Gerards wrote:
>> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
>> 
>> > Instead part of functionality of the stubs is included in 
>> > kern/arm/RISC_OS/startup.S, as such we are free to choose which names we use 
>> > for them. For clairity I suggest we use the standard names, as opposed to 
>> > prefixing the names with grub_RISC_OS_ or simular.
>> 
>> Better use a prefix, right?  I don't see how it will get clearer by
>> not using the prefix.
>
> Using a prefix would suggest that the function was defined in
> GRUB. Without the prefix the function is instantly recognisable
> as a system C library function.

I do not agree.  The different names are used so the namespace is not
messed up easily.  Especially for functions like strcmp, etc that is
important.

> Using standard names for externally defined functions is established
> practise in GRUB, but previousally we have not had the choice.

You are wrong.  Just have a look at the functions with the
"grub_ieee1275_" prefix.  Those functions are calls into the ieee1275
firmware.

>> And the coding style used in GRUB says to use 
>> prefixes, so we can better do that unless it really is not possible.
>
> It isn't set in stone.

It should be IMHO.  GRUB would become a mess if there was not a single
coding style.

Thanks,
Marco



