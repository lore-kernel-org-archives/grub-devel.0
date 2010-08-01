Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OfhYm-0002OG-JA
	for mharc-grub-devel@gnu.org; Sun, 01 Aug 2010 19:03:12 -0400
Received: from [140.186.70.92] (port=53406 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OfhYj-0002Md-Mr
	for grub-devel@gnu.org; Sun, 01 Aug 2010 19:03:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OfhYi-0008HU-AU
	for grub-devel@gnu.org; Sun, 01 Aug 2010 19:03:09 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:40827)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OfhYi-0008Ge-5B
	for grub-devel@gnu.org; Sun, 01 Aug 2010 19:03:08 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o71N33I4013108
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sun, 1 Aug 2010 23:03:05 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o71LLT4Y008964 for <grub-devel@gnu.org>; Sun, 1 Aug 2010 23:03:03 GMT
Received: from abhmt012.oracle.com by acsmt354.oracle.com
	with ESMTP id 456165911280703667; Sun, 01 Aug 2010 16:01:07 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 01 Aug 2010 16:01:06 -0700
Date: Sun, 1 Aug 2010 15:59:55 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTineFX69Zp68Fp5AK9gJxSh3W3HVbTO_fkBLMfk=@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1008011559440.101472@oretfbsg.ybpny>
References: <AANLkTineFX69Zp68Fp5AK9gJxSh3W3HVbTO_fkBLMfk=@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt353.oracle.com [141.146.40.153]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090207.4C55FD27.0133:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: system-installed libzfs.h and libnvpair.h (Re: [PATCH] Enable 
 `grub-probe -t device' resolution on ZFS)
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
X-List-Received-Date: Sun, 01 Aug 2010 23:03:11 -0000

Hi.

  Ok, thanks -- I'll take a look at that bug.

  --S

Quoting Robert Millan, who wrote the following on Sun, 1 Aug 2010:

> 2010/7/30, Robert Millan <rmh@gnu.org>:
>> Unfortunately there are availability problems with libzfs.h and libnvpair.h.
>>  On
>> FreeBSD they're not installed system-wide.  On OpenSolaris I can't see them
>> installed either (although in this one I'm probably missing something).
>
> I figured what's going on.  Original headers depend on a few
> OpenSolaris-specific definitions.  It's mostly trivial stuff, but FreeBSD
> developers opted for wrapping those headers around compatibility
> glue instead of patching them, and as a result these headers aren't
> usable outside their compatibility build environment.
>
> I sent a report for <sys/nvpair.h> to OpenSolaris BTS:
> https://defect.opensolaris.org/bz/show_bug.cgi?id=16697#c0
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

