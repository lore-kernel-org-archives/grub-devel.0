Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEwuw-00014g-QU
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 23:59:30 -0400
Received: from [140.186.70.92] (port=50957 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEwus-0000xm-7X
	for grub-devel@gnu.org; Wed, 19 May 2010 23:59:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OEwuq-0004u9-T8
	for grub-devel@gnu.org; Wed, 19 May 2010 23:59:26 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:48187)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OEwuq-0004ts-MH
	for grub-devel@gnu.org; Wed, 19 May 2010 23:59:24 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4K3xK4u006919
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 20 May 2010 03:59:21 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4K3iQg1001180
	for <grub-devel@gnu.org>; Thu, 20 May 2010 03:59:19 GMT
Received: from abhmt004.oracle.com by acsmt355.oracle.com
	with ESMTP id 283141141274327941; Wed, 19 May 2010 20:59:01 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 19 May 2010 20:59:01 -0700
Date: Wed, 19 May 2010 20:58:21 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: grub-devel@gnu.org
Message-ID: <alpine.GSO.2.00.1005192055440.102552@oretfbsg.ybpny>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090208.4BF4B399.017F:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: uppermem (again)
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
X-List-Received-Date: Thu, 20 May 2010 03:59:28 -0000

Hi,

  There was a discussion in Feb 2009 about uppermem.  I'd like to revive that 
discussion.  It's a valuable command, and we use it during testing to limit 
the amount of memory used to test low-memory conditions without having to 
remove physical memory, so let's add it to GRUB2.

  Thanks,
  --S

