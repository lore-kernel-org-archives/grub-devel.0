Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HTE65-0005r4-6q
	for mharc-grub-devel@gnu.org; Mon, 19 Mar 2007 05:24:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HTE63-0005qf-T5
	for grub-devel@gnu.org; Mon, 19 Mar 2007 05:24:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HTE61-0005qT-R7
	for grub-devel@gnu.org; Mon, 19 Mar 2007 05:24:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HTE61-0005qQ-MO
	for grub-devel@gnu.org; Mon, 19 Mar 2007 04:24:05 -0500
Received: from relay.udl.es ([193.144.10.29] helo=relay2.udl.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1HTE4Y-0007Mj-Sb
	for grub-devel@gnu.org; Mon, 19 Mar 2007 05:22:35 -0400
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay2.udl.es (8.13.7/8.13.7) with ESMTP id l2J9MB79020078
	for <grub-devel@gnu.org>; Mon, 19 Mar 2007 10:22:16 +0100
Received: from [172.16.2.137] (eup34_08 [172.16.2.137])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id l2J99sq07913
	for <grub-devel@gnu.org>; Mon, 19 Mar 2007 10:09:58 +0100 (MET)
Message-ID: <45FE45AD.9000809@raulete.net>
Date: Mon, 19 Mar 2007 09:11:25 +0100
From: adrian15 <adrian15@raulete.net>
User-Agent: Thunderbird 1.5.0.9 (X11/20070102)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <200703151705.l2FH53LC032672@correoredir01.dinaserver.com>
In-Reply-To: <200703151705.l2FH53LC032672@correoredir01.dinaserver.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(relay2.udl.es [10.69.4.19]); Mon, 19 Mar 2007 10:22:16 +0100 (CET)
X-Virus-Scanned: ClamAV 0.88.7/2871/Mon Mar 19 06:24:29 2007 on relay2.udl.es
X-Virus-Status: Clean
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: Google Summer of Code 2007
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
X-List-Received-Date: Mon, 19 Mar 2007 09:24:08 -0000

> I agree, but we could give proposals for implementing features that
> work towards this goal a higher priority than those that
> don't. E.g. giving CDROM support and the fancy menu interface a higher
> priority, because that are two things GRUB Legacy already has (in most
> major distributions at least). And certainly without the fancy menu
> the major distributions aren't going to switch to GRUB2.
> 
> Jeroen Dekkers

I vote for grub2 cdrom support.

I suppose that you have designed grub2 the best way possible but Grub 
legacy wasn't.

These two years that I've been working with grub cdroms I've found two 
or three problems from the fact that grub cdrom was not tested fully.
For example when an error happened the cur_part_offset variable had to 
be reset so that the cdrom was read ok and it wasn't reset.

Moreover I think that if we want grub2 to be a great software it should 
be tested in a earlier stage of development on all the devices where it 
can it boot from.

adrian15


