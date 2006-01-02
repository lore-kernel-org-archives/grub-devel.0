Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EtXse-0006hx-VW
	for mharc-grub-devel@gnu.org; Mon, 02 Jan 2006 17:10:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EtXsd-0006hs-NQ
	for grub-devel@gnu.org; Mon, 02 Jan 2006 17:10:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EtXsc-0006hf-4g
	for grub-devel@gnu.org; Mon, 02 Jan 2006 17:10:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EtXsc-0006hc-2M
	for grub-devel@gnu.org; Mon, 02 Jan 2006 17:10:14 -0500
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EtXtj-0004d2-1w
	for grub-devel@gnu.org; Mon, 02 Jan 2006 17:11:23 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr12.xs4all.nl (8.13.3/8.13.3) with ESMTP id k02M8MT8070176
	for <grub-devel@gnu.org>; Mon, 2 Jan 2006 23:08:29 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <43B6BA3C.1010909@gentoo.org> <87u0cp9n1a.fsf@xs4all.nl>
	<43B9A209.1080601@gentoo.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Mon, 02 Jan 2006 23:08:19 +0100
In-Reply-To: <43B9A209.1080601@gentoo.org> (Petteri =?iso-8859-1?Q?R=E4ty'?=
	=?iso-8859-1?Q?s?= message of "Mon, 02 Jan 2006 23:58:33 +0200")
Message-ID: <87irt2i8q4.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Executable stacks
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
X-List-Received-Date: Mon, 02 Jan 2006 22:10:15 -0000

Petteri R=E4ty <betelgeuse@gentoo.org> writes:

> I am not an expert in this area. Our tools just automatically warn you
> about executable stacks so I reported it here.

Sure :)

> "Some operating systems and GNU/Linux distributions don't have an
> executable stack for security reasons. Sometimes it does not have an
> executable stack by default, but the executable stack can be enabled
> again by tagging the binary."
>
> Better wording would be that some distributions don't allow executable
> stacks for security reasons and I did this modification to the wiki.

I noticed that, we were editing the same page simultaneously.  I hope
everything went right.

> "Another solution is enabling the executable stack again by calling some
> function."
>
> This is really vague. I think this should be dropped unless you can
> specify the name of the function but I leave the decision to you. I also
> had trouble understanding some of the stuff on the page but then again I
> am not an expert in these issues.

I changed the wording a bit.  I hope it is clearer now.  English is
not my native language and suggestions for improvements are more than
welcome. :-)

Thanks,
Marco



