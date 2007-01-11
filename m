Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H4omE-0001ab-JE
	for mharc-grub-devel@gnu.org; Wed, 10 Jan 2007 20:30:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H4omC-0001a8-TE
	for grub-devel@gnu.org; Wed, 10 Jan 2007 20:30:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H4omB-0001Z8-9e
	for grub-devel@gnu.org; Wed, 10 Jan 2007 20:30:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H4omB-0001Yq-4f
	for grub-devel@gnu.org; Wed, 10 Jan 2007 20:30:43 -0500
Received: from [199.81.197.53] (helo=mx13.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1H4omA-0001Xk-MC
	for grub-devel@gnu.org; Wed, 10 Jan 2007 20:30:42 -0500
Received: from inet04.prod.fedex.com (inet04.prod.fedex.com [199.81.10.44])
	by mx13.sac.fedex.com (8.13.8/8.13.8) with ESMTP id l0B1UfKd027953
	for <grub-devel@gnu.org>; Wed, 10 Jan 2007 19:30:41 -0600 (CST)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet04.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	l0B1Udfn009206
	for <grub-devel@gnu.org>; Wed, 10 Jan 2007 19:30:40 -0600 (CST)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2007011109303773:81517 ;
	Thu, 11 Jan 2007 09:30:37 +0800 
Received: from boston.corp.fedex.com (boston.corp.fedex.com [155.161.156.88])
	by indiana.corp.fedex.com (8.13.8/8.13.8) with ESMTP id
	l0B1RNku001723
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 11 Jan 2007 09:27:23 +0800
Date: Thu, 11 Jan 2007 09:30:35 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <Pine.LNX.4.64.0701110906310.16668@boston.corp.fedex.com>
Message-ID: <Pine.LNX.4.64.0701110924251.16668@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0701110906310.16668@boston.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 01/11/2007 09:30:37 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 01/11/2007 09:30:39 AM,
	Serialize complete at 01/11/2007 09:30:39 AM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: Re: grub.cfg sytax ... need help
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
X-List-Received-Date: Thu, 11 Jan 2007 01:30:45 -0000


I should add that upon power up, grub2 doesn't read the grub.cfg, but
from commandline, specifying "configfile (hd0,14)/grub/grub.cfg" 
successfully loaded the mneu entry, and $prefix=(hd0,14)/grub.

Previous cvs downloaded prior to Dec 19 2006 works fine.

Is there a syntax change? I've traced down to this ...

Right after it read '@ "Linux Init" {', it jumps to 
grub_normal_init_page().


Thanks,
Jeff

On Thu, 11 Jan 2007, Jeff Chua wrote:

>
> The recent grub2 cvs doesn't seem to recognize this anymore ...
>
> 	@ "Linux Init" {
> 		linux (hd0,14)/linux/bzc1 root=/dev/sda2 resume=/dev/sda3
> 	}
>
> What's the new syntax?
>
> Thanks,
> Jeff
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


