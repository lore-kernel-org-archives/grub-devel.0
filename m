Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sd4Pg-0004iG-0u
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2012 15:00:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52178)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Sd4Pd-0004hU-4t
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:59:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Sd4Pb-000299-Lt
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:59:56 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:42873)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Sd4Pb-000291-F4
	for grub-devel@gnu.org; Fri, 08 Jun 2012 14:59:55 -0400
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by rcsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q58Ixp2s019965
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 8 Jun 2012 18:59:52 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by ucsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q58Ixo3t020122
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 8 Jun 2012 18:59:51 GMT
Received: from abhmt116.oracle.com (abhmt116.oracle.com [141.146.116.68])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q58Ixoam005381
	for <grub-devel@gnu.org>; Fri, 8 Jun 2012 13:59:50 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 08 Jun 2012 11:59:50 -0700
Date: Fri, 8 Jun 2012 11:57:25 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-efi with latest mac mini
In-Reply-To: <4FD24966.4030202@gmail.com>
Message-ID: <alpine.GSO.2.00.1206081156590.2466@oretfbsg>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA4F37@NL0230MBX08N1.DIR.slb.com>
	<4FCC8675.5050905@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA70E5@NL0230MBX08N1.DIR.slb.com>
	<4FD21A3E.7040901@gmail.com>
	<654DF80AD31A344E93DBCC6280BD6DEF4ADA7276@NL0230MBX08N1.DIR.slb.com>
	<CAAgMG9zG+WHDHJnyVSh0Ov7E+ZGeP0zCGt1mjRPado2SkS7FEg@mail.gmail.com>
	<2B404D24-6760-4E33-A174-242BEF55C4F2@colorremedies.com>
	<4FD24966.4030202@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Fri, 08 Jun 2012 18:59:58 -0000


> You mix again 2 things: you can boot in BIOS mode (CSM) on pure GPT as
> well. Windows is an exception since Microsoft pretends that possible is
> impossible.

   Unless you have a stupid BIOS that doesn't boot from the disk if your DOS 
partition table has no entries (i.e. the GPT PMBR) marked active.

  --S

