Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FHiFf-00032L-BS
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2006 09:05:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FHiFd-0002zs-Rh
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:05:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FHiFc-0002yZ-4E
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:05:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FHiFc-0002yS-16
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:05:52 -0500
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FHiIu-0005MK-RB
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:09:17 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr2.xs4all.nl (8.13.3/8.13.3) with ESMTP id k2AE5jlO091351
	for <grub-devel@gnu.org>; Fri, 10 Mar 2006 15:05:46 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <441093D8.4070705@nic.fi>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 10 Mar 2006 15:05:46 +0100
In-Reply-To: <441093D8.4070705@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4?=
	=?iso-8859-1?Q?inen's?= message of "Thu, 09 Mar 2006 22:45:12 +0200")
Message-ID: <87d5guwg1x.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Some issues in scripting support?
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
X-List-Received-Date: Fri, 10 Mar 2006 14:05:54 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

Hi Vesa,

> I was playing a bit with grub.cfg and following crashes my vmware
> session... :)... I know I didn't remember first that there were
> syntaxtical changes in there, but even after correcting my mistake, it
> doesn't allow me move it with cursor keys, not in console or in video
> mode. Pressing enter correctly changes to video mode as it were first
> choice.

Yeah, error handling should be improved considerably.  I found some
other bugs related to this as well.  It's something I planned to work
on after my current networking code is in CVS.

--
Marco



