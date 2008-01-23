Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHko4-0004rK-EN
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 13:58:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHko2-0004qo-N2
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:58:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHko0-0004qc-7J
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:58:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHko0-0004qZ-24
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:58:36 -0500
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHknz-0003qC-K1
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:58:35 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0NIwY8U012899
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 19:58:34 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4794EC4B.8080301@prolly.org> <87bq7crcug.fsf@xs4all.nl>
	<20080123115724.GF27060@thorin> <47976145.8050507@prolly.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 23 Jan 2008 19:59:51 +0100
In-Reply-To: <47976145.8050507@prolly.org> (Douglas Ward's message of "Wed, 23
	Jan 2008 10:46:13 -0500")
Message-ID: <87myqwcqqg.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: netboot/UNDI status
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
X-List-Received-Date: Wed, 23 Jan 2008 18:58:38 -0000

Douglas Ward <douglas.ward@prolly.org> writes:

> Robert Millan wrote:
>> On Wed, Jan 23, 2008 at 12:38:31PM +0100, Marco Gerards wrote:
>>   
>>> But to be honest, there are more important issues than networking in
>>> the short term...
>>>     
>>
>> ACK.  Let's focus on what GRUB excels at, instead of trying to compete
>> with etherboot just yet...
>>   
> actually what i need isn't something that competes with etherboot/gpxe
> but something that competes with pxelinux.

I am not a networking expert.  pxelinux means that you load it over
PXE, not that it adds such capabilities?

You can make a PXE binary from GRUB 2.  So GRUB 2 can be transferred
over PXE.  But GRUB cannot access the network after that.  This is
work in progress, but this will not happen the next few months.

--
Marco



