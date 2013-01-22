Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TxjdV-0005HA-B5
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2013 14:35:57 -0500
Received: from eggs.gnu.org ([208.118.235.92]:59599)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TxjdN-0005Go-C1
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:35:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TxjdG-0000yi-WF
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:35:49 -0500
Received: from e8.ny.us.ibm.com ([32.97.182.138]:45708)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TxjdG-0000xi-MC
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:35:42 -0500
Received: from /spool/local
	by e8.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Tue, 22 Jan 2013 14:35:37 -0500
Received: from d01dlp02.pok.ibm.com (9.56.250.167)
	by e8.ny.us.ibm.com (192.168.1.108) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 22 Jan 2013 14:35:00 -0500
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by d01dlp02.pok.ibm.com (Postfix) with ESMTP id DF4AF6E8065
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 14:34:52 -0500 (EST)
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by d01relay02.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r0MJYrZa282106
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 14:34:53 -0500
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP
	id r0MJYhgB011255
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 12:34:43 -0700
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d03av01.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r0MJYg48011120
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 12:34:43 -0700
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 369D31601220; Tue, 22 Jan 2013 14:34:42 -0500 (EST)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.235.38]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Tue, 22 Jan 2013 14:34:42 -0500
Date: Tue, 22 Jan 2013 14:34:41 -0500
Message-ID: <20130122143441.Horde.CpQneZir309Q-unReu3TDCA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Support Openfirmware disks with non-512B sectors
References: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
	<alpine.GSO.2.00.1301221103580.5355@oretfbsg>
In-Reply-To: <alpine.GSO.2.00.1301221103580.5355@oretfbsg>
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
MIME-Version: 1.0
Content-Disposition: inline
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13012219-9360-0000-0000-00000F8DD71C
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.138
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
X-List-Received-Date: Tue, 22 Jan 2013 19:35:56 -0000

Hi,

You need a different approach for each platform. Afaik, grub already  
have support
for some platforms:

http://bzr.savannah.gnu.org/lh/grub/trunk/grub/revision/3325?start_revid=4682

Regards,

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group



Quoting Seth Goldberg <seth.goldberg@oracle.com>:

> Hi,
>
>   Why is this limited to OpenFirmware only?  Can you generate a  
> patch that supports 4KN disks on ALL platforms?
>
>  Thanks,
>  --S
>
> Quoting Paulo Flabiano Smorigo/Brazil/IBM, who wrote the following  
> on Tue,...:
>
>> Hi all,
>>
>> This patch adds non-512B sectors disks support for Openfirmware (ieee1275).
>>
>> -- 
>> Paulo Flabiano Smorigo
>> Software Engineer
>> Linux Technology Center - IBM Systems & Technology Group
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


