Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPvaD-00034D-JE
	for mharc-grub-devel@gnu.org; Sun, 02 Apr 2006 00:57:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPvaB-000325-8o
	for grub-devel@gnu.org; Sun, 02 Apr 2006 00:57:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPva8-0002zU-FM
	for grub-devel@gnu.org; Sun, 02 Apr 2006 00:57:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPva8-0002zL-8Z
	for grub-devel@gnu.org; Sun, 02 Apr 2006 00:57:00 -0500
Received: from [199.81.197.53] (helo=mx13.sac.fedex.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPvcu-00027h-57
	for grub-devel@gnu.org; Sun, 02 Apr 2006 00:59:52 -0500
Received: from inet03.prod.fedex.com (inet03.prod.fedex.com [199.81.10.43])
	by mx13.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k325uw9d079864
	for <grub-devel@gnu.org>; Sat, 1 Apr 2006 23:56:58 -0600 (CST)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet03.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k325uvpH003233
	for <grub-devel@gnu.org>; Sat, 1 Apr 2006 23:56:57 -0600 (CST)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006040213565626:80691 ;
	Sun, 2 Apr 2006 13:56:56 +0800 
Received: from indiana.corp.fedex.com (indiana.corp.fedex.com [155.161.156.89])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k325w9iB005553
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 2 Apr 2006 13:58:09 +0800
Date: Sun, 2 Apr 2006 13:58:09 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@indiana.corp.fedex.com
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <Pine.LNX.4.64.0604021349320.1262@indiana.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/02/2006 01:56:56 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/02/2006 01:56:57 PM,
	Serialize complete at 04/02/2006 01:56:57 PM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: grub cvs ... configfile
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
X-List-Received-Date: Sun, 02 Apr 2006 05:57:03 -0000



I just downloaded the lastest grub2 cvs (1.93) and can't seems to get 
configfile to work... it keeps rebooting.

grub> configfile /grub.cfg
... system reboots

Here's what's in grub.cfg
title Linux Init
         linux /linux/bzc1



Another problem that with the older 1.92 is that it doesn't work with 
initrd with 1.5GB RAM. It works fine with 128MB RAM. Same config, just 
less ram.


Also, it seems grub2 doesn't support very long command line. Anyway to 
increase the command line to more than 255 bytes as in the following ...

title Linux Test
         linux /linux/bzc1 root=/dev/ram0 ro \
         network=fixed \
         netaddr=188.18.88.188 \
         broadcast=188.18.88.191 \
         netmask=255.255.255.192 \
         gateway=188.18.88.139 \
         dns=188.18.88.139 \
         nssdns=0 \
         apm=1 gpm=1 \
         hostname=boston.corp.fedex.com master=hda \
         modules=\"e100\" \
         testing=very_long_line second_line=maybe
         initrd /linux/ramc1.gz



Thanks,
Jeff


