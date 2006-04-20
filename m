Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWMpW-000827-RC
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 20:15:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWMpV-00081u-OW
	for grub-devel@gnu.org; Wed, 19 Apr 2006 20:15:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWMpU-00081f-5A
	for grub-devel@gnu.org; Wed, 19 Apr 2006 20:15:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWMpU-00081c-3U
	for grub-devel@gnu.org; Wed, 19 Apr 2006 20:15:28 -0400
Received: from [199.81.217.126] (helo=mx19.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FWMqh-0000fZ-BC
	for grub-devel@gnu.org; Wed, 19 Apr 2006 20:16:43 -0400
Received: from inet04.prod.fedex.com (inet04.prod.fedex.com [199.81.10.44])
	by mx19.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k3K0FMfY043738
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 19:15:22 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet04.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k3K0FLWL017398
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 19:15:22 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006042008151964:42802 ;
	Thu, 20 Apr 2006 08:15:19 +0800 
Received: from boston.corp.fedex.com (boston.corp.fedex.com [155.161.156.88])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id
	k3K0GxAe002614
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 20 Apr 2006 08:17:00 +0800
Date: Thu, 20 Apr 2006 08:15:27 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200604191358.08272.okuji@enbug.org>
Message-ID: <Pine.LNX.4.64.0604200812110.7624@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0604191910210.7064@boston.corp.fedex.com>
	<200604191358.08272.okuji@enbug.org>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/20/2006 08:15:19 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/20/2006 08:15:21 AM,
	Serialize complete at 04/20/2006 08:15:21 AM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: Re: 1) too big kernel on 1.92. 2) unrecognized: %lex-param.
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
X-List-Received-Date: Thu, 20 Apr 2006 00:15:30 -0000


On Wed, 19 Apr 2006, Yoshinori K. Okuji wrote:
> Can you debug it yourself a bit? I cannot afford buying so much memory. ;)

It says ...

error: tog big kernel (0x187a58 > 0xa7825100)

I would like to help debug further, but don't really know how or where to 
start ...

Again, the same kernel works on system with less memory. Also, the same 
4GB machine can still boot up with "loadlin".

Thanks,
Jeff.



