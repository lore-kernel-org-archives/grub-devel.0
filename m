Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OexON-0005Ob-7f
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2010 17:45:23 -0400
Received: from [140.186.70.92] (port=38795 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OexOJ-0005ON-LN
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:45:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OexOI-0003aM-EK
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:45:19 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:27828)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OexOI-0003aB-9J
	for grub-devel@gnu.org; Fri, 30 Jul 2010 17:45:18 -0400
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6ULjF2k007799
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 21:45:17 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6UJNZ5f009946
	for <grub-devel@gnu.org>; Fri, 30 Jul 2010 21:45:14 GMT
Received: from abhmt008.oracle.com by acsmt354.oracle.com
	with ESMTP id 472352591280526247; Fri, 30 Jul 2010 14:44:07 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 30 Jul 2010 14:44:06 -0700
Date: Fri, 30 Jul 2010 14:42:59 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTi=f3Knk4CcSXcqKT4RmFjKNVmQ4epraCzABFrMG@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1007301441520.101472@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
	<alpine.GSO.2.00.1007301407070.101472@oretfbsg.ybpny>
	<AANLkTi=f3Knk4CcSXcqKT4RmFjKNVmQ4epraCzABFrMG@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt355.oracle.com [141.146.40.155]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090204.4C5347EB.01FE:SCFMA4539814,ss=1,fgs=0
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
X-List-Received-Date: Fri, 30 Jul 2010 21:45:21 -0000



Quoting Robert Millan, who wrote the following on Fri, 30 Jul 2010:

> 2010/7/30, Seth Goldberg <seth.goldberg@oracle.com>:
>>    I saw your commit of these changes.  Why are you delivering a libzfs.h
>> and  libnvpair.h?
>> I think GRUB should be using the headers that are installed on
>> the systems [...]
>
> Unfortunately there are availability problems with libzfs.h and libnvpair.h.  On
> FreeBSD they're not installed system-wide.  On OpenSolaris I can't see them
> installed either (although in this one I'm probably missing something).

  Ah, ok.  As long as we try the system-installed libzfs.h first, I'm ok then.

On OpenSolaris, you'll need the system/headers package:

% ls -las /usr/include/libzfs.h
   49 -rw-r--r--   1 root     bin        24369 Jun  9 13:43 /usr/include/libzfs.h
% pkg search -l libzfs.h
INDEX      ACTION VALUE                PACKAGE
basename   file   usr/include/libzfs.h pkg:/system/header@0.5.11-0.143


>
> I'm all for switching to system-wide headers, and I completely agree with the
> benefits.  If the problem is FreeBSD-specific, I'll report it to
> FreeBSD developers
> and switch as soon as it is feasible.
>
> Note: part of <grub/util/libzfs.h> is GRUB-specific though (a
> declaration for global libzfs variable handle).

  Ok, no problem.

  Thanks,
  --S

