Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FHiHQ-0006KQ-0V
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2006 09:07:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FHiHO-0006Gl-3l
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:07:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FHiHK-00068r-Ri
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:07:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FHiHK-00068d-KO
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:07:38 -0500
Received: from [194.109.24.26] (helo=smtp-vbr6.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FHiKd-0005UQ-DG
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:11:03 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr6.xs4all.nl (8.13.3/8.13.3) with ESMTP id k2AE7aOi009016
	for <grub-devel@gnu.org>; Fri, 10 Mar 2006 15:07:37 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <44100C67.6000402@itwm.fraunhofer.de>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 10 Mar 2006 15:07:36 +0100
In-Reply-To: <44100C67.6000402@itwm.fraunhofer.de> (Martin Vogt's message of
	"Thu, 09 Mar 2006 12:07:19 +0100")
Message-ID: <878xriwfyv.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Status of UNDI Support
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
X-List-Received-Date: Fri, 10 Mar 2006 14:07:42 -0000

Martin Vogt <vogt@itwm.fraunhofer.de> writes:

Hi Martin,

> I just tried pxegrub2, but I found out that the network support
> is missing. (can load pxegrub, but no menu.lst or kernel etc....)
>
> My experience with grub1 and the etherboot based nic support,
> is that it does not work well, so I still use pxelinux.
> I always thought that grub2 wont use etheboot and only supports UNDI,
> like pxelinux.

At the moment GRUB 2 does not support networking.  But we are working
on that.

> Isnt it possible to re-use some UNDI support from pxelinux and put it
> into grub2?

I don't know.  I think it is better that we write it ourselves, it
does not appear too hard to implement...

--
Marco



