Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D8mDb-000590-0w
	for mharc-grub-devel@gnu.org; Tue, 08 Mar 2005 16:26:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D8mBv-0004ou-AW
	for grub-devel@gnu.org; Tue, 08 Mar 2005 16:24:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D8mBj-0004kQ-0W
	for grub-devel@gnu.org; Tue, 08 Mar 2005 16:24:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D8mBh-0004dU-JZ
	for grub-devel@gnu.org; Tue, 08 Mar 2005 16:24:21 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D8ldA-0003cS-Oh
	for grub-devel@gnu.org; Tue, 08 Mar 2005 15:48:40 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 428CD8906
	for <grub-devel@gnu.org>; Tue,  8 Mar 2005 21:48:10 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 05764-03 for <grub-devel@gnu.org>;
	Tue,  8 Mar 2005 21:48:09 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 644D08F1F
	for <grub-devel@gnu.org>; Tue,  8 Mar 2005 21:48:09 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 12646C045
	for <grub-devel@gnu.org>; Tue,  8 Mar 2005 21:48:09 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200503022248.27208.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 08 Mar 2005 21:48:10 +0100
In-Reply-To: <200503022248.27208.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 2 Mar 2005 22:48:27 +0100")
Message-ID: <87mztdlv91.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: dist files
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
X-List-Received-Date: Tue, 08 Mar 2005 21:26:16 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> Hmm, I don't know if you know, but Makefile.in records distributed 
> files. Apparently, this list is not maintained at all. Possibly we 
> should consider a better way to define which files should be 
> distributed.

Unfortunately I know little about building processes.  I see that it
was not updated and I also think automating this process would be
wise.  Does no one have any idea how to do this?

Thanks,
Marco



