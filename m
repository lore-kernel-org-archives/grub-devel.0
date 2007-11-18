Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Itj8k-00079i-HG
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 07:20:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Itj8j-00079a-7t
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:20:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Itj8d-000785-NP
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:20:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Itj8d-00077w-Fq
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:20:35 -0500
Received: from smtp-vbr14.xs4all.nl ([194.109.24.34])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1Itj8b-00088y-AZ
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:20:35 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id lAICKSpR040101
	for <grub-devel@gnu.org>; Sun, 18 Nov 2007 13:20:29 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4719265F.6090805@nic.fi> <87ve8aarb8.fsf@xs4all.nl>
	<4735FE8A.4010507@nic.fi>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 18 Nov 2007 13:21:24 +0100
In-Reply-To: <4735FE8A.4010507@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4?=
	=?iso-8859-1?Q?inen's?= message of "Sat,
	10 Nov 2007 20:55:06 +0200")
Message-ID: <87ve7zpwvv.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Layout testing for graphical menu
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
X-List-Received-Date: Sun, 18 Nov 2007 12:20:41 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

Hi,

>>> I was hoping that someone else might stand-up but as there wasn't really
>>> interest I made a draft. This is basically using Okuji's idea of using
>>> CSS for specifying look. I made HTML page and example CSS filling
>>> information. And of course it looks ugly as I didn't spent too much on
>>> tuning it.
>>=20
>> Actually, I am still hoping you are interested in working on this! :-)
>>=20
>> What is the state of the current framebuffer support?  Are
>> backgrounds, etc supported?
>
> I think I have a local copy that supports backgrounds. I was kinda
> waiting that new menu system would take over this. But I think new plan
> would be to do several iterations on it... so I might commit improved
> gfxterm that supports background (and is a bit faster, though needs more
> memory). Next iteration would be to replace this functionality with
> improved menu/themes. That version probably will not be backwards
> compatible with first iteration, but I think we can live with that.

Who cares about backwards compatibility? ;-)

I am looking forwards to your patches :-)

--
Marco



