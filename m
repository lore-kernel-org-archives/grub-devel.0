Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZF9l-0004eY-Uy
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2008 21:21:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZF9j-0004eR-Vh
	for grub-devel@gnu.org; Fri, 29 Aug 2008 21:21:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZF9h-0004eF-Eg
	for grub-devel@gnu.org; Fri, 29 Aug 2008 21:21:34 -0400
Received: from [199.232.76.173] (port=34347 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZF9h-0004eC-A8
	for grub-devel@gnu.org; Fri, 29 Aug 2008 21:21:33 -0400
Received: from smtp-vbr7.xs4all.nl ([194.109.24.27]:2138)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KZF9g-00014N-Ve
	for grub-devel@gnu.org; Fri, 29 Aug 2008 21:21:33 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr7.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7U1LS38096491
	for <grub-devel@gnu.org>; Sat, 30 Aug 2008 03:21:29 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87d4jsgfpz.fsf@xs4all.nl> <48B80E7E.1070300@nic.fi>
	<878wufj1qm.fsf@xs4all.nl> <48B85151.3030408@nic.fi>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 30 Aug 2008 03:27:08 +0200
In-Reply-To: <48B85151.3030408@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4?=
	=?iso-8859-1?Q?inen's?= message of "Fri,
	29 Aug 2008 22:43:13 +0300")
Message-ID: <87sksngumr.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Handlers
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
X-List-Received-Date: Sat, 30 Aug 2008 01:21:36 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

> Marco Gerards wrote:
>> If I knew a better way, I would have used it.  I think the
>> alternatives will all end up in either code duplication or a loss of
>> type safety that now is at least present through warnings.  But please
>> understand that you only have to use the macros, not change them :-)
>>=20
>> Suggestions are welcome.
>
> Hi,
>
> Well... How about something like this?

This code does not describe structs with function pointers but structs
with data.  Furthermore, you made it very generic while you do need
casts.  For example, you have a generic iterate function.  Except for
the macros, this code is not too different.  But I used the macros to
glue the list code to the other code of GRUB, which is what you left
out.  But this is the essence of the discussion.

> It only requires one cast and no macros at all.

My code also contained generic code in kern/handler.c like your code.
I have added the macros to avoid casts.  This code will not work
directly in GRUB 2 for filesystems or whatever.  You need to cast at
some points, or even quite often.  And that is *exactly* what I would
like to avoid.

--
Marco



