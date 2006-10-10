Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GX9is-0003Mq-I2
	for mharc-grub-devel@gnu.org; Tue, 10 Oct 2006 01:00:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GX9ir-0003MX-0U
	for grub-devel@gnu.org; Tue, 10 Oct 2006 01:00:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GX9io-0003Lc-MF
	for grub-devel@gnu.org; Tue, 10 Oct 2006 01:00:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GX9io-0003LZ-ER
	for grub-devel@gnu.org; Tue, 10 Oct 2006 01:00:06 -0400
Received: from [199.81.216.126] (helo=mx17.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GX9qV-0004lv-TS
	for grub-devel@gnu.org; Tue, 10 Oct 2006 01:08:04 -0400
Received: from inet07.prod.fedex.com (inet07.prod.fedex.com [199.81.10.228])
	by mx17.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k9A502lV019559
	for <grub-devel@gnu.org>; Tue, 10 Oct 2006 00:00:02 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet07.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k9A4xx7j014701; Tue, 10 Oct 2006 00:00:00 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006101012595721:3043 ;
	Tue, 10 Oct 2006 12:59:57 +0800 
Received: from [155.161.115.28] ([155.161.115.28])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k9A4vY66013085
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Tue, 10 Oct 2006 12:57:35 +0800
Date: Tue, 10 Oct 2006 12:59:35 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1160454731.32244.6.camel@diesel>
Message-ID: <Pine.LNX.4.64.0610101246320.10244@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0610100839080.598@boston.corp.fedex.com>
	<Pine.LNX.4.64.0610100901460.598@boston.corp.fedex.com>
	<1160447238.29722.4.camel@diesel>
	<Pine.LNX.4.64.0610101104160.598@boston.corp.fedex.com>
	<1160454731.32244.6.camel@diesel>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/10/2006 12:59:57 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/10/2006 12:59:59 PM,
	Serialize complete at 10/10/2006 12:59:59 PM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Cc: Jeff Chua <jchua@fedex.com>
Subject: Re: how to increase commandline size (patch + changelog)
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
X-List-Received-Date: Tue, 10 Oct 2006 05:00:09 -0000


On Mon, 9 Oct 2006, Hollis Blanchard wrote:

>> Shall I use '#ifdef __linux__' to include <asm/param.h> only on linux, and
>> '#define COMMAND_LINE_SIZE 255' for non-linux system?
>
5B> Well, does this number change often? If not, let's just copy it.
>
> If so, then we're screwed anyways because asm/param.h would only match
> the installed kernel's limit, so may not work for other kernel versions.

You're right. asm/param.h determines the limit. We've read this from here 
for linux.

The idea is that there are users out there who wants to pass quite a few 
parameters during boot, and loadlin currently handles this. I'm passing 
network address, netmask, broadcast, hostname, modules_to_load and boot 
the system up using ramdisk. This allow every system to be unique and yet 
able to boot from the same CDROM/image.

So, another approach is to use "configure --CommandLineSize=1024" to 
specify the size, but I thought reading from asm/param.h would be easier.

Setting the current limit to 255 essentially means grub sets it's own 
limit, and even the kernel supports 1024, grub doesn't.


Jeff.




