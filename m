Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DYRP2-0004Gx-44
	for mharc-grub-devel@gnu.org; Wed, 18 May 2005 12:28:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DYROz-0004G3-I7
	for grub-devel@gnu.org; Wed, 18 May 2005 12:28:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DYROy-0004Fc-Fa
	for grub-devel@gnu.org; Wed, 18 May 2005 12:28:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DYREv-0008Mz-ED
	for grub-devel@gnu.org; Wed, 18 May 2005 12:17:45 -0400
Received: from [216.57.210.178] (helo=backup.bxwa.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DYR4t-0001NA-Lv
	for grub-devel@gnu.org; Wed, 18 May 2005 12:07:23 -0400
Received: from [192.168.0.79] (209-166-92-131.lightstreamdata.com
	[209.166.92.131] (may be forged))
	by backup.bxwa.com (8.12.11/8.12.11) with ESMTP id j4IG8ccX003644
	for <grub-devel@gnu.org>; Wed, 18 May 2005 09:08:38 -0700
Message-ID: <428B6649.6030303@bxwa.com>
Date: Wed, 18 May 2005 08:59:05 -0700
From: Scott Becker <scottb@bxwa.com>
User-Agent: Mozilla Thunderbird 1.0.2 (Windows/20050317)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <428540C3.8090408@bxwa.com>
	<2d091050a84f4224f910d46898aa2442@penguinppc.org>
In-Reply-To: <2d091050a84f4224f910d46898aa2442@penguinppc.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: Debugging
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
X-List-Received-Date: Wed, 18 May 2005 16:28:10 -0000

I'm not familiar with strace (I'm just an imaging app programmer [on doze]).

The patch I'm referring to is on this page:
http://i2o.shadowconnect.com/download.php

I believe that since RH now defaults to using I2O_block for raid 
controllers instead of dpt_i2o from adaptec, then their shipping version 
of grub would have this patch applied.

Perhaps the patch could be reviewed, fixed and applied to GRUB2 and 
Legacy by folks who know grub (not I).

    thanks
    scottb


Hollis Blanchard wrote:

> On May 13, 2005, at 7:05 PM, Scott Becker wrote:
>
>> On the two servers I've installed RHEL 4 on, I've had trouble with 
>> grub. It's the combination of grub and the new I2O_block driver. I 
>> suspect the grub patch to support I2O is lacking.
>
>
> Are you referring to a particular patch?
>
>> I was wondering if Grub 0.95 or 2.0 has a facility to trace the 
>> changes being made when grub-install is being ran. After an install 
>> or an update I had to run grub-install to get it to boot again. In 
>> theory, this shouldn't be neccessary. Since it was, I thought it 
>> would be useful to be able to compare the areas of the disk written 
>> to during grub-install with what was written there before so that I 
>> could trace down the problem.
>
>
> I don't see anything like that in GRUB2's grub-setup.c, but it is a 
> good idea.
>
> I also don't see anything like that in GRUB Legacy's "grub". You could 
> always strace...
>
> -Hollis
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



