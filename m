Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNgw6-0002Ms-1m
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 01:12:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNgw4-0002LX-KA
	for grub-devel@gnu.org; Thu, 24 Dec 2009 01:12:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNgvz-0002Ft-PB
	for grub-devel@gnu.org; Thu, 24 Dec 2009 01:12:32 -0500
Received: from [199.232.76.173] (port=38334 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNgvz-0002Fm-HR
	for grub-devel@gnu.org; Thu, 24 Dec 2009 01:12:27 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:47000)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NNgvy-0004cq-VV
	for grub-devel@gnu.org; Thu, 24 Dec 2009 01:12:27 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nBO6COif027371
	for <grub-devel@gnu.org>; Wed, 23 Dec 2009 22:12:25 -0800 (PST)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; CHARSET=US-ASCII; delsp=yes; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KV500E007LKT500@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Wed,
	23 Dec 2009 22:12:24 -0800 (PST)
Received: from [192.168.2.3]
	(pool-74-100-131-59.lsanca.fios.verizon.net [74.100.131.59])
	by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009)) with ESMTPSA id <0KV500MXQ7WNK030@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Wed, 23 Dec 2009 22:12:24 -0800 (PST)
Date: Wed, 23 Dec 2009 22:12:20 -0800
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B32FE07.6040208@gmail.com>
Sender: Seth.Goldberg@Sun.COM
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <929CBB02-290A-4657-9E4D-9C8AEF1217A1@sun.com>
X-Mailer: iPhone Mail (7D11)
References: <20091222170208.19290@gmx.net> <4B31095D.1030409@gmail.com>
	<20091223230542.287510@gmx.net> <4B32BC89.6090501@gmail.com>
	<alpine.GSO.2.00.0912231728530.12423@oretfbsg.Jrfg.Fha.PBZ>
	<4B32FE07.6040208@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: How to install grub on fakeraid (raid 0) which spans 2 TB?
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
X-List-Received-Date: Thu, 24 Dec 2009 06:12:32 -0000



On Dec 23, 2009, at 9:37 PM, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:

> Seth Goldberg wrote:
>
>> While the BIOS call supports 48-bit LBA, the MBR partition table is  
>> limited to 32-bit LBA addresses for partition dimensions.  If you  
>> partition the disk with a GPT partition table, those limitations  
>> are removed, but GPT-partitioned disks aren't supported by XP (at  
>> least).
>
> Excellent point, but doesn't that mean a BIOS that supports LBA  
> (which as been around for many years) will support 2^18 TB?  I think  
> my arithmetic is correct, but please correct me if I misunderstand.
>

   Assuming a 512-byte sector size, the total number of bytes is 2^9 *  
2^48 = 2^57 = 2^27 TB.

   --S

>  -- Bruce
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


