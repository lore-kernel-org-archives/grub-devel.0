Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeXvr-0000j8-U6
	for mharc-grub-devel@gnu.org; Thu, 29 Jul 2010 14:34:15 -0400
Received: from [140.186.70.92] (port=40123 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeXvk-0000ig-2h
	for grub-devel@gnu.org; Thu, 29 Jul 2010 14:34:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OeXve-0007n8-7l
	for grub-devel@gnu.org; Thu, 29 Jul 2010 14:34:07 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:32594)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OeXve-0007md-1w
	for grub-devel@gnu.org; Thu, 29 Jul 2010 14:34:02 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6TIXtx8032450
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 29 Jul 2010 18:33:57 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6TGVD1r004473; Thu, 29 Jul 2010 18:33:55 GMT
Received: from abhmt009.oracle.com by acsmt355.oracle.com
	with ESMTP id 449708301280428428; Thu, 29 Jul 2010 11:33:48 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 29 Jul 2010 11:33:47 -0700
Date: Thu, 29 Jul 2010 11:32:41 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt353.oracle.com [141.146.40.153]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090206.4C51C993.0190:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: phcoder@gmail.com, seth.goldberg@oracle.com, tuco.xyz@gmail.com
Subject: Re: [PATCH] Enable `grub-probe -t device' resolution on ZFS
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
X-List-Received-Date: Thu, 29 Jul 2010 18:34:14 -0000


  This code will not handle a mirrored root pool.  See the Solaris 
implementation of vdev_get_physpaths() and zpool_get_config_physpath().

  --S

Quoting Robert Millan, who wrote the following on Thu, 29 Jul 2010:

> Please test / comment / etc.
>

