Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DIqKA-0004br-9E
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2005 11:50:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DIqK8-0004bJ-Lr
	for grub-devel@gnu.org; Tue, 05 Apr 2005 11:50:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DIqK6-0004aQ-QX
	for grub-devel@gnu.org; Tue, 05 Apr 2005 11:50:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DIqH1-0003e2-Co
	for grub-devel@gnu.org; Tue, 05 Apr 2005 11:47:27 -0400
Received: from [32.97.110.133] (helo=e35.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DIqJv-0002o0-MW
	for grub-devel@gnu.org; Tue, 05 Apr 2005 11:50:28 -0400
Received: from westrelay03.boulder.ibm.com (westrelay03.boulder.ibm.com
	[9.17.195.12])
	by e35.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j35FoCLg387296
	for <grub-devel@gnu.org>; Tue, 5 Apr 2005 11:50:12 -0400
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by westrelay03.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j35FoCCK218154
	for <grub-devel@gnu.org>; Tue, 5 Apr 2005 09:50:12 -0600
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j35FoCDJ009765
	for <grub-devel@gnu.org>; Tue, 5 Apr 2005 09:50:12 -0600
Received: from [192.168.0.101] (sig-9-65-60-217.mts.ibm.com [9.65.60.217])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j35FoCWY009752
	for <grub-devel@gnu.org>; Tue, 5 Apr 2005 09:50:12 -0600
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <87oectaeoz.fsf@student.han.nl>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<42521A4A.6040409@mauery.com> <87oectaeoz.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <7fde1e59c9cda26aff5ecf3a0eb86507@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 5 Apr 2005 10:50:10 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
Subject: Re: partition layouts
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
X-List-Received-Date: Tue, 05 Apr 2005 15:50:41 -0000

On Apr 5, 2005, at 2:02 AM, Marco Gerards wrote:

> Vernon Mauery <vernon-grub@mauery.com> writes:
>
>> Putting a restraint that says /boot/grub must be a separate
>> partition doesn't sound like a good idea.  It just clutters the
>> partition table with another small partition.
>
> For the apple this was always the case already.  It is something we
> can not change.

As I have described in the thread "set prefix on PPC", this is not 
correct. We are not constrained by ybin's behavior. We can create 
whatever partitioning layout we see fit, as long as firmware and OS can 
support it.

There is no hard requirement to have a separate /boot/grub, but I think 
the arguments I've raised point us in that direction.

-Hollis



