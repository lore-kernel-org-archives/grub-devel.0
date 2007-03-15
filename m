Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HRoTC-0003O2-HJ
	for mharc-grub-devel@gnu.org; Thu, 15 Mar 2007 07:50:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HRoTA-0003Nx-KS
	for grub-devel@gnu.org; Thu, 15 Mar 2007 07:50:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HRoT9-0003Nl-OH
	for grub-devel@gnu.org; Thu, 15 Mar 2007 07:50:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HRoT9-0003Ni-Jj
	for grub-devel@gnu.org; Thu, 15 Mar 2007 06:50:07 -0500
Received: from drak.ucw.cz ([212.71.128.78])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1HRoS9-0005Pg-Ei
	for grub-devel@gnu.org; Thu, 15 Mar 2007 07:49:05 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 3B4D425
	for <grub-devel@gnu.org>; Thu, 15 Mar 2007 12:49:03 +0100 (CET)
Received: from 195.113.21.148 (SquirrelMail authenticated user ebik)
	by drak.ucw.cz with HTTP; Thu, 15 Mar 2007 12:49:03 +0100 (CET)
Message-ID: <39011.195.113.21.148.1173959343.squirrel@drak.ucw.cz>
In-Reply-To: <1173927344.4611.11.camel@diesel>
References: <5.2.1.1.2.20070307094407.02701008@znyx.com>
	<1173927344.4611.11.camel@diesel>
Date: Thu, 15 Mar 2007 12:49:03 +0100 (CET)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: Linux 2.6 (newer, 1)
Subject: Re: Native Endianess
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
X-List-Received-Date: Thu, 15 Mar 2007 11:50:09 -0000


Dne 15 B=F8ezen 2007, 03:55, Hollis Blanchard napsal(a):
> On Wed, 2007-03-07 at 09:47 -0800, Daniel Weaver wrote:
>
>> I would like to propose a definition for "Native Endianess"
>>
>>
>> The data has Native Endianess when a 32-bit read will return the
>> correct value without byte swap.
>
> What on earth does that mean? :) "Correct value" according to who?
>
>
> FYI, some processors (like PowerPC and MIPS) can operate in either
> little- or big-endian mode.
>
> -Hollis

And on true 64 platforms it will be counterintuitive definition.
I think this is what we call in czech: "outcry into the darkness" :-/

--=20
Tomas Ebenlendr
                            http://drak.ucw.cz/ebik



