Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FHYyU-0004qq-6F
	for mharc-grub-devel@gnu.org; Thu, 09 Mar 2006 23:11:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FHYyO-0004m5-2x
	for grub-devel@gnu.org; Thu, 09 Mar 2006 23:11:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FHYyH-0004j8-7D
	for grub-devel@gnu.org; Thu, 09 Mar 2006 23:11:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FHYyH-0004j4-2l
	for grub-devel@gnu.org; Thu, 09 Mar 2006 23:11:21 -0500
Received: from [209.86.89.63] (helo=elasmtp-junco.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FHZ1U-0002Du-5Z
	for grub-devel@gnu.org; Thu, 09 Mar 2006 23:14:40 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by elasmtp-junco.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1FHYyF-0002xd-Om
	for grub-devel@gnu.org; Thu, 09 Mar 2006 23:11:19 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <200603081528.31577.cablnx@us.ibm.com>
References: <200603071429.26767.cablnx@us.ibm.com>
	<200603081135.12576.hollis@penguinppc.org>
	<200603081528.31577.cablnx@us.ibm.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <a8a312c44437fbb51cb9a056cfdeabd1@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 9 Mar 2006 22:11:19 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79b01a86197a05814e25f42ce1fda5714d350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: OF default catch on grub2 on 43p-260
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
X-List-Received-Date: Fri, 10 Mar 2006 04:11:32 -0000

On Mar 8, 2006, at 3:28 PM, Chris Abbey wrote:
> On Wednesday 08 March 2006 11:35 am, Hollis Blanchard wrote:
>
>> From the OF prompt, before you boot GRUB, could you do the following 
>> and
>> send the output:
>> 	0 > dev /memory@0
>> 	0 > .properties
>> In particular, the "available" property is the one I'm interested in. 
>> That
>> will tell us what areas of memory are considered free...
> 0 > dev /memory@0
>  ok
> 0 > .properties
> name                    memory
> device_type             memory
> reg                     00000000  40000000
> available               00004000 00bfc000 01400000 3ec00000
> #address-cells          00000001
> #size-cells             00000000
> 0 > boot floppy:,grubof.mod debug=all
> Failed to claim heap at 0x4000, len 0x1fb000
> DEFAULT CATCH!, code=fff00700 at   %SRR0: 00206090   %SRR1: 00023000
>  ok
> 0 >
>
> So If I'm reading that correctly, there is 0x00bfc000 bytes availabel 
> at an
> offest of 0x00004000, since grub is asking for 0x001fb000, and that is 
> less
> than 0x00bfc000... I don't get why it's failing.

Me neither. In the source, could you try adjusting the 0x4000 (it's 
hardcoded in kern/powerpc/ieee1275/init.c) to 0x5000 or 0x8000 or 
something?

-Hollis



