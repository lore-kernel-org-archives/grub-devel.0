Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TxjBK-00006u-Ea
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2013 14:06:50 -0500
Received: from eggs.gnu.org ([208.118.235.92]:52791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1TxjBI-00006i-48
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:06:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1TxjBG-00017l-3w
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:06:48 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:25417)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1TxjBF-00016d-U9
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:06:46 -0500
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by aserp1040.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id r0MJ6hWM014208
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 19:06:44 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by ucsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r0MJ6gGC014012
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 19:06:43 GMT
Received: from abhmt120.oracle.com (abhmt120.oracle.com [141.146.116.72])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	r0MJ6g8g001961
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 13:06:42 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 22 Jan 2013 11:06:42 -0800
Date: Tue, 22 Jan 2013 11:04:19 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Support Openfirmware disks with non-512B sectors
In-Reply-To: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
Message-ID: <alpine.GSO.2.00.1301221103580.5355@oretfbsg>
References: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Jan 2013 19:06:49 -0000

Hi,

   Why is this limited to OpenFirmware only?  Can you generate a patch that 
supports 4KN disks on ALL platforms?

  Thanks,
  --S

Quoting Paulo Flabiano Smorigo/Brazil/IBM, who wrote the following on Tue,...:

> Hi all,
>
> This patch adds non-512B sectors disks support for Openfirmware (ieee1275).
>
> -- 
> Paulo Flabiano Smorigo
> Software Engineer
> Linux Technology Center - IBM Systems & Technology Group

