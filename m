Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FBAan-0003IL-Gx
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2006 07:56:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FBAOq-00009i-Mm
	for grub-devel@gnu.org; Mon, 20 Feb 2006 07:44:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FBA8B-0003hh-Qz
	for grub-devel@gnu.org; Mon, 20 Feb 2006 07:27:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FB9fs-0007gy-1b
	for grub-devel@gnu.org; Mon, 20 Feb 2006 06:57:52 -0500
Received: from [194.109.24.35] (helo=smtp-vbr15.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FB9lt-0000qL-9X
	for grub-devel@gnu.org; Mon, 20 Feb 2006 07:04:05 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr15.xs4all.nl (8.13.3/8.13.3) with ESMTP id k1KBvoxG071860
	for <grub-devel@gnu.org>; Mon, 20 Feb 2006 12:57:50 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1140362299.14276.188.camel@hurina> <43F8DD9E.4020403@nic.fi>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Mon, 20 Feb 2006 12:57:50 +0100
In-Reply-To: <43F8DD9E.4020403@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4?=
	=?iso-8859-1?Q?inen's?= message of "Sun, 19 Feb 2006 23:05:34 +0200")
Message-ID: <878xs6z1hd.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: [Fte-devel] unicode support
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
X-List-Received-Date: Mon, 20 Feb 2006 12:56:35 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

> Timo Sirainen wrote:

[...]

>> I don't think it's such a good idea to start moving to C++ strings or
>> wxWindows or any of that yet. Those would be pretty huge changes and I
>> fear they would just never get finished.

[...]

> The problem here is that you can't change only one component, you have
> to change them all if you want to test it out. So braking it to smaller
> components was my idea on previous mails. But if you are also willing to
> work on this it would be nice. I can manage the Win32 specific console
> code, but we need people for other areas. And that UTF-8 is not the only
> target formatting we need to think about.

Ehm, I assume you posted this on the wrong list?  Or is there anything
relevant for us in this email?

--
Marco



