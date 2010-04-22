Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O530h-00061L-J0
	for mharc-grub-devel@gnu.org; Thu, 22 Apr 2010 16:28:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O530f-0005vz-1U
	for grub-devel@gnu.org; Thu, 22 Apr 2010 16:28:29 -0400
Received: from [140.186.70.92] (port=41490 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O530d-0005ss-JL
	for grub-devel@gnu.org; Thu, 22 Apr 2010 16:28:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O530c-0002J0-2P
	for grub-devel@gnu.org; Thu, 22 Apr 2010 16:28:27 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:26097)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O530b-0002If-S7
	for grub-devel@gnu.org; Thu, 22 Apr 2010 16:28:26 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o3MKSJZb007214
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 22 Apr 2010 20:28:20 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o3M91Bub027136
	for <grub-devel@gnu.org>; Thu, 22 Apr 2010 20:28:16 GMT
Received: from abhmt018.oracle.com by acsmt354.oracle.com
	with ESMTP id 182322491271968086; Thu, 22 Apr 2010 13:28:06 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 22 Apr 2010 13:28:06 -0700
Date: Thu, 22 Apr 2010 13:27:55 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <10646747054989@192.168.2.69>
Message-ID: <alpine.GSO.2.00.1004221325460.101348@oretfbsg.ybpny>
References: <4BCD962C.5010603@gmail.com> <10646747054989@192.168.2.69>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090201.4BD0B165.00B3:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: xorriso and EFI boot images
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
X-List-Received-Date: Thu, 22 Apr 2010 20:28:29 -0000



Quoting Thomas Schmitt, who wrote the following on Thu, 22 Apr 2010:

> Hi,
>
> the fresh development upload of xorriso-0.5.5
> with timestamp 2010.04.22.160615 implements the
> wish about --efi-boot :

  BTW, See Fedora's genisoimage for a good example of how they do it. (And this 
page that references mkisofs as the command (which they clearly changed to 
genisoimage)): 
http://fedoraproject.org/wiki/User:Pjones/BootableCDsForBIOSAndUEFI

  --S


