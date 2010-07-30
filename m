Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oewqz-00004z-1Y
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 17:10:53 -0400
Received: from [140.186.70.92] (port=42838 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oewqv-0008V0-QL
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:10:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@Oracle.com>) id 1Oewqu-0006cN-LW
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:10:49 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:58795)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@Oracle.com>) id 1Oewqu-0006br-GR
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:10:48 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6ULAieh015572
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 21:10:45 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6UJGm0J027057
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 21:10:42 GMT
Received: from abhmt006.oracle.com by acsmt354.oracle.com
	with ESMTP id 472282121280524172; Fri, 30 Jul 2010 14:09:32 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 30 Jul 2010 14:09:31 -0700
Date: Fri, 30 Jul 2010 14:08:24 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@Oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1007301407070.101472@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt355.oracle.com [141.146.40.155]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090209.4C533FD3.011F:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Fri, 30 Jul 2010 21:10:51 -0000

Hi,

   I saw your commit of these changes.  Why are you delivering a libzfs.h and 
libnvpair.h?  I think GRUB should be using the headers that are installed on 
the systems, otherwise you run the risk of linking against a library whose 
prototypes may not match their implementation (libnvpair is less of a 
concern, since those are unlikely to change).

  --S

Quoting Robert Millan, who wrote the following on Fri, 30 Jul 2010:

> 2010/7/29, Seth Goldberg <seth.goldberg@oracle.com>:
>>
>>   This code will not handle a mirrored root pool.  See the Solaris
>> implementation of vdev_get_physpaths() and zpool_get_config_physpath().
>
> Thanks for the pointer.  I avoid reading libzfs source, but looking at the dump
> from nvlist_print(), the problem seems obvious.  I'll adjust it to
> support a second
> layer.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

