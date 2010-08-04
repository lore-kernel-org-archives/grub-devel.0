Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OgSZC-0001Yo-6S
	for mharc-grub-devel@gnu.org; Tue, 03 Aug 2010 21:14:46 -0400
Received: from [140.186.70.92] (port=45866 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OgSZ8-0001Y4-Fc
	for grub-devel@gnu.org; Tue, 03 Aug 2010 21:14:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OgSZ7-00014z-2g
	for grub-devel@gnu.org; Tue, 03 Aug 2010 21:14:42 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:48077)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OgSZ6-00014d-T5
	for grub-devel@gnu.org; Tue, 03 Aug 2010 21:14:41 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o741EagJ011364
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 4 Aug 2010 01:14:38 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o73LIH32023956 for <grub-devel@gnu.org>; Wed, 4 Aug 2010 01:14:33 GMT
Received: from abhmt018.oracle.com by acsmt354.oracle.com
	with ESMTP id 463548771280884420; Tue, 03 Aug 2010 18:13:40 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 03 Aug 2010 18:13:40 -0700
Date: Tue, 3 Aug 2010 18:12:26 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTinCwuAmsGeMfCdXMpvHWiwPhXT_wWn=NsbRZNfU@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1008031807210.101859@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
	<F95A8E8E-1C4B-48FF-9FE7-0D7783DFB5EA@oracle.com>
	<AANLkTimOWWxMjBXTtu9bY3C-q0V8xh4oefHJW52mz=uy@mail.gmail.com>
	<alpine.GSO.2.00.1007301401360.101472@oretfbsg.ybpny>
	<AANLkTinCwuAmsGeMfCdXMpvHWiwPhXT_wWn=NsbRZNfU@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt354.oracle.com [141.146.40.154]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090209.4C58BEFC.00FD:SCFMA4539814,ss=1,fgs=0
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
X-List-Received-Date: Wed, 04 Aug 2010 01:14:44 -0000

Hi,

Quoting Robert Millan, who wrote the following on Sat, 31 Jul 2010:

> 2010/7/30, Seth Goldberg <seth.goldberg@oracle.com>:
>>
>>   You need to ensure that the deivce given isn't degraded.  It's certainly
>> possible to boot with a mirrored root with one device degraded.  If you
>> choose
>> that device for grub-setup, you may fail to write to it or you may succeed,
>> but something else may prevent it from being accessible on boot.
>
> I don't think this is the appropiate place for this kind of sanity check. 
> Keep in mind "grub-probe -t device" has many purposes, and for some of them 
> (e.g. determining the partmap) the ZFS status is irrelevant.

   Hmm.  I do see your point here, but then I'd ask how you plan to handle 
ensuring that all disks in a mirror are properly updated with boot/core. 
I think the proper thing would be either to have grub-probe output a set of 
devices, onto which grub-setup would iterate and install boot/core, or 
implement an abstraction that allows that to happen behind the scenes.  How 
does this work for lvm or other raids?

>
> Another codepath (e.g. "grub-probe -t fs") includes this kind of functionality;
> it verifies that the requested file will later be readable by GRUB (and IIRC
> compares the result).  I think this kind of verification would be
> suitable there,
> but then, maybe the notion that GRUB can correctly read the file (regardless
> on array degradation) is enough.

   That may be true, because the zfs code in GRUB already recognizes the state 
of a mirrored device in a root pool (and refuses to read from it if it's 
marked degraded).

>
> As for grub-setup, I haven't studied this use case, as I don't currently plan on
> implementing it myself, at least not yet (I'm happy with filesystem-agnostic
> grub-setup for now).

   As it is today, for Legacy GRUB, we handle this by explicitly iterating on 
the set of devices in a mirror.  If a device in a mirror is replaced, a script 
is executed that causes grub to be installed (via the Solaris installgrub 
command) on the newly-added device.

   The question is: should GRUB2's installation be implicit or explicit for 
all members of a mirrored root pool when grub-setup is invoked.

  --S

