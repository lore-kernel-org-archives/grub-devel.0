Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H4oQb-0005LJ-G1
	for mharc-grub-devel@gnu.org; Wed, 10 Jan 2007 20:08:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H4oQa-0005JU-2a
	for grub-devel@gnu.org; Wed, 10 Jan 2007 20:08:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H4oQW-0005H2-Of
	for grub-devel@gnu.org; Wed, 10 Jan 2007 20:08:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H4oQW-0005Gt-E7
	for grub-devel@gnu.org; Wed, 10 Jan 2007 20:08:20 -0500
Received: from [199.81.197.53] (helo=mx13.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1H4oQV-0006NY-Mt
	for grub-devel@gnu.org; Wed, 10 Jan 2007 20:08:20 -0500
Received: from inet06.prod.fedex.com (inet06.prod.fedex.com [199.81.10.64])
	by mx13.sac.fedex.com (8.13.8/8.13.8) with ESMTP id l0B18DER096789
	for <grub-devel@gnu.org>; Wed, 10 Jan 2007 19:08:13 -0600 (CST)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet06.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	l0B18Ap9001190
	for <grub-devel@gnu.org>; Wed, 10 Jan 2007 19:08:11 -0600 (CST)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2007011109080936:81486 ;
	Thu, 11 Jan 2007 09:08:09 +0800 
Received: from boston.corp.fedex.com (boston.corp.fedex.com [155.161.156.88])
	by indiana.corp.fedex.com (8.13.8/8.13.8) with ESMTP id
	l0B14sTL001523
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 11 Jan 2007 09:04:54 +0800
Date: Thu, 11 Jan 2007 09:08:06 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@boston.corp.fedex.com
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <Pine.LNX.4.64.0701110906310.16668@boston.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 01/11/2007 09:08:09 AM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 01/11/2007 09:08:11 AM,
	Serialize complete at 01/11/2007 09:08:11 AM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: grub.cfg sytax ... need help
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
X-List-Received-Date: Thu, 11 Jan 2007 01:08:24 -0000


The recent grub2 cvs doesn't seem to recognize this anymore ...

 	@ "Linux Init" {
 		linux (hd0,14)/linux/bzc1 root=/dev/sda2 resume=/dev/sda3
 	}

What's the new syntax?

Thanks,
Jeff


