Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEoDn-0002L5-04
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 11:01:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEoDk-0002J8-SW
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:01:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEoDj-0002Hc-7M
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:01:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEoDi-0002HP-OY
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:00:58 -0500
Received: from smtp-vbr10.xs4all.nl ([194.109.24.30])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JEoDi-0007nn-7v
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:00:58 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0FG0uJx032838
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 17:00:56 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980801090921x7403159fjd40f89f4e272574d@mail.gmail.com>
	<47852F7C.6030407@nic.fi>
	<ca0f59980801100212w1de85abap7886d925e1998f41@mail.gmail.com>
	<ca0f59980801120051k33abcf07wc7c387dde7dfa718@mail.gmail.com>
	<ca0f59980801130049w7f3ab6f9rfe17821510424d6e@mail.gmail.com>
	<874pdhh920.fsf@xs4all.nl>
	<ca0f59980801140836m429c1db6r9026b49dfb936a51@mail.gmail.com>
	<87abn74ajo.fsf@xs4all.nl>
	<ca0f59980801150554hf8c173egef24ee00134340b0@mail.gmail.com>
	<87k5mbyxj4.fsf@xs4all.nl>
	<ca0f59980801150636t114baa79h76c6253d3cea8ff5@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 15 Jan 2008 17:01:52 +0100
In-Reply-To: <ca0f59980801150636t114baa79h76c6253d3cea8ff5@mail.gmail.com>
	(bean123ch@gmail.com's message of "Tue, 15 Jan 2008 22:36:14 +0800")
Message-ID: <87bq7nyt5b.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] jpeg image reader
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
X-List-Received-Date: Tue, 15 Jan 2008 16:01:01 -0000

Bean <bean123ch@gmail.com> writes:

[...]

>> Same for the other two lines.  With this change, only the legal
>> question remains.
>
> oh, i see.
>
> The IJG's source code:
>
> http://www.ijg.org/files/jpegsrc.v6b.tar.gz
>
> there is a legal issue section in the README file.

The license state that their README should be distributed together
with GRUB 2, if I understand it correctly.  As you might guess, this
is not acceptable.  Please be careful when using code from other
projects (or even better: totally avoid it!), at least tell us you did
so when submitting a patch.  Are you sure only the color space
conversion and the IDCT are the only things from the jpeg group you
used?  Please double check...

If it is only color space conversion and IDCT, I am sure we can write
our own code for this.  If you do now have the knowledge, I can help
you with this or point you to some documentation, if you'd like.

I hope you understand my situation...  I really like your code and I
want to help in any way to integrate it into GRUB 2.

--
Marco



