Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLjTr-0001JD-J8
	for mharc-grub-devel@gnu.org; Mon, 07 Jun 2010 17:03:35 -0400
Received: from [140.186.70.92] (port=51478 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLjTp-0001IO-IC
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:03:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OLjTo-00007v-AT
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:03:33 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:61594)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OLjTo-00007d-5W
	for grub-devel@gnu.org; Mon, 07 Jun 2010 17:03:32 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o57L3Qow023602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 7 Jun 2010 21:03:27 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o57J7xWS020011 for <grub-devel@gnu.org>; Mon, 7 Jun 2010 21:03:26 GMT
Received: from abhmt001.oracle.com by acsmt355.oracle.com
	with ESMTP id 327957511275944562; Mon, 07 Jun 2010 14:02:42 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 07 Jun 2010 14:02:41 -0700
Date: Mon, 7 Jun 2010 14:02:35 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100607201830.GA6761@riva.ucam.org>
Message-ID: <alpine.GSO.2.00.1006071357380.640793@oretfbsg.ybpny>
References: <20100607165842.GL21862@riva.ucam.org>
	<20100607201830.GA6761@riva.ucam.org>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Auth-Type: Internal IP
X-Source-IP: rcsinet15.oracle.com [148.87.113.117]
X-CT-RefId: str=0001.0A090207.4C0D5EA0.002C:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] (pxe:server_ip:gateway_ip) parsing wrong?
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
X-List-Received-Date: Mon, 07 Jun 2010 21:03:34 -0000



Quoting Colin Watson, who wrote the following on Mon, 7 Jun 2010:

> Oh, and speaking of PXE support, what's the point of the pxe_unload
> command?  As near as I can tell, it seems to be the equivalent of 'rmmod
> pxe'.  Is there some reason one might want to run this if pxe were built
> into the core image, or is it cruft that we should remove?

  Yea that is a bit weird -- I could understand if pxe_unload called the 
PXE terminate API to free all resources and end the PXE firmware session, but 
the way it is now it seems a bit useless.

  --S

