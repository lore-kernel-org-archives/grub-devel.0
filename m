Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HOx5w-0004ZD-Te
	for mharc-grub-devel@gnu.org; Wed, 07 Mar 2007 09:26:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HOx5v-0004Z4-IA
	for grub-devel@gnu.org; Wed, 07 Mar 2007 09:26:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HOx5t-0004Yn-65
	for grub-devel@gnu.org; Wed, 07 Mar 2007 09:26:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HOx5s-0004Yk-Vk
	for grub-devel@gnu.org; Wed, 07 Mar 2007 09:26:17 -0500
Received: from smtp-vbr6.xs4all.nl ([194.109.24.26])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1HOx5m-0001v6-1t
	for grub-devel@gnu.org; Wed, 07 Mar 2007 09:26:10 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.8/8.13.8) with ESMTP id l27EQ8Xv084040
	for <grub-devel@gnu.org>; Wed, 7 Mar 2007 15:26:09 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <45EEA87F.5090109@raulete.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 07 Mar 2007 15:28:51 +0100
In-Reply-To: <45EEA87F.5090109@raulete.net> (adrian15@raulete.net's message of
	"Wed, 07 Mar 2007 12:56:47 +0100")
Message-ID: <87abypunz0.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: uuid support on grub2 status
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
X-List-Received-Date: Wed, 07 Mar 2007 14:26:19 -0000

adrian15 <adrian15@raulete.net> writes:

hi,

> I am intereested on reading uuid from ext2 partitions. I've been
> searching on grub2 source code and I suppose it is very similar to the
> fs->label function (or whatever it is), maybe only a transformation
> from binary UUID to ascii UUID is the only complicated thing to add.
>
> 		But before implementing anything...
>
> 	Has anyone worked on uuid support for ext2 on grub2?		

No, but it is on the todo list.  First we need generic interfaces for
this.  Support for this should not be limited to ext2.  I even think
this should not even be limited to filesystems, but sometimes
partitions or even disks can have UUIDs too.  In that case we should,
IMO, make that information available as well.

--
Marco



