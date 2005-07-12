Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsMSu-0007u8-Qo
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2005 11:14:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsMSo-0007rn-UF
	for grub-devel@gnu.org; Tue, 12 Jul 2005 11:14:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsMSf-0007nw-Qx
	for grub-devel@gnu.org; Tue, 12 Jul 2005 11:14:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsMSf-0007jP-7K
	for grub-devel@gnu.org; Tue, 12 Jul 2005 11:14:17 -0400
Received: from [32.97.182.141] (helo=e1.ny.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DsMYc-0007Q1-2M
	for grub-devel@gnu.org; Tue, 12 Jul 2005 11:20:26 -0400
Received: from d01relay04.pok.ibm.com (d01relay04.pok.ibm.com [9.56.227.236])
	by e1.ny.us.ibm.com (8.12.11/8.12.11) with ESMTP id j6CFCWMb030504
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 11:12:32 -0400
Received: from d01av01.pok.ibm.com (d01av01.pok.ibm.com [9.56.224.215])
	by d01relay04.pok.ibm.com (8.12.10/NCO/VERS6.7) with ESMTP id
	j6CFCVXR220498
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 11:12:32 -0400
Received: from d01av01.pok.ibm.com (loopback [127.0.0.1])
	by d01av01.pok.ibm.com (8.12.11/8.13.3) with ESMTP id j6CFCUsm020348
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 11:12:30 -0400
Received: from [192.168.0.102] (sig-9-65-60-187.mts.ibm.com [9.65.60.187])
	by d01av01.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j6CFCUqe020283
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 11:12:30 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42D3C877.3040607@yahoo.fr>
References: <42D26452.3010706@yahoo.fr>
	<200507121258.40668.okuji@enbug.org>	<42D3B827.4090103@yahoo.fr>
	<87hdf0p4jy.fsf@student.han.nl> <42D3C877.3040607@yahoo.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 12 Jul 2005 10:12:32 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: [PATCH] Huge changes in mm.c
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
X-List-Received-Date: Tue, 12 Jul 2005 15:14:29 -0000

On Jul 12, 2005, at 8:41 AM, Vincent Pelletier wrote:
>
> Marco Gerards wrote:
>> So with this change all problems are fixed?  In that case this patch
>> needs to be committed.
>
> No I can read files from an ext2 partition on sparc64.
> What's the next step ? :) Loading modules ? I don't know exactly how to
> make a disk bootable, but I think I'll keep net boot for now.

In that case I would post the full patch for review now.

The PowerPC port lived for a long time without module support (although 
this was extremely awkward), so once your patch is fixed up it can be 
committed...

-Hollis



