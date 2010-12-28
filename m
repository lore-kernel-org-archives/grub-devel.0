Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PXSqJ-0008Dn-9c
	for mharc-grub-devel@gnu.org; Tue, 28 Dec 2010 01:15:31 -0500
Received: from [140.186.70.92] (port=44266 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PXSqF-0008DU-UN
	for grub-devel@gnu.org; Tue, 28 Dec 2010 01:15:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PXSqE-0004pO-Sa
	for grub-devel@gnu.org; Tue, 28 Dec 2010 01:15:27 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:18581)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PXSqE-0004pJ-Jn
	for grub-devel@gnu.org; Tue, 28 Dec 2010 01:15:26 -0500
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oBS6FOS0023351
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 28 Dec 2010 06:15:25 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oBS6FLOe009904
	for <grub-devel@gnu.org>; Tue, 28 Dec 2010 06:15:22 GMT
Received: from abhmt014.oracle.com by acsmt353.oracle.com
	with ESMTP id 909810241293516866; Mon, 27 Dec 2010 22:14:26 -0800
Received: from rebs (/10.142.243.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 27 Dec 2010 22:14:26 -0800
Date: Mon, 27 Dec 2010 22:13:02 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <alpine.GSO.2.00.1012272022590.228356@oretfbsg>
Message-ID: <alpine.GSO.2.00.1012272212170.228356@oretfbsg>
References: <alpine.GSO.2.00.1012252254110.228356@oretfbsg>
	<alpine.GSO.2.00.1012272022590.228356@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: `"prefix" is not set` error message in early GRUB startup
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
X-List-Received-Date: Tue, 28 Dec 2010 06:15:29 -0000


> however there's a problem -- if gzio does exist on the tftp server and it's 
> loaded, when we hit gzio during the grub_load_modules() iteration, a fatal 
> error occurs (we should be able to detect this and just ignore the fact that 
> the module as already been loaded).

   Sorry -- this is wrong.  If gzio is before normal on the mkimage command 
line, grub_dl_load()'s call of grub_dl_get() will return it and it will NOT be 
retrieved from the $prefix dir.

  --S

