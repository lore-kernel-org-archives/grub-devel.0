Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oewls-00052i-6G
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 17:05:36 -0400
Received: from [140.186.70.92] (port=42514 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oewlo-00050L-Ur
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:05:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Oewlk-0005wQ-Ed
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:05:32 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:41888)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1Oewlk-0005wJ-7R
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:05:28 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6UL5Pei007368
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 21:05:26 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6UFCKxr026164
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 21:05:22 GMT
Received: from abhmt010.oracle.com by acsmt353.oracle.com
	with ESMTP id 453923361280523827; Fri, 30 Jul 2010 14:03:47 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 30 Jul 2010 14:03:45 -0700
Date: Fri, 30 Jul 2010 14:02:38 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTimOWWxMjBXTtu9bY3C-q0V8xh4oefHJW52mz=uy@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1007301401360.101472@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
	<F95A8E8E-1C4B-48FF-9FE7-0D7783DFB5EA@oracle.com>
	<AANLkTimOWWxMjBXTtu9bY3C-q0V8xh4oefHJW52mz=uy@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt354.oracle.com [141.146.40.154]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090209.4C533E94.025D:SCFMA4539814,ss=1,fgs=0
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
X-List-Received-Date: Fri, 30 Jul 2010 21:05:34 -0000


  You need to ensure that the deivce given isn't degraded.  It's certainly 
possible to boot with a mirrored root with one device degraded.  If you choose 
that device for grub-setup, you may fail to write to it or you may succeed, 
but something else may prevent it from being accessible on boot.

  --S

Quoting Robert Millan, who wrote the following on Fri, 30 Jul 2010:

> 2010/7/30, Seth Goldberg <seth.goldberg@oracle.com>:
>> Don't forget to check the state of the device also.
>
> Can you be more specific?  I notice a "state" integer variable associated
> with the pool (none associated with the device), which has a zero-value in
> my case (I assume this indicates no error).
>
> What kind of errors can it indicate?  Should we care even?  Keep in mind
> this routine is, given a pool that is known to be mounted, merely determining
> its underlying devices, not asserting anything about its well-being.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

