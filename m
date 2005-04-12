Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DLIsz-0002cF-Sl
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2005 06:44:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DLIsf-0002FU-2T
	for grub-devel@gnu.org; Tue, 12 Apr 2005 06:44:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DLIsV-00029g-Cg
	for grub-devel@gnu.org; Tue, 12 Apr 2005 06:44:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DLIsS-0001yz-5Q
	for grub-devel@gnu.org; Tue, 12 Apr 2005 06:44:18 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DLJLE-0003e3-8A
	for grub-devel@gnu.org; Tue, 12 Apr 2005 07:14:00 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id A96DE9276
	for <grub-devel@gnu.org>; Tue, 12 Apr 2005 13:13:49 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 30095-03 for <grub-devel@gnu.org>;
	Tue, 12 Apr 2005 13:13:47 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id B2ED08819
	for <grub-devel@gnu.org>; Tue, 12 Apr 2005 13:13:47 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 6E801C045
	for <grub-devel@gnu.org>; Tue, 12 Apr 2005 13:13:47 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<200504071846.37030.okuji@enbug.org> <87d5t5pyb1.fsf@student.han.nl>
	<200504121215.53208.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 12 Apr 2005 13:13:47 +0200
In-Reply-To: <200504121215.53208.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Tue, 12 Apr 2005 12:15:53 +0200")
Message-ID: <87fyxwgsd0.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: partition layouts - "root"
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
X-List-Received-Date: Tue, 12 Apr 2005 10:44:48 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 08 April 2005 08:39 am, Marco Gerards wrote:
>> We could make a switch for this (`ls --devices', or `ls -d') or a new
>> command called `lsdev'.  If we do this everything will work like
>> expected, I think.
>
> Do you think it would be more convenient than the current behavior of ls? I'm 
> not sure. I'd like to know what others think about this.

By doing this, everything will work the same using the path set by
`cd'.  That will make things, for my feeling, more convenient.

--
Marco



