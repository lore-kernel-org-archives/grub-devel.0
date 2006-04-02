Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPtIP-0002Te-LC
	for mharc-grub-devel@gnu.org; Sat, 01 Apr 2006 22:30:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPtIN-0002TM-Or
	for grub-devel@gnu.org; Sat, 01 Apr 2006 22:30:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPtIL-0002Sv-L8
	for grub-devel@gnu.org; Sat, 01 Apr 2006 22:30:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPtIL-0002Ss-F5
	for grub-devel@gnu.org; Sat, 01 Apr 2006 22:30:29 -0500
Received: from [194.109.24.33] (helo=smtp-vbr13.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPtL6-0002Vx-09
	for grub-devel@gnu.org; Sat, 01 Apr 2006 22:33:20 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr13.xs4all.nl (8.13.6/8.13.6) with ESMTP id k323URVB008044
	for <grub-devel@gnu.org>; Sun, 2 Apr 2006 05:30:27 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <548022359.20060331085212@opanki.ru> <442EB5AA.6070400@nic.fi>
	<87psk189nn.fsf@xs4all.nl> <442EC06B.30702@nic.fi>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sun, 02 Apr 2006 05:31:12 +0200
In-Reply-To: <442EC06B.30702@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4in?=
	=?iso-8859-1?Q?en's?= message of "Sat, 01 Apr 2006 21:03:23 +0300")
Message-ID: <87k6a88xhb.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: grub 1.93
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
X-List-Received-Date: Sun, 02 Apr 2006 03:30:31 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

> Marco Gerards wrote:
>> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>>> Sergey Ya. Korshunoff wrote:
>>>> 4) default 1
>>>>    This command do not select right menu item as in 1.92 (always 0)
>>> It seems to be broken. But I leave this to Marco when he have time to
>>> work on improving the menu code. (Btw. context setting is broken...
>>> there is only one pop in code)
>>=20
>> Context setting?
>
> default and timeout use grub_context_get_current_menu () to get active
> menu. But nothing sets this context.

And you will fix this, right? ;-)

--
Marco



