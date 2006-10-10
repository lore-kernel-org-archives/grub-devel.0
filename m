Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXLFU-00026w-BI
	for mharc-grub-devel@gnu.org; Tue, 10 Oct 2006 13:18:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXLFS-00023c-6x
	for grub-devel@gnu.org; Tue, 10 Oct 2006 13:18:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXLFP-0001ys-1k
	for grub-devel@gnu.org; Tue, 10 Oct 2006 13:18:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXLFO-0001yS-RZ
	for grub-devel@gnu.org; Tue, 10 Oct 2006 13:18:30 -0400
Received: from [199.81.197.53] (helo=mx13.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GXLND-0004cg-Gj
	for grub-devel@gnu.org; Tue, 10 Oct 2006 13:26:35 -0400
Received: from inet05.prod.fedex.com (inet05.prod.fedex.com [199.81.10.63])
	by mx13.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k9AHIQse089270
	for <grub-devel@gnu.org>; Tue, 10 Oct 2006 12:18:26 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet05.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k9AHINMc006723; Tue, 10 Oct 2006 12:18:24 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006101101182231:3658 ;
	Wed, 11 Oct 2006 01:18:22 +0800 
Received: from [172.18.64.223] ([172.18.64.223])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k9AHFlW7031675
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Wed, 11 Oct 2006 01:15:56 +0800
Date: Wed, 11 Oct 2006 01:17:48 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <871wpg17df.fsf@xs4all.nl>
Message-ID: <Pine.LNX.4.64.0610110109360.8238@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0610100839080.598@boston.corp.fedex.com>
	<Pine.LNX.4.64.0610100901460.598@boston.corp.fedex.com>
	<1160447238.29722.4.camel@diesel>
	<Pine.LNX.4.64.0610101104160.598@boston.corp.fedex.com>
	<1160454731.32244.6.camel@diesel> <87ejtg1x3n.fsf@xs4all.nl>
	<Pine.LNX.4.64.0610101554340.28116@boston.corp.fedex.com>
	<8764es1bib.fsf@xs4all.nl>
	<1160494821.1123.17.camel@basalt.austin.ibm.com>
	<871wpg17df.fsf@xs4all.nl>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/11/2006 01:18:22 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 10/11/2006 01:18:24 AM,
	Serialize complete at 10/11/2006 01:18:24 AM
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
X-List-Received-Date: Tue, 10 Oct 2006 17:18:34 -0000

On Tue, 10 Oct 2006, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>> What exactly happens if we give the kernel a longer cmdline than it
>> supports? Does it just truncate, or fail to boot?
>
> It truncates.
>
>> Why not allow users to pass as much as they want, and just warn them if
>> it's >255?
>
> I am not sure what the impact is.  Linux has a memory map and I assume
> the memory after the commandline is used for other things, or might be
> overwritten.

Is it possible to "calculate" the needed offset for the exact cmdline 
length user pass in to grub and set this in grub2/kern/i386/pc/startup.S, 
then we don't need to worry about what the user pass in.


Jeff.



