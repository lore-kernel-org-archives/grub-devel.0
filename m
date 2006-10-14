Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYlXo-0004Tn-7h
	for mharc-grub-devel@gnu.org; Sat, 14 Oct 2006 11:35:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYlXm-0004SU-GU
	for grub-devel@gnu.org; Sat, 14 Oct 2006 11:35:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYlXi-0004Nt-KV
	for grub-devel@gnu.org; Sat, 14 Oct 2006 11:35:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYlXi-0004Nn-A4
	for grub-devel@gnu.org; Sat, 14 Oct 2006 11:35:18 -0400
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYlgP-0007RI-Ge
	for grub-devel@gnu.org; Sat, 14 Oct 2006 11:44:17 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id k9EFZECl033669
	for <grub-devel@gnu.org>; Sat, 14 Oct 2006 17:35:14 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87fye2swwa.fsf@xs4all.nl> <200610132213.34486.okuji@enbug.org>
	<878xjkrkqx.fsf@xs4all.nl> <200610141729.26325.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 14 Oct 2006 17:43:50 +0200
In-Reply-To: <200610141729.26325.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sat, 14 Oct 2006 17:29:26 +0200")
Message-ID: <87y7rirjgp.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Scripting (IMPORTANT!)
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
X-List-Received-Date: Sat, 14 Oct 2006 15:35:22 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 13 October 2006 23:03, Marco Gerards wrote:
>> It's good you mention this, because it's exactly the discussion I want
>> to start.  The question here is: How do we want to deal with the
>> `for'?
>>
>> In bash it iterates over all arguments.  The wildcards are expanded by
>> the shell and thus it just has a look at its arguments.  The question
>> here is, do we want to deal with wildcards?  It makes the code more
>> complex and I think there is little gain.
>>
>> For GRUB I think some kind of iterators are more useful.  In that case
>> you can write a module to iterate over certain data.  For example over
>> files, disks, partitions, terminals or whatever.  It leaves the bash
>> syntax, but it is more useful in our case and modular.
>
> If you make this feature only for "for", the behavior would be not intuitive 
> for the user. For instance, if "echo" does not interpret wildcards, we would 
> hear the same question, "Why doesn't this work?", again and again. Also, It 
> sounds really ugly to interpret wildcards in each command.

Ok, that sounds sane.  But it does not address my problem.  How would
one iterate over disks and partitions.  And perhaps other things like
loaded modules, etc.  Personally I do not care a lot about syntax, but
I want the language to be full features so most end users can do what
they want.

--
Marco




