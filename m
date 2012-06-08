Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sd4ir-0008Qp-9q
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 15:19:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35925)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Sd4io-0008QN-PB
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:19:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Sd4in-0006pe-4z
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:19:46 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:45019)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Sd4im-0006pD-Ut
	for grub-devel@gnu.org; Fri, 08 Jun 2012 15:19:45 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by acsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q58JJfUE006050
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 8 Jun 2012 19:19:41 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q58JJe2h007673
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 8 Jun 2012 19:19:41 GMT
Received: from abhmt107.oracle.com (abhmt107.oracle.com [141.146.116.59])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q58JJeIf017381
	for <grub-devel@gnu.org>; Fri, 8 Jun 2012 14:19:40 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 08 Jun 2012 12:19:40 -0700
Date: Fri, 8 Jun 2012 12:17:15 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-efi with latest mac mini
In-Reply-To: <CB536B6B-400A-4582-92C5-893C9483A696@colorremedies.com>
Message-ID: <alpine.GSO.2.00.1206081216580.2466@oretfbsg>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
	<2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
	<4FD24966.4030202@gmail.com>
	<alpine.GSO.2.00.1206081156590.2466@oretfbsg>
	<CB536B6B-400A-4582-92C5-893C9483A696@colorremedies.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Fri, 08 Jun 2012 19:19:48 -0000



Quoting Chris Murphy, who wrote the following on Fri, 8 Jun 2012:

>
> On Jun 8, 2012, at 12:57 PM, Seth Goldberg wrote:
>
>>
>>> You mix again 2 things: you can boot in BIOS mode (CSM) on pure GPT as
>>> well. Windows is an exception since Microsoft pretends that possible is
>>> impossible.
>>
>>  Unless you have a stupid BIOS that doesn't boot from the disk if your DOS partition table has no entries (i.e. the GPT PMBR) marked active.
>
> If the MBR contains two entries, and the PMBR is the entry with active flag set, Apple's CSM will not activate.
>
> Only MBR entries 2, 3 or 4 can be activated to cause the CSM to activate.

   That makes sense, since setting the PMBR as active is a violation of the 
UEFI spec.

  --S

