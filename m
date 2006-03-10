Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FHeGi-0003E4-Qm
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2006 04:50:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FHeGf-00031w-VF
	for grub-devel@gnu.org; Fri, 10 Mar 2006 04:50:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FHeGX-0002d9-TE
	for grub-devel@gnu.org; Fri, 10 Mar 2006 04:50:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FHeGU-0002ba-I7
	for grub-devel@gnu.org; Fri, 10 Mar 2006 04:50:31 -0500
Received: from [155.198.5.113] (helo=mr3.cc.ic.ac.uk)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FHeJk-0008NT-Kb
	for grub-devel@gnu.org; Fri, 10 Mar 2006 04:53:52 -0500
Received: from icexp4.cc.ic.ac.uk ([155.198.3.44] helo=icex.imperial.ac.uk)
	by mr3.cc.ic.ac.uk with smtp (Exim 4.51) id 1FHeGR-0000vA-UK
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:50:28 +0000
Received: from [155.198.117.83] ([155.198.117.83]) by icex.imperial.ac.uk with
	Microsoft SMTPSVC(6.0.3790.1830); Fri, 10 Mar 2006 09:49:25 +0000
Message-ID: <44114B9F.5050006@imperial.ac.uk>
Date: Fri, 10 Mar 2006 09:49:19 +0000
From: vincent guffens <v.guffens@imperial.ac.uk>
User-Agent: Debian Thunderbird 1.0.7 (X11/20051017)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <44100C67.6000402@itwm.fraunhofer.de>
In-Reply-To: <44100C67.6000402@itwm.fraunhofer.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-OriginalArrivalTime: 10 Mar 2006 09:49:25.0879 (UTC)
	FILETIME=[EAB52070:01C64427]
Cc: v.guffes@imperial.ac.uk
Subject: Re: Status of UNDI Support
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
X-List-Received-Date: Fri, 10 Mar 2006 09:50:42 -0000

I am resending this mail, it looks that it didn't get through:


Martin Vogt wrote:

> Hello grub2 developers,
>
>
> I just tried pxegrub2, but I found out that the network support
> is missing. (can load pxegrub, but no menu.lst or kernel etc....)
>  
>
hi,

i have been working on netboot support for grub2 for a while and even 
got it working once using code from etherboot.
I am now grubifying the work in order to submit a patch. The PCI support 
is on its way and is going to feature an abstract interface which should 
ease the merging of new implementations.

> My experience with grub1 and the etherboot based nic support,
> is that it does not work well, so I still use pxelinux.
> I always thought that grub2 wont use etheboot and only supports UNDI,
> like pxelinux.
>
>  
>
As far as I know, a lot of  problems related to netboot in grub were 
linked to the fact that  the drivers could not easily be linked together 
as it could  result in grub freezing of behaving improperly. The idea in 
grub2 is still to use the etherboot drivers but not to be limited by 
them. There will be a "glue" layer in order to import the etherboot 
drivers, hopefully with as little modifications as possible, but it will 
be possible to extend that.

> Isnt it possible to re-use some UNDI support from pxelinux and put it
> into grub2?
>
>  
>

I don't know very much about this UNDI support but this is certainly not 
incompatible with using the etherboot drivers for supported cards 
anyway. Grub is very flexible and we can certainly have both support if 
it is worth it.

> regards,
>
> Martin
>
>
>
>

-- 
		Vincent Guffens
		Intelligent Systems & Networks Group
		Research associate, Imperial College 



