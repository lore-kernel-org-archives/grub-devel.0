Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjGee-0001zm-Fu
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 14:03:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjGec-0001xd-Ry
	for grub-devel@gnu.org; Thu, 03 Sep 2009 14:03:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjGeY-0001wG-9d
	for grub-devel@gnu.org; Thu, 03 Sep 2009 14:03:26 -0400
Received: from [199.232.76.173] (port=46803 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjGeY-0001wD-7G
	for grub-devel@gnu.org; Thu, 03 Sep 2009 14:03:22 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:35334)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MjGeX-0006tb-GZ
	for grub-devel@gnu.org; Thu, 03 Sep 2009 14:03:21 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n83I37OC016006
	for <grub-devel@gnu.org>; Thu, 3 Sep 2009 11:03:19 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPE00E00PX3AM00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	03 Sep 2009 11:03:07 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPE00FMPQ57WV10@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 03 Sep 2009 11:03:07 -0700 (PDT)
Date: Thu, 03 Sep 2009 11:00:51 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20090903165523.GA2504@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909031059500.557336@oretfbsg.Jrfg.Fha.PBZ>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
	<d7ead6de0908231405i64962786s2a152605b3624ce@mail.gmail.com>
	<alpine.GSO.2.00.0909012156230.499846@oretfbsg.Jrfg.Fha.PBZ>
	<d7ead6de0909020207i45e725cch3a4a23b7e2f33575@mail.gmail.com>
	<alpine.GSO.2.00.0909021644080.499846@oretfbsg.Jrfg.Fha.PBZ>
	<20090903142423.GE6656@thorin>
	<alpine.GSO.2.00.0909030928470.557336@oretfbsg.Jrfg.Fha.PBZ>
	<20090903165523.GA2504@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Enable pager by default for the help command
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Sep 2009 18:03:27 -0000



Quoting Robert Millan, who wrote the following on Thu, 3 Sep 2009:

> On Thu, Sep 03, 2009 at 09:30:31AM -0700, Seth Goldberg wrote:
>>
>>
>> Quoting Robert Millan, who wrote the following on Thu, 3 Sep 2009:
>>
>>> On Wed, Sep 02, 2009 at 04:45:28PM -0700, Seth Goldberg wrote:
>>>> Hi,
>>>>
>>>>   I know I've been annoyed by this (as have many others I've talked to).
>>>> How about we enabling paging (set pager=1) automatically for the duration
>>>> of the help command, since it will inevitable scroll off of the screen
>>>> for console output devices with a limited number of lines?
>>>
>>> We can't do this, as it could make GRUB unexpectedly require manual
>>> assistance to boot in certain setups.
>>
>>   Really?  When is the help command executed as part of boot?  I'm not
>> asking for pager to be set to 1 by default-- ONLY during the execution of
>> the help command.
>
> Ah, sorry I overlooked this part.  Well, it wouldn't harm in help command,
> but I suppose other commands are in the same situation.  Hopefully we could
> find a more generic solution instead?

   I was just looking for low-hanging fruit :).  I think we should examine 
other cases as they arise.

>
>>   This is a big dissatisfier with pretty much everyone I've talked to
>> who's needed help.
>
> Believe me, I'm annoyed by this problem too.

   Is that an approval I hear to get it in to 1.97? ;) .

  --S


