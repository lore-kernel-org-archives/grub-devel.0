Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CrIWZ-0004Fb-7p
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2005 11:17:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CrIMt-0000tQ-Ta
	for grub-devel@gnu.org; Wed, 19 Jan 2005 11:07:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CrIMe-0000lE-7I
	for grub-devel@gnu.org; Wed, 19 Jan 2005 11:07:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CrIMc-0000bF-1n
	for grub-devel@gnu.org; Wed, 19 Jan 2005 11:07:22 -0500
Received: from [32.97.110.130] (helo=e32.co.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CrHme-0003F1-SO
	for grub-devel@gnu.org; Wed, 19 Jan 2005 10:30:13 -0500
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e32.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j0JFU9ul635448
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 10:30:10 -0500
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j0JFU8Um447228
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 08:30:08 -0700
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j0JFU8pq012666
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 08:30:08 -0700
Received: from [192.168.0.3] (sig-9-65-60-120.mts.ibm.com [9.65.60.120])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j0JFU8ZS012646
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 08:30:08 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <41EE130A.1070709@yahoo.fr>
References: <1D080FCA-64FE-11D9-B21C-000A95A0560C@penguinppc.org>	<98B29D3E-6960-11D9-A482-000A95A0560C@penguinppc.org>	<200501181636.09127.okuji@enbug.org>
	<B018C3A0-69BD-11D9-8405-000A95A0560C@penguinppc.org>
	<41EE130A.1070709@yahoo.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <FFDA9DCB-6A2E-11D9-8405-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 19 Jan 2005 09:30:07 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
Subject: Re: device syntax again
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
X-List-Received-Date: Wed, 19 Jan 2005 16:17:38 -0000

On Jan 19, 2005, at 1:58 AM, Vincent Pelletier wrote:
>
> | Would you add
> | yet a third namespace? In Open Firmware use "disk"; in GRUB use 
> "hd0";
> | in Linux use "/dev/sda"?
>
> Isn't it possible to support both syntax ?
> (hd0,0)/path/file
> and
> ~ (/pci@1f,0/pci@1,1/ide@3/disk@0,0)/path/file
> ~ or
> ~ (disk)/path/file

That is exactly what I'd like to see.

Unfortunately, various code throughout GRUB looks for the first comma 
as separating the device name and partition number. So in the first 
example, code would decide that the device name is "/pci@1f" and the 
partition number is "0/pci@1,1/ide@3/disk@0,0", and cause an error.

Okuji and Marco feel it would be too confusing to even allow the first 
example, despite the fact that the second example would continue to 
work.

-Hollis



