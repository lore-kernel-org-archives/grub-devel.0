Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWNN4-0006jK-FG
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 20:50:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWNN2-0006it-Pi
	for grub-devel@gnu.org; Wed, 19 Apr 2006 20:50:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWNMz-0006eB-FU
	for grub-devel@gnu.org; Wed, 19 Apr 2006 20:50:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWNMz-0006du-91
	for grub-devel@gnu.org; Wed, 19 Apr 2006 20:50:05 -0400
Received: from [199.81.216.126] (helo=mx17.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FWNOC-0003Mh-Kr
	for grub-devel@gnu.org; Wed, 19 Apr 2006 20:51:20 -0400
Received: from inet06.prod.fedex.com (inet06.prod.fedex.com [199.81.10.64])
	by mx17.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k3K0o3L4058550
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 19:50:03 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet06.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k3K0o0YD007402
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 19:50:01 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006042008495926:42982 ;
	Thu, 20 Apr 2006 08:49:59 +0800 
Received: from boston.corp.fedex.com (boston.corp.fedex.com [155.161.156.88])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id
	k3K0pddC019697
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 20 Apr 2006 08:51:39 +0800
Date: Thu, 20 Apr 2006 08:50:07 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <Pine.LNX.4.64.0604200812110.7624@boston.corp.fedex.com>
Message-ID: <Pine.LNX.4.64.0604200835110.22802@boston.corp.fedex.com>
References: <Pine.LNX.4.64.0604191910210.7064@boston.corp.fedex.com>
	<200604191358.08272.okuji@enbug.org>
	<Pine.LNX.4.64.0604200812110.7624@boston.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/20/2006 08:49:59 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/20/2006 08:50:01 AM,
	Serialize complete at 04/20/2006 08:50:01 AM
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
X-List-Received-Date: Thu, 20 Apr 2006 00:50:09 -0000


> On Wed, 19 Apr 2006, Yoshinori K. Okuji wrote:
>> Can you debug it yourself a bit? I cannot afford buying so much memory. ;)
>
> error: tog big kernel (0x187a58 > 0xa7825100)

Wait a second, it's obviously wrong, huh?

Thanks for pointing this out. 0xa7825100 has a leading "1", so needs to 
cast as unsigned.


Thank you,
Jeff.


Here's a patch to fix the problem ...

--- ./loader/i386/pc/linux.c.org	2006-04-20 08:39:51 +0800
+++ ./loader/i386/pc/linux.c	2006-04-20 08:33:39 +0800
@@ -81,9 +81,10 @@
    if (! file)
      goto fail;

-  if (grub_file_size (file) > (grub_ssize_t) grub_os_area_size)
+  if ((unsigned) grub_file_size (file) > (unsigned) (grub_ssize_t) grub_os_area_size)
      {
-      grub_error (GRUB_ERR_OUT_OF_RANGE, "too big kernel");
+      grub_error (GRUB_ERR_OUT_OF_RANGE, "too big kernel (0x%x > 0x%x)",
+      	grub_file_size (file), (grub_ssize_t) grub_os_area_size);
        goto fail;
      }



