Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0NEu-0002FX-Ad
	for mharc-grub-devel@gnu.org; Fri, 09 Apr 2010 19:03:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0N5Z-0008Tg-Mu
	for grub-devel@gnu.org; Fri, 09 Apr 2010 18:54:13 -0400
Received: from [140.186.70.92] (port=60974 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0N5Y-0008TS-8q
	for grub-devel@gnu.org; Fri, 09 Apr 2010 18:54:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O0N5U-0000X0-J1
	for grub-devel@gnu.org; Fri, 09 Apr 2010 18:54:12 -0400
Received: from rcsinet12.oracle.com ([148.87.113.124]:39636)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O0N5U-0000Wb-E9
	for grub-devel@gnu.org; Fri, 09 Apr 2010 18:54:08 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet12.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o39Ms4vB018303
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 9 Apr 2010 22:54:05 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o39FfIQm022457 for <grub-devel@gnu.org>; Fri, 9 Apr 2010 22:54:03 GMT
Received: from abhmt009.oracle.com by acsmt355.oracle.com
	with ESMTP id 163007181270853632; Fri, 09 Apr 2010 15:53:52 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 09 Apr 2010 15:53:52 -0700
Date: Fri, 9 Apr 2010 15:53:04 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <105870202226489@192.168.2.69>
Message-ID: <alpine.GSO.2.00.1004091552240.164768@oretfbsg.ybpny>
References: <4BBF93C2.9010602@gmail.com> <105870202226489@192.168.2.69>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: acsmt354.oracle.com [141.146.40.154]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090203.4BBFB00C.0019:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Mailman-Approved-At: Fri, 09 Apr 2010 19:03:50 -0400
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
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
X-List-Received-Date: Fri, 09 Apr 2010 22:54:13 -0000



Quoting Thomas Schmitt, who wrote the following on Sat, 10 Apr 2010:

> Hi,
>
>> Now it's enough to replace grub-mkisofs with xorrisofs.
>
> What about operating systems other than GNU/Linux
> and FreeBSD ?

   I agree, selfishly :).  How about a configure-time test to check for and use 
xorriso if it's available, otherwise a fallback to mkisofs, which is much more 
ubiquitous.

  --S


