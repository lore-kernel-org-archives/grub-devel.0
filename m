Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQOcP-0004Hc-25
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 11:38:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQOcN-0004Ej-5R
	for grub-devel@gnu.org; Tue, 05 Aug 2008 11:38:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQOcL-0004Am-9J
	for grub-devel@gnu.org; Tue, 05 Aug 2008 11:38:34 -0400
Received: from [199.232.76.173] (port=60912 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQOcK-0004A3-Nz
	for grub-devel@gnu.org; Tue, 05 Aug 2008 11:38:32 -0400
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32]:1131)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KQOcK-00020t-37
	for grub-devel@gnu.org; Tue, 05 Aug 2008 11:38:32 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id m75FcQV6092000
	for <grub-devel@gnu.org>; Tue, 5 Aug 2008 17:38:27 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1217459965.26275.14.camel@fz-deb.local>
	<877ib1hvce.fsf@xs4all.nl> <20080801130222.GA12405@thorin>
	<87k5evhimz.fsf@xs4all.nl> <1217933393.7116.1.camel@fz.local>
	<1217936298.14245.0.camel@fz.local> <87d4knehfs.fsf@xs4all.nl>
	<1217942346.20134.1.camel@fz.local>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 05 Aug 2008 17:41:07 +0200
In-Reply-To: <1217942346.20134.1.camel@fz.local> (Felix Zielcke's message of
	"Tue, 05 Aug 2008 15:19:06 +0200")
Message-ID: <87wsivcvvw.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] skip over invalid BSD partitions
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
X-List-Received-Date: Tue, 05 Aug 2008 15:38:35 -0000

Felix Zielcke <fzielcke@z-51.de> writes:

> Am Dienstag, den 05.08.2008, 15:10 +0200 schrieb Marco Gerards:
>> Felix Zielcke <fzielcke87@googlemail.com> writes:
>> 
>> > 2008-08-05  Felix Zielcke  <fzielcke@z-51.de>
>> >
>> > 	* partmap/pc.c (pc_partition_map_iterate): Do not abort on an invalid BSD
>> > 	magic or if there's no space left, use grub_dprintf to issue a warning.
>> 
>> Looks fine.
> Hurray.
>
>> > +		    {
>> > +		      grub_dprintf ("partition",
>> > +				    "invalid disk label magic 0x%x on partition %d\n"
>> > +				    label.magic, p.index);
>> > +		      continue;
>> > +		    }
>> 
>> Isn't a comma missing after the second string?  I am surprised that
>> this compiles.  Or am I missing something?
>> 
> You're right, shame on me I notice to missing spaces but not a missing
> comma.
> Attached.

Seems fine to me :-)

--
Marco



