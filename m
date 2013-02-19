Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U7caf-0003dF-Mw
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2013 21:05:53 -0500
Received: from eggs.gnu.org ([208.118.235.92]:43690)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1U7cad-0003c1-9Z
	for grub-devel@gnu.org; Mon, 18 Feb 2013 21:05:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1U7cab-0000nM-7E
	for grub-devel@gnu.org; Mon, 18 Feb 2013 21:05:50 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:34901)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1U7cab-0000n4-0j
	for grub-devel@gnu.org; Mon, 18 Feb 2013 21:05:49 -0500
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id r1J25kYn029595
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 19 Feb 2013 02:05:47 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r1J25k4D027476
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 19 Feb 2013 02:05:46 GMT
Received: from abhmt116.oracle.com (abhmt116.oracle.com [141.146.116.68])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	r1J25kfM005158
	for <grub-devel@gnu.org>; Mon, 18 Feb 2013 20:05:46 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 18 Feb 2013 18:05:45 -0800
Date: Mon, 18 Feb 2013 18:04:52 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Support Openfirmware disks with non-512B sectors
In-Reply-To: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
Message-ID: <alpine.GSO.2.00.1301221104460.5355@oretfbsg>
References: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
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
X-List-Received-Date: Tue, 19 Feb 2013 02:05:52 -0000

Hi,

   Forgot to add: thanks for your work here :).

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

