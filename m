Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ec9dh-0005ma-RJ
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2005 17:50:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ec9df-0005lw-Jx
	for grub-devel@gnu.org; Tue, 15 Nov 2005 17:50:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ec9dd-0005lM-3e
	for grub-devel@gnu.org; Tue, 15 Nov 2005 17:50:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ec9dc-0005lI-Ui
	for grub-devel@gnu.org; Tue, 15 Nov 2005 17:50:53 -0500
Received: from [32.97.110.152] (helo=e34.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Ec9db-0000Nw-QV
	for grub-devel@gnu.org; Tue, 15 Nov 2005 17:50:52 -0500
Received: from d03relay04.boulder.ibm.com (d03relay04.boulder.ibm.com
	[9.17.195.106])
	by e34.co.us.ibm.com (8.12.11/8.12.11) with ESMTP id jAFMoj3B018045
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 17:50:45 -0500
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by d03relay04.boulder.ibm.com (8.12.10/NCO/VERS6.8) with ESMTP id
	jAFMq10i070580
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 15:52:01 -0700
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	jAFMojpI009459
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 15:50:45 -0700
Received: from dyn95341153.austin.ibm.com (dyn95341153.austin.ibm.com
	[9.53.41.153])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	jAFMoj5P009434
	for <grub-devel@gnu.org>; Tue, 15 Nov 2005 15:50:45 -0700
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Nov 2005 16:50:06 -0600
User-Agent: KMail/1.8.2
References: <a6265da20511151307g7aac4e2fs4d9e81b9976c0907@mail.gmail.com>
	<200511151558.56537.hollis@penguinppc.org>
	<a6265da20511151434q542782e5ya8f116c203351659@mail.gmail.com>
In-Reply-To: <a6265da20511151434q542782e5ya8f116c203351659@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200511151650.07032.hollis@penguinppc.org>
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
X-List-Received-Date: Tue, 15 Nov 2005 22:50:56 -0000

On Tuesday 15 November 2005 16:34, Dennis Clarke wrote:
> > Looks helpful. :) Is there a particular reason you chose not to use the
> > GRUB wiki?=20
>=20
> I didn't know it existed.

Oh, well, yes: http://grub.enbug.org . It's linked to from the main GRUB we=
b=20
pages in a few places.

> > That reminds me, how are you booting OpenSolaris using GRUB2 on PPC? Wi=
th
> > the "linux" loader?
>=20
> No .. booting OpenSolaris with GRUB2. =C2=A0But that stage is being worke=
d on.

I'm guessing you mean you're booting OpenSolaris with yaboot? If that's the=
=20
case, the GRUB "linux" loader has a good chance of working as well.

> > > I put this page together such that people working on the PowerPC=20
> > > port can focus on more interesting things like the hardware address
> > > translation and the memory management layer.
> >
> > I'm actually not sure what you mean by "hardware address translation and
> > the memory management layer"... could you elaborate?
>
> Actually .. not really. =C2=A0:-(

Ohhh, I'm sorry. I thought you were talking about the *GRUB* PowerPC people=
=20
(this being a GRUB list and all :). But I see now you were talking about=20
Solaris PowerPC people. That makes much more sense. :)

> > If that does work, you could implement a patch that detects you're runn=
ing=20
on
> > CodeGen firmware (the original author) and sets a quirk/feature bit, th=
en
> > output a different message in the suspend command. I believe we already
> > detect CodeGen firmware to work around a bug I found on the briQ, so you
> > would have an example to work from...
>=20
> Let me look into that also.

Cool. FYI: you are also on the hook to fix the ASCII art menu border drawin=
g=20
on PPC. I have not forgotten you said you were working on that... :)

=2DHollis


