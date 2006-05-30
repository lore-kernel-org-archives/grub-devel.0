Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FlAlD-0005w0-PN
	for mharc-grub-devel@gnu.org; Tue, 30 May 2006 16:24:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FlAlB-0005vV-Mh
	for grub-devel@gnu.org; Tue, 30 May 2006 16:24:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FlAl9-0005vB-61
	for grub-devel@gnu.org; Tue, 30 May 2006 16:24:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FlAl9-0005v8-1c
	for grub-devel@gnu.org; Tue, 30 May 2006 16:24:11 -0400
Received: from [212.27.42.27] (helo=smtp1-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FlAr0-0003FD-L9
	for grub-devel@gnu.org; Tue, 30 May 2006 16:30:14 -0400
Received: from yoda (std93-4-82-229-216-106.fbx.proxad.net [82.229.216.106])
	by smtp1-g19.free.fr (Postfix) with ESMTP id 21E929ADFF
	for <grub-devel@gnu.org>; Tue, 30 May 2006 22:24:08 +0200 (CEST)
From: =?iso-8859-1?Q?Eric_Salom=E9?= <esalome@ctx.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Tue, 30 May 2006 22:24:08 +0200
Message-ID: <000f01c68427$0156bb10$0b00a8c0@yoda>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.2627
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2869
In-Reply-To: <87d5dzfyz5.fsf@xs4all.nl>
Importance: Normal
Subject: RE : RE : Roboot's BOF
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
X-List-Received-Date: Tue, 30 May 2006 20:24:14 -0000



> It would be easy to add a command to GRUB 2 that makes it possible to
> parse other languages.  What you need is a new parser.  You could
> create some new AST nodes or so and add all this to GRUB 2 from within
> your module.  All this should integrate quite well.  This way, you
> would be able to create new commands, functions, etc in another
> language.

I give this "integrate work" a try and so far so good. Had found nothing
that would have been *mandatory* to change in grub 2's kernel. If I find
on the way some good ideas to share I'll express them on this
mailing-list for comments.=20

> Personally I prefer to see an add-in module, even one maintained
> outside of GRUB, than a complete fork.  But you would have to keep in
> mind that we can make interface changes when we see the need for this.

That's what roboot aim to be, an add-in module.
I understand we will have to face some interface changes from time to
time but I am ready for that too ... and that will make things even
better.

> > I don't know what Marco, Yoshinori and others would like to do for
Grub
> > 3 to X, so I just ask.
>=20
> First I would like to see GRUB 2 being finished.  It is not there
> yet. :-)
 =20
> --
> Marco
>

Well, we are all working on that part too ! and I am full of hope we are
going to make it.
I am quite confused with drivers dealing with BIOS, but I don't want to
feel helpless, so I'll try to do something useful with grub-emu and let
you know if I can work on grub's kernel (is there anything missing you'd
like to add ?).=20
By the way, is there anybody working on having the vbe interface working
on grub-emu ? Any hint to help me start work on it ?


Best regards,
_________________________________________
Eric Salom=E9 - Paris - France




