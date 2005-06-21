Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DkjsV-0002pv-Ba
	for mharc-grub-devel@gnu.org; Tue, 21 Jun 2005 10:37:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DkjsO-0002lt-VQ
	for grub-devel@gnu.org; Tue, 21 Jun 2005 10:37:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DkjsI-0002hj-3c
	for grub-devel@gnu.org; Tue, 21 Jun 2005 10:37:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DkjsF-0002WN-Mo
	for grub-devel@gnu.org; Tue, 21 Jun 2005 10:37:11 -0400
Received: from [32.97.110.131] (helo=e33.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DkjlN-0005OM-Em
	for grub-devel@gnu.org; Tue, 21 Jun 2005 10:30:05 -0400
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e33.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j5LEPmmD664334
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 10:25:58 -0400
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j5LEPlOD328986
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 08:25:47 -0600
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	j5LEPljQ013440
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 08:25:47 -0600
Received: from [192.168.0.101] (sig-9-65-60-196.mts.ibm.com [9.65.60.196])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j5LEPkGe013425
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 08:25:46 -0600
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <1119355494.3293.23.camel@enki.eridu>
References: <2d5a560e06481e7a00c3495609cc49c9@penguinppc.org>
	<1119355494.3293.23.camel@enki.eridu>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <86e74a921ac42fc4616997e3422a885e@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 21 Jun 2005 09:25:48 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: Apple partition map bug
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
X-List-Received-Date: Tue, 21 Jun 2005 14:37:23 -0000

On Jun 21, 2005, at 7:04 AM, Paul Nasrat wrote:
> file -k ubuntu-powerepc_hoary
> ubuntu_powerpc_hoary: x86 boot sector\012- Apple Partition data block

Ah, right! It also has a DOS map... this explains why the debug prints 
I had in partmap/apple.c were not displaying. It seems the problem may 
be not examining grub_pc_partition_entry.flag when iterating over DOS 
maps,

Thanks, I was starting to get annoyed. :)

-Hollis



