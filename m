Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FZxX4-0002Nr-RL
	for mharc-grub-devel@gnu.org; Sat, 29 Apr 2006 18:03:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FZxX3-0002MQ-4w
	for grub-devel@gnu.org; Sat, 29 Apr 2006 18:03:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FZxX1-0002M3-Ro
	for grub-devel@gnu.org; Sat, 29 Apr 2006 18:03:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FZxX1-0002Lw-Hx
	for grub-devel@gnu.org; Sat, 29 Apr 2006 18:03:15 -0400
Received: from [155.198.117.152] (helo=crumpet.cpn.ee.ic.ac.uk)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1FZxaS-0001NW-RH
	for grub-devel@gnu.org; Sat, 29 Apr 2006 18:06:49 -0400
Received: from localhost ([127.0.0.1])
	by crumpet.cpn.ee.ic.ac.uk with esmtp (Exim 4.44) id 1FZxWz-0006nB-47
	for grub-devel@gnu.org; Sat, 29 Apr 2006 23:03:13 +0100
Message-ID: <4453E2A1.4000706@imperial.ac.uk>
Date: Sat, 29 Apr 2006 23:03:13 +0100
From: vincent guffens <v.guffens@imperial.ac.uk>
User-Agent: Mozilla Thunderbird 1.0.7 (X11/20051013)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <445388B5.1010601@imperial.ac.uk> <878xpoi1ez.fsf@xs4all.nl>
	<200604292254.29555.okuji@enbug.org>
In-Reply-To: <200604292254.29555.okuji@enbug.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: netboot related projects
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
X-List-Received-Date: Sat, 29 Apr 2006 22:03:18 -0000

Yoshinori K. Okuji wrote:
> On Saturday 29 April 2006 22:15, Marco Gerards wrote:
> 
>>vincent guffens <v.guffens@imperial.ac.uk> writes:
>>
>>Hi Vincent,
>>
>>
>>>I just wanted to let you know that I contacted the maintainer of
>>>Etherboot to inform him of my current attempt to port the etherboot
>>>drivers to grub2.
>>
>>Is he willing to cooperate with us so it will be easier to share code?
>>I think I once sent him an email about it...  But I am not sure
>>anymore. :-)
> 
> 
> Honestly, I don't like to copy Etherboot's drivers to GRUB any longer. I 
> rather consider how to use the UNDI interface provided by Etherboot. When I 
> worked on netboot in GRUB Legacy, Etherboot didn't support UNDI, so I had to 
> copy the drivers. According to him, the current Etherboot supports UNDI, so 
> it should be feasible to use Etherboot's drivers via UNDI.
> 
> I think the difficulty is the case where GRUB is not loaded by Etherboot, for 
> example, when GRUB boots from a disk directly. In this case, one way would be 
> to hack Etherboot so that Etherboot can be invoked by GRUB and give the 
> control back to GRUB.
> 
> From the experience of GRUB Legacy, I know how painful to synchronize code 
> with an external project, so I'd like to investigate this direction.

true, but this is why the idea here is to use the drivers without
modification or at least with as few modifications as possible. The
driver that I have working now (ns8390 to drive the qemu NE2000
emulation) works with no modification at all, it only requires the
inclusion of a few lines of code before the driver code and at the end
(i.e could be scripted in a general way). Further it does not put any
constraint on the GRUB interface. I don't know much about UNDI but I
checked that there is an UNDI driver in etherboot that could, I think,
be included just as mentioned above.


Of course, this require an additional "glue layer" which is not
particularly elegant. Please, let me know what you think about this way
of doing think as am I still spending some time of it in the hope that
it could be usefull for grub2 (the latest version can be found at
http://www.inma.ucl.ac.be/~guffens/grub2_netboot/ ).


--
	Vincent Guffens



