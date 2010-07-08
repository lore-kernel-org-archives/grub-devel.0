Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWgeq-0000gt-52
	for mharc-grub-devel@gnu.org; Wed, 07 Jul 2010 22:16:12 -0400
Received: from [140.186.70.92] (port=57692 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWgeo-0000go-4G
	for grub-devel@gnu.org; Wed, 07 Jul 2010 22:16:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OWgem-0004Iq-Px
	for grub-devel@gnu.org; Wed, 07 Jul 2010 22:16:09 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:34367)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OWgem-0004IL-L7
	for grub-devel@gnu.org; Wed, 07 Jul 2010 22:16:08 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o682G2LD025636
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 8 Jul 2010 02:16:04 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o67NH6gt015352 for <grub-devel@gnu.org>; Thu, 8 Jul 2010 02:16:01 GMT
Received: from abhmt012.oracle.com by acsmt354.oracle.com
	with ESMTP id 407934291278555264; Wed, 07 Jul 2010 19:14:24 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 07 Jul 2010 19:14:24 -0700
Date: Wed, 7 Jul 2010 19:13:41 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <935120.6961.qm@web57411.mail.re1.yahoo.com>
Message-ID: <alpine.GSO.2.00.1007071912510.780600@oretfbsg.ybpny>
References: <935120.6961.qm@web57411.mail.re1.yahoo.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt353.oracle.com [141.146.40.153]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090206.4C3534E1.00FE:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-emu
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
X-List-Received-Date: Thu, 08 Jul 2010 02:16:11 -0000


  grub-emu is a separate "platform", so you'll need to reconfigure GRUB2 with 
the --with-platform=emu switch (if you do work on multiple platforms, just 
build each in a separate directory by invoking configure from that build 
directory.

  --S

Quoting Jason Butler, who wrote the following on Wed, 7 Jul 2010:

> I am trying to get to get grub-emu working so I can do wome work on the gfxmenu. I have built and installed the grub 1.98 tar ball but I still don't have a grub-emu application. Where do I get it from?
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

