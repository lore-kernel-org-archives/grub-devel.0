Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKERf-0005sk-Fg
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 10:01:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKERd-0005s7-Ew
	for grub-devel@gnu.org; Wed, 30 Jan 2008 10:01:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKERc-0005r7-2F
	for grub-devel@gnu.org; Wed, 30 Jan 2008 10:01:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKERb-0005r1-RK
	for grub-devel@gnu.org; Wed, 30 Jan 2008 10:01:43 -0500
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JKERb-0003UU-Bd
	for grub-devel@gnu.org; Wed, 30 Jan 2008 10:01:43 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0UF1JUc030955
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 16:01:30 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080129122733.GA24823@thorin>
	<20080129155021.GG18831@tufnell.london.poggs.net>
	<20080129183005.GC12993@thorin> <479F8A02.9050901@poggs.co.uk>
	<20080129212257.GA4487@thorin> <479F9B60.1080509@poggs.co.uk>
	<20080129213911.GA4954@thorin>
	<ca0f59980801292311q4240d378ue86399033f1d3a1f@mail.gmail.com>
	<ca0f59980801300217n748009abvfe4d3327c9f93136@mail.gmail.com>
	<87ve5bjz2j.fsf@xs4all.nl>
	<ca0f59980801300436t1675975fme1c6a897ea2657ee@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 30 Jan 2008 16:02:55 +0100
In-Reply-To: <ca0f59980801300436t1675975fme1c6a897ea2657ee@mail.gmail.com>
	(bean123ch@gmail.com's message of "Wed, 30 Jan 2008 20:36:58 +0800")
Message-ID: <87r6fzjqzk.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: grub2 resets machine when reading from an xfs filesystem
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
X-List-Received-Date: Wed, 30 Jan 2008 15:01:46 -0000

Bean <bean123ch@gmail.com> writes:

[...]

>> > -  int call_hook (grub_uint64_t ino, char *filename)
>> > +  int __attribute__ ((regparm(1))) call_hook (grub_uint64_t ino, char
>> > *filename)
>> >      {
>> >        struct grub_fshelp_node *fdiro;
>>
>> Do you have a more generic solution to this?  Something that can be
>> compared with NESTED_FUNC_ATTR?  This is an i386 only bug...
>
> perhaps define NESTED_FUNC_ADDR2 as __attribute__ ((regparm(1)))  ?

Sounds ok to me.

>> Besides that, XFS is still not finished as BTrees are not yet
>> supported.  So big files/directories cannot be accessed yet :-/
>
> i'll check this out later.

Great! :-)

Currently XFS is not usable because of this.

--
Marco



