Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dx4zp-0006ka-AN
	for mharc-grub-devel@gnu.org; Mon, 25 Jul 2005 11:36:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dx4zl-0006iW-SI
	for grub-devel@gnu.org; Mon, 25 Jul 2005 11:35:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dx4zj-0006hd-VO
	for grub-devel@gnu.org; Mon, 25 Jul 2005 11:35:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dx4vw-0005FH-2m
	for grub-devel@gnu.org; Mon, 25 Jul 2005 11:32:00 -0400
Received: from [32.97.182.145] (helo=e5.ny.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Dx4qC-000225-Ps
	for grub-devel@gnu.org; Mon, 25 Jul 2005 11:26:04 -0400
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by e5.ny.us.ibm.com (8.12.11/8.12.11) with ESMTP id j6PFFAvN028163
	for <grub-devel@gnu.org>; Mon, 25 Jul 2005 11:15:10 -0400
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay02.pok.ibm.com (8.12.10/NCO/VERS6.7) with ESMTP id
	j6PFF9JW254130
	for <grub-devel@gnu.org>; Mon, 25 Jul 2005 11:15:09 -0400
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.12.11/8.13.3) with ESMTP id j6PFF9GR026104
	for <grub-devel@gnu.org>; Mon, 25 Jul 2005 11:15:09 -0400
Received: from [9.2.240.254] (luxury.watson.ibm.com [9.2.240.254])
	by d01av03.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j6PFF9Vd026070
	for <grub-devel@gnu.org>; Mon, 25 Jul 2005 11:15:09 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42E4BE5F.8030304@draigBrady.com>
References: <200507242044.19861.okuji@enbug.org>	<b26fbc12845012da894d84a60dc0f2df@penguinppc.org>
	<200507251111.56217.okuji@enbug.org>
	<42E4BE5F.8030304@draigBrady.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <798ee839cfbfdb4093c2e9e90b4d861e@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 25 Jul 2005 11:15:14 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: grub-install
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
X-List-Received-Date: Mon, 25 Jul 2005 15:35:58 -0000

On Jul 25, 2005, at 6:26 AM, P@draigBrady.com wrote:

> Yoshinori K. Okuji wrote:
>> On Monday 25 July 2005 04:04, Hollis Blanchard wrote:
>>> Is there a reason not to add all modules all the time?
>> I should have written more info in English. This is documented well, 
>> but only in Japanese.
>> There are several reasons. In the context of i386-pc:
>> - The size problem. We must keep the core image at least 31KB, so 
>> that we can embed it into the space right after the MBR. This is the 
>> most important reason. Very specific to i386-pc. I have no idea if 
>> other architectures have similar restrictions, but probably they do.
>
> In case others don't know the reason for "31KB":
>
> As can be seen in the attached common linux disk layout diagram,
> the optional DOS compatability region used by stage 1.5 is added by
> default by most partition managers, and is there so that partitions
> start on a cylinder boundry. Therefore its size is determined by the
> number of sectors (512 bytes) per cylinder. The maximum sectors per
> cylinder is 64, and so the largest size available for grub's stage 1.5
> is 63 * 512, or 32256 bytes.

This is for GRUB Legacy, right? There is no "stage 1.5" In GRUB2? What 
is the new layout?

-Hollis



