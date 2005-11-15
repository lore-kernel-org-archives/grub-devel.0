Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ec8qA-0006sC-SH
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2005 16:59:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ec8qA-0006s7-6S
	for grub-devel@gnu.org; Tue, 15 Nov 2005 16:59:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ec8q8-0006rT-Gy
	for grub-devel@gnu.org; Tue, 15 Nov 2005 16:59:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ec8q8-0006rJ-D9
	for grub-devel@gnu.org; Tue, 15 Nov 2005 16:59:44 -0500
Received: from [32.97.110.154] (helo=e36.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Ec8q8-0005HD-BB
	for grub-devel@gnu.org; Tue, 15 Nov 2005 16:59:44 -0500
Received: from d03relay04.boulder.ibm.com (d03relay04.boulder.ibm.com
	[9.17.195.106])
	by e36.co.us.ibm.com (8.12.11/8.12.11) with ESMTP id jAFLxfS6018798
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 16:59:41 -0500
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by d03relay04.boulder.ibm.com (8.12.10/NCO/VERS6.8) with ESMTP id
	jAFM0u0i031734
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 15:00:57 -0700
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	jAFLxe9i017838
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 14:59:40 -0700
Received: from dyn95341153.austin.ibm.com (dyn95341153.austin.ibm.com
	[9.53.41.153])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	jAFLxdld017642
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 14:59:40 -0700
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Nov 2005 15:58:56 -0600
User-Agent: KMail/1.8.2
References: <a6265da20511151307g7aac4e2fs4d9e81b9976c0907@mail.gmail.com>
In-Reply-To: <a6265da20511151307g7aac4e2fs4d9e81b9976c0907@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200511151558.56537.hollis@penguinppc.org>
Subject: Re: A ready to run GRUB2 boot loader for the Genesi ODW ?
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
X-List-Received-Date: Tue, 15 Nov 2005 21:59:46 -0000

On Tuesday 15 November 2005 15:07, Dennis Clarke wrote:
> =C2=A0 =C2=A0 http://www.blastware.org/grub2/

Looks helpful. :) Is there a particular reason you chose not to use the GRU=
B=20
wiki? It doesn't look like this information is OpenSolaris-specific...

That reminds me, how are you booting OpenSolaris using GRUB2 on PPC? With t=
he=20
"linux" loader?

> =C2=A0 =C2=A0 I put this page together such that people working on the Po=
werPC
> port can focus on more interesting things like the hardware address
> translation and the memory management layer.

I'm actually not sure what you mean by "hardware address translation and th=
e=20
memory management layer"... could you elaborate?

=46rom the page:
> PLEASE TAKE NOTE : You may choose to suspend GRUB2 in order to drop to the
> firmware however you will need to warm boot your system as you can not yet
> get back to the GRUB2 prompt.  This may be a flaw in the Pegasos2 firmware
> or the GRUB2 code.

This is a bug in Pegasos firmware. Genesi was notified a while back but I=20
haven't heard anything about a fix. In the meantime, you might be able to r=
un=20
"resume" instead of "go" to get back.

If that does work, you could implement a patch that detects you're running =
on=20
CodeGen firmware (the original author) and sets a quirk/feature bit, then=20
output a different message in the suspend command. I believe we already=20
detect CodeGen firmware to work around a bug I found on the briQ, so you=20
would have an example to work from...

=2DHollis


