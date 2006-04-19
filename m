Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWEtL-0002Uv-1U
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 11:46:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWEtJ-0002Ui-QY
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:46:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWEtH-0002UT-Ex
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:46:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWEtH-0002UQ-9f
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:46:51 -0400
Received: from [199.81.217.126] (helo=mx19.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FWEuP-0004KD-EW
	for grub-devel@gnu.org; Wed, 19 Apr 2006 11:48:01 -0400
Received: from inet05.prod.fedex.com (inet05.prod.fedex.com [199.81.10.63])
	by mx19.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k3JFkn07064179
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 10:46:49 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet05.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k3JFkjG2008447
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 10:46:47 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006041923464401:42042 ;
	Wed, 19 Apr 2006 23:46:44 +0800 
Received: from indiana.corp.fedex.com (indiana.corp.fedex.com [155.161.156.89])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k3JFmNiO010966
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 23:48:23 +0800
Date: Wed, 19 Apr 2006 23:48:23 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@indiana.corp.fedex.com
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <Pine.LNX.4.64.0604192343280.29606@indiana.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 11:46:44 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 04/19/2006 11:46:46 PM,
	Serialize complete at 04/19/2006 11:46:46 PM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: initrd command vs menu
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
X-List-Received-Date: Wed, 19 Apr 2006 15:46:53 -0000


Can't boot initrd using "menu", but booting from command line works.

@ "testing" {
 	linux /linux/bzc1 root=/dev/ram
 	initrd /linux/ramc1.gz
}

the above can't boot. Error is ...

UDF-fs: No partition found (1)
Kernel panic - not syncing: VFS: Unable to mount root fs on 
unknown-block(1,0)



grub> linux /linux/bzc1 root=/dev/ram
grub> initrd /linux/ramc1.gz
grub> boot

the above boots.


Strange?


Thanks,
Jeff


