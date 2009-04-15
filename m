Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lu7u1-0006J7-VY
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2009 12:23:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lu7tz-0006I3-FZ
	for grub-devel@gnu.org; Wed, 15 Apr 2009 12:23:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lu7tu-0006H1-RO
	for grub-devel@gnu.org; Wed, 15 Apr 2009 12:23:55 -0400
Received: from [199.232.76.173] (port=60144 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lu7tu-0006Gt-Gh
	for grub-devel@gnu.org; Wed, 15 Apr 2009 12:23:50 -0400
Received: from asmtpout016.mac.com ([17.148.16.91]:51958)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <drewsta@mac.com>) id 1Lu7tu-0005G1-5E
	for grub-devel@gnu.org; Wed, 15 Apr 2009 12:23:50 -0400
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Received: from [192.168.1.29]
	(rrcs-64-183-49-25.west.biz.rr.com [64.183.49.25]) by asmtp016.mac.com
	(Sun Java(tm) System Messaging Server 6.3-8.01 (built Dec 16 2008;
	32bit)) with ESMTPSA id <0KI500KN0HJB8050@asmtp016.mac.com> for
	grub-devel@gnu.org; Wed, 15 Apr 2009 09:23:38 -0700 (PDT)
Message-id: <8D5A091E-984A-435F-9D64-316BB7FF87D9@mac.com>
From: Drew Rosen <drewsta@mac.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <ca0f59980904150824n77e47ca7t184cec684cc34917@mail.gmail.com>
Date: Wed, 15 Apr 2009 09:23:34 -0700
References: <fd8d61830903180608l2ad4b32ag8122fbc748c64515@mail.gmail.com>
	<fd8d61830903180622w622c5892wf92ad2d7de73ad00@mail.gmail.com>
	<63BFAF74-73DE-4AB9-9243-FB54293863C8@mac.com>
	<49E45389.8040301@gmail.com>
	<3DCAF722-1A21-4614-B511-D7DA787F8C39@mac.com>
	<ca0f59980904150824n77e47ca7t184cec684cc34917@mail.gmail.com>
X-Mailer: Apple Mail (2.930.3)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: multiboot module in grub2 --with-platform=efi --target=i386 -
 TestingOnXserve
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
X-List-Received-Date: Wed, 15 Apr 2009 16:23:55 -0000

Thanks Bean. Totally appreciate your help with this.

I'm not familiar with the x86_64 support, and these notes were created  
6 months ago, but I thought they would be a good place to start...  
Don't hesitate to remove anything you think is misleading. I'm going  
to try to update it with better info as soon as possible.

Also, please be clear, we are not talking about Xserver. I'm trying to  
run 64 Bit Linux on an Apple MacIntel Xserve.

The systems I have are 2 x 2.66 Dual-Core Intel Xeon.

Thanks!



On Apr 15, 2009, at 8:24 AM, Bean wrote:

> Hi,
>
> From the wiki page you put up, you're obvious not familiar with
> grub2's efi support. x86_64-efi have been in grub2 for a long time,
> you just need to know how to build it, take a look at this page:
>
> http://grub.enbug.org/TestingOnMacbook
>
> Also, you can check out this post at ubuntu forum:
>
> http://ubuntuforums.org/showthread.php?t=995704
>
> D4T have successfully booted both 32-bit and 64-bit linux with Xserver
> 1.1 and 1.2.
>
> BTW, please don't put anything you're not sure of to the wiki page,
> it's misleading for other users.
>
> On Wed, Apr 15, 2009 at 9:58 PM, Drew Rosen <drewsta@mac.com> wrote:
>> We're interested, I've got 30 Xserves that will be paper weights  
>> pretty soon
>> if we don't get a 64 bit linux OS on them... rendering for 3d fx in  
>> movies.
>>
>> I'll try to start a http://grub.enbug.org/TestingOnXserve page  
>> shortly to
>> combine all the info we've gathered so far.
>
> -- 
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



