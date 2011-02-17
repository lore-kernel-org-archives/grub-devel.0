Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PqA3h-0006gM-49
	for mharc-grub-devel@gnu.org; Thu, 17 Feb 2011 15:02:37 -0500
Received: from [140.186.70.92] (port=54522 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PqA3d-0006do-Pl
	for grub-devel@gnu.org; Thu, 17 Feb 2011 15:02:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PqA3c-0003Ax-PQ
	for grub-devel@gnu.org; Thu, 17 Feb 2011 15:02:33 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:50855)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PqA3c-0003Ac-Js
	for grub-devel@gnu.org; Thu, 17 Feb 2011 15:02:32 -0500
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	p1HK2SZF031098
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 17 Feb 2011 20:02:30 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	p1HJQkBK019230
	for <grub-devel@gnu.org>; Thu, 17 Feb 2011 20:02:28 GMT
Received: from abhmt001.oracle.com by acsmt355.oracle.com
	with ESMTP id 1015921461297972945; Thu, 17 Feb 2011 12:02:25 -0800
Received: from rebs (/10.142.243.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 17 Feb 2011 12:02:25 -0800
Date: Thu, 17 Feb 2011 12:02:22 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: grub-devel@gnu.org
Message-ID: <alpine.GSO.2.00.1102171200340.101611@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: acsmt353.oracle.com [141.146.40.153]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090205.4D5D7ED4.01F3:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 148.87.113.121
Subject: gfxpayload and the multiboot2 header
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 17 Feb 2011 20:02:35 -0000

Hi,

   It looks like currently, when a framebuffer tag exists in the multiboot2 
header of a mb2 kernel, that resolution is used even when gfxpayload has a 
different resolution.  I think gfxpayload set to a value other than auto 
should override the value of this tag, as it will give consumers of multiboot2 
kernels the ability to override the framebuffer mode.  What do yall think?

  --S

