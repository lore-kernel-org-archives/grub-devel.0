Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O4VPz-0004Vh-E7
	for mharc-grub-devel@gnu.org; Wed, 21 Apr 2010 04:36:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O4VPx-0004TD-Dq
	for grub-devel@gnu.org; Wed, 21 Apr 2010 04:36:21 -0400
Received: from [140.186.70.92] (port=43425 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O4VPs-0004NT-Jf
	for grub-devel@gnu.org; Wed, 21 Apr 2010 04:36:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O4VPm-0000Ww-Aj
	for grub-devel@gnu.org; Wed, 21 Apr 2010 04:36:16 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:41457)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O4VPm-0000W6-5W
	for grub-devel@gnu.org; Wed, 21 Apr 2010 04:36:10 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o3L8ZvgO022448
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 21 Apr 2010 08:35:59 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o3L8Ztd1025587
	for <grub-devel@gnu.org>; Wed, 21 Apr 2010 08:35:55 GMT
Received: from abhmt003.oracle.com by acsmt355.oracle.com
	with ESMTP id 194630831271838860; Wed, 21 Apr 2010 01:34:20 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 21 Apr 2010 01:34:20 -0700
Date: Wed, 21 Apr 2010 01:34:13 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <22824150.11271836407741.JavaMail.root@wombat>
Message-ID: <alpine.GSO.2.00.1004210132170.101348@oretfbsg.ybpny>
References: <22824150.11271836407741.JavaMail.root@wombat>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Auth-Type: Internal IP
X-Source-IP: rcsinet15.oracle.com [148.87.113.117]
X-CT-RefId: str=0001.0A090206.4BCEB8F2.00DD:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GRUB2 for UEFI crashes at startup when we got 8 gigabyte of
 memory
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 21 Apr 2010 08:36:21 -0000

Hi,

Quoting gburanov@gmail.com, who wrote the following on Wed, 21 Apr 2010:

> In Febryary I was testing GRUB for UEFI and noticed that it was simply crashing.
>
> See topic
> http://lists.gnu.org/archive/html/grub-devel/2010-02/msg00000.html
>
> At that time I blamed incorrect UEFI implementation on that computer (cause it worked fine on another one), but now I noticed that when I took off one memory stick, everything is working fine on that special computer!!!!
>
> So, it seems that GRUB2 is crashing on computers with  8 gb of memory (or more?)
>
> Is it known bug? Are there workarounds?

   Have you tried the latest GRUB2 from the Bazaar repository?  If it still 
fails there, and phcoder doesn't already have a fix for this in his newreloc 
branch, then I would consider it a bug.

  --S


