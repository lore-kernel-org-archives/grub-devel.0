Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVe21-00056j-Rz
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 19:20:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVe1w-00053q-PM
	for grub-devel@gnu.org; Tue, 10 May 2005 19:20:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVe1l-0004yJ-D4
	for grub-devel@gnu.org; Tue, 10 May 2005 19:20:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVe1j-0004o5-MW
	for grub-devel@gnu.org; Tue, 10 May 2005 19:20:35 -0400
Received: from [209.86.89.65] (helo=smtpauth05.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVdy8-0000wo-FA
	for grub-devel@gnu.org; Tue, 10 May 2005 19:16:52 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth05.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DVdrq-00041V-VC
	for grub-devel@gnu.org; Tue, 10 May 2005 19:10:23 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <1115755157.3528.40.camel@enki.eridu>
References: <20050509050526.GA18510@miracle>
	<1115748344.3528.22.camel@enki.eridu>
	<87psvzosk2.fsf@student.han.nl>
	<1115755157.3528.40.camel@enki.eridu>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <f435519ed79fd7210a5f895a7ddfc5c2@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 10 May 2005 18:10:22 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7945d7b8f549678a4b7478f0af065bc34e350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: console colors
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
X-List-Received-Date: Tue, 10 May 2005 23:20:50 -0000

On May 10, 2005, at 2:59 PM, Paul Nasrat wrote:
> Loading ELF
> method <color!> not found; ihandle=ffbc6f80 phandle=ff848300 method
> <color!> not found; ihandle=ffbc6f80 phandle=ff848300 method <color!>
> not found; ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> ihandle=ffbc6f80 phandle=ff848300
>
> This could be as the telnet console doesn't support colour.  We 
> probably
> want to be less verbose about this.

Agreed.

Actually it's funny, I didn't even realize we were using the color 
code... because I have seen no colors anywhere. Marco, does that do 
anything for you?

-Hollis



