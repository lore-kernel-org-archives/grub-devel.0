Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CtprY-0003Bb-Nk
	for mharc-grub-devel@gnu.org; Wed, 26 Jan 2005 11:17:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CtprW-0003AZ-Ib
	for grub-devel@gnu.org; Wed, 26 Jan 2005 11:17:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CtprV-0003AD-I9
	for grub-devel@gnu.org; Wed, 26 Jan 2005 11:17:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CtpoX-0002AM-2h
	for grub-devel@gnu.org; Wed, 26 Jan 2005 11:14:41 -0500
Received: from [207.115.63.102] (helo=pimout3-ext.prodigy.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ctp9i-0003FW-UC
	for grub-devel@gnu.org; Wed, 26 Jan 2005 10:32:31 -0500
Received: from [192.168.1.125] (adsl-66-142-226-17.dsl.kscymo.swbell.net
	[66.142.226.17])
	by pimout3-ext.prodigy.net (8.12.10 milter /8.12.10) with ESMTP id
	j0QFWPoB171634
	for <grub-devel@gnu.org>; Wed, 26 Jan 2005 10:32:30 -0500
Message-ID: <41F7B808.7010809@mail.fsix.com>
Date: Wed, 26 Jan 2005 09:32:24 -0600
From: Carlos Knowlton <cknowlton@mail.fsix.com>
User-Agent: Mozilla Thunderbird 0.9 (X11/20041127)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <41F79D9D.8090909@mail.fsix.com>
In-Reply-To: <41F79D9D.8090909@mail.fsix.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: grub with GPT problem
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
X-List-Received-Date: Wed, 26 Jan 2005 16:17:47 -0000

Carlos Knowlton wrote:

> Hi,
>
> I've got a 3Ware 9500 12 Harware RAID controller that is full of 25GB

oops, make that "12 250GB drives"  sorry about that.

> S-ATA drives (total storage = 2.75TB).  To my 64bit FC3 box, this looks
> like a single huge SCSI disk (/dev/sda).  I used parted to create GPT
> partitions on it, (because nothing else would work on a volume that
> big).  This seems to work fine, except that grub doesn't seem to
> recognize GPT partitions.
> So here's my question:  Does anyone know a way to boot from huge volumes
> (where "huge" =  >2TB)?   even if it doesn't involve grub, or GPT, I'm
> open to suggestions.  Any clues?
>
>
> Thanks!
> Carlos Knowlton
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

-CK


