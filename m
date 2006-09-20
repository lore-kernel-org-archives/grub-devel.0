Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GPtZP-0004hk-Ih
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2006 00:20:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GPtZN-0004hK-KR
	for grub-devel@gnu.org; Wed, 20 Sep 2006 00:20:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GPtZM-0004gp-R5
	for grub-devel@gnu.org; Wed, 20 Sep 2006 00:20:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GPtZM-0004gl-NZ
	for grub-devel@gnu.org; Wed, 20 Sep 2006 00:20:20 -0400
Received: from [199.81.193.118] (helo=mx11.sac.fedex.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GPtcZ-0006Wb-PI
	for grub-devel@gnu.org; Wed, 20 Sep 2006 00:23:39 -0400
Received: from inet04.prod.fedex.com (inet04.prod.fedex.com [199.81.10.44])
	by mx11.sac.fedex.com (8.13.6/8.13.6) with ESMTP id k8K4KGNd005647
	for <grub-devel@gnu.org>; Tue, 19 Sep 2006 23:20:16 -0500 (CDT)
	(envelope-from jeff84@silk.corp.fedex.com)
Received: from entpm11.apac.fedex.com (entpm11.apac.fedex.com [155.161.92.11])
	by inet04.prod.fedex.com (8.12.11/8.12.11) with ESMTP id
	k8K4KEl9015495
	for <grub-devel@gnu.org>; Tue, 19 Sep 2006 23:20:15 -0500 (CDT)
Received: from indiana.corp.fedex.com ([155.161.156.89])
	by entpm11.apac.fedex.com (Lotus Domino Release 5.0.8)
	with ESMTP id 2006092012201360:3648 ;
	Wed, 20 Sep 2006 12:20:13 +0800 
Received: from indiana.corp.fedex.com (indiana.corp.fedex.com [155.161.156.89])
	by indiana.corp.fedex.com (8.13.5/8.13.5) with ESMTP id k8K4G21F030410
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 20 Sep 2006 12:16:02 +0800
Date: Wed, 20 Sep 2006 12:16:02 +0800 (SGT)
From: Jeff Chua <jeff84@silk.corp.fedex.com>
X-X-Sender: root@indiana.corp.fedex.com
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <Pine.LNX.4.64.0609201155110.19747@indiana.corp.fedex.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 09/20/2006 12:20:13 PM,
	Serialize by Router on ENTPM11/FEDEX(Release 5.0.8 |June 18,
	2001) at 09/20/2006 12:20:15 PM,
	Serialize complete at 09/20/2006 12:20:15 PM
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: how to increase commandline size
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
X-List-Received-Date: Wed, 20 Sep 2006 04:20:21 -0000


I need to pass parameters such as network IP, mask, hostname in grub.cfg, 
but currently grub2 can only handle up to 100 bytes???

Where do I need to modify to make grubs support up to say 1000 bytes in 
grub.cfg ...

@ "Linux Test" {
         linux (hd0,1)/linux/bzc1 root=/dev/ram0 ro master=sda \
 		hostname=boston ip=1.2.3.4 \
 		test=\"testing a very long line to pass from grub\"
         initrd (hd0,1)/linux/ramc1.gz
}



Thanks,
Jeff


