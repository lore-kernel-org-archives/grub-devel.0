Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BfGqT-0006LX-NN
	for mharc-grub-devel@gnu.org; Tue, 29 Jun 2004 07:32:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BfGqR-0006Ke-FA
	for grub-devel@gnu.org; Tue, 29 Jun 2004 07:32:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BfGqP-0006Jv-AG
	for grub-devel@gnu.org; Tue, 29 Jun 2004 07:32:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BfGqP-0006Js-7G
	for grub-devel@gnu.org; Tue, 29 Jun 2004 07:32:09 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BfGo3-0006uq-Pt
	for grub-devel@gnu.org; Tue, 29 Jun 2004 07:29:45 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 553A9809F
	for <grub-devel@gnu.org>; Tue, 29 Jun 2004 13:29:39 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 14331-08 for <grub-devel@gnu.org>;
	Tue, 29 Jun 2004 13:29:36 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 9A41581A4
	for <grub-devel@gnu.org>; Tue, 29 Jun 2004 13:29:35 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0E1AEC046
	for <grub-devel@gnu.org>; Tue, 29 Jun 2004 12:29:35 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <BAY22-F7wA19mzRjo2E00013d98@hotmail.com>
	<873c4h42ny.fsf@marco.marco-g.com>
	<200406281125.03655.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 29 Jun 2004 13:29:42 +0200
In-Reply-To: <200406281125.03655.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Mon, 28 Jun 2004 11:25:03 +0200")
Message-ID: <87fz8ezjo9.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: calling UNDI API
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Tue, 29 Jun 2004 11:32:12 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Sunday 27 June 2004 14:16, Marco Gerards wrote:
>> "lode leroy" <lode_leroy@hotmail.com> writes:
>> > does anyone have code to call UNDI functions from withing GRUB?
>>
>> Can you please explain what this is and why you need it?
>
> UNDI is a part of PXE, and it provides a raw ethernet interface. If we 
> can UNDI from GRUB, it fits into our framework, since it works in a 
> similar way as etherboot drivers.

What is the best way to implement network support?  We can access the
raw interfaces using UNDI.  I think the same is possible (in such a
way) when using Open Firmware.

How will we support the other cards?  By using etherboot (or whatever
it was used in GRUB Legacy)?  What I would prefer is to have our own
TCP/IP stack that is platform independent.

--
Marco




