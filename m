Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O31ZF-0002OO-QF
	for mharc-grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O31ZA-0002OH-6S
	for grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:44 -0400
Received: from [140.186.70.92] (port=37798 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O31Z8-0002O9-LG
	for grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O31Z7-0000LW-6q
	for grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:42 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:64885)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O31Z7-0000Kw-1n
	for grub-devel@gnu.org; Sat, 17 Apr 2010 02:31:41 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o3H6VZxL002943
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 17 Apr 2010 06:31:37 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o3H6LsNF007893
	for <grub-devel@gnu.org>; Sat, 17 Apr 2010 06:31:35 GMT
Received: from abhmt007.oracle.com by acsmt354.oracle.com
	with ESMTP id 184058501271485895; Fri, 16 Apr 2010 23:31:35 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 16 Apr 2010 23:31:34 -0700
Date: Fri, 16 Apr 2010 23:31:31 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1271482788.16191.4.camel@simon-laptop>
Message-ID: <alpine.GSO.2.00.1004162328480.101348@oretfbsg.ybpny>
References: <1271482788.16191.4.camel@simon-laptop>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Auth-Type: Internal IP
X-Source-IP: rcsinet15.oracle.com [148.87.113.117]
X-CT-RefId: str=0001.0A090201.4BC955C9.0193:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub overview/tutorial available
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
X-List-Received-Date: Sat, 17 Apr 2010 06:31:46 -0000



Quoting Simon Kitching, who wrote the following on Sat, 17 Apr 2010:

> Hi All,
>
> Just FYI, I've written up what I've learned about Grub during the last
> few weeks and put it up here:
>
> http://people.apache.org/~skitching/MineOfInformation/linux/Booting_Linux_on_x86_with_Grub2.html
>

  This is excellent -- thanks for writing this up.  One difference with the 
current code, though.  The partition naming has been changed from (hdX,Y) to 
(hdX,<partitiontype>Y[,...]) (i.e. (hd0,msdos1) for the first partition 
specified by the "dos" partition table on the first disk; 
(hd0,msdos1,sunpc1) means slice 0 on the Solaris partition defined by the 
first "dos" partition on the first drive).

  Thanks,
   --S


