Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXevt-0002HR-3C
	for mharc-grub-devel@gnu.org; Wed, 20 Jan 2010 13:05:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXevq-0002Gn-O8
	for grub-devel@gnu.org; Wed, 20 Jan 2010 13:05:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXevl-0002Fc-Gb
	for grub-devel@gnu.org; Wed, 20 Jan 2010 13:05:29 -0500
Received: from [199.232.76.173] (port=46755 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXevl-0002FZ-BC
	for grub-devel@gnu.org; Wed, 20 Jan 2010 13:05:25 -0500
Received: from mx20.gnu.org ([199.232.41.8]:10135)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <joey+lists@kidfixit.com>)
	id 1NXevj-0000hn-VR
	for grub-devel@gnu.org; Wed, 20 Jan 2010 13:05:24 -0500
Received: from fed1rmmtao101.cox.net ([68.230.241.45])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1NXevH-0004Zf-T8
	for grub-devel@gnu.org; Wed, 20 Jan 2010 13:04:56 -0500
Received: from fed1rmimpo03.cox.net ([70.169.32.75]) by fed1rmmtao101.cox.net
	(InterMail vM.8.00.01.00 201-2244-105-20090324) with ESMTP
	id <20100120180453.ZSIS4995.fed1rmmtao101.cox.net@fed1rmimpo03.cox.net>;
	Wed, 20 Jan 2010 13:04:53 -0500
Received: from mail.phx1.kidfixit.com ([68.110.127.170])
	by fed1rmimpo03.cox.net with bizsmtp
	id Xu4r1d00C3gixDg04u4sl6; Wed, 20 Jan 2010 13:04:52 -0500
X-VR-Score: -80.00
X-Authority-Analysis: v=1.1 cv=tFsbg6ins7CCNpnljIJNduQMDmn6okYQ4EWCOqLKcEg=
	c=1 sm=1 a=lhwuyfxdlfwA:10 a=wuBMPUXIKj/V06tqseGGQw==:17
	a=2gE2PFwcAAAA:8
	a=wxtmbciIaJuGdxacfmgA:9 a=6IK3W7ebOnIiMQMrus8A:7
	a=v3iSIb-pdAImlTI_boV-oEjh5m0A:4 a=wuBMPUXIKj/V06tqseGGQw==:117
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id E7CE9808C421;
	Wed, 20 Jan 2010 17:44:04 +0000 (UTC)
References: <9002.89135.qm@web88201.mail.re2.yahoo.com>
Message-ID: <cone.1264009444.792129.22847.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Wed, 20 Jan 2010 10:44:04 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="ISO-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by mx20.gnu.org: Solaris 10 (beta)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: tibor.lapohos@rogers.com
Subject: Re: Embedding area too small... (GRUB2 on software RAID1)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 20 Jan 2010 18:05:31 -0000

Lapohos Tibor writes:

>> ... and I got a warning and an error message: 
>> "Embedding area is too small for
>> core.img." and ...
> 
> It rather reads: "Your embedding area is unusually small.  core.img won't fit in it."
> 

I found the error message accurate, but ultimately unhelpful when I got it.
I had to read the grub-setup source code to understand what the heck this 
really means.

The "embedding area" is the space between your MBR and your first 
partition. Loading up grub-mkimage with raid support or other goodies will 
make core.img too big to fit in this space (on a typical disk 
partitioned with just about any tool). So I rebuilt my disks with the first 
partition offset a few MiBs from the beginning of the disk.

example:
parted -s /dev/sda mkpart primary 5m 50%
parted -s /dev/sda mkpart primary 50% 100%

Another solution is to label your disks with GPT (with a hybrid MBR). Your 
embedding space should then be a real GPT partition with a GRUB type.
http://grub.enbug.org/BIOS_Boot_Partition


