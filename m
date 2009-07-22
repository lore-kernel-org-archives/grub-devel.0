Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTgkr-0005Vf-D7
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 14:41:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTgkq-0005U2-1o
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:41:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTgkk-0005Pc-CD
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:41:27 -0400
Received: from [199.232.76.173] (port=34435 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTgkj-0005P8-W1
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:41:22 -0400
Received: from mx2.redhat.com ([66.187.237.31]:49666)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <edward@redhat.com>) id 1MTgkj-0001nF-EZ
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:41:21 -0400
Received: from int-mx2.corp.redhat.com (int-mx2.corp.redhat.com [172.16.27.26])
	by mx2.redhat.com (8.13.8/8.13.8) with ESMTP id n6MIfK53028519
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 14:41:20 -0400
Received: from ns3.rdu.redhat.com (ns3.rdu.redhat.com [10.11.255.199])
	by int-mx2.corp.redhat.com (8.13.1/8.13.1) with ESMTP id n6MIfK7b026711
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 14:41:20 -0400
Received: from zeta.englab.brq.redhat.com (dhcp-lab-198.englab.brq.redhat.com
	[10.34.33.198])
	by ns3.rdu.redhat.com (8.13.8/8.13.8) with ESMTP id n6MIfI7A032738
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 14:41:19 -0400
Message-ID: <4A675D2F.3080707@redhat.com>
Date: Wed, 22 Jul 2009 20:40:47 +0200
From: Edward Shishkin <edward@redhat.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090320)
MIME-Version: 1.0
CC: The development of GRUB 2 <grub-devel@gnu.org>
References: <4A674145.9040200@redhat.com> <1248282253.3517.28.camel@fz.local>
	<d7ead6de0907221012h6909ba16u6fa301da142028fe@mail.gmail.com>
In-Reply-To: <d7ead6de0907221012h6909ba16u6fa301da142028fe@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.58 on 172.16.27.26
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-0.97/btrfs: the files fsys_btrfs.c, btrfs.h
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
X-List-Received-Date: Wed, 22 Jul 2009 18:41:28 -0000

Vladimir 'phcoder' Serbinenko wrote:
> On Wed, Jul 22, 2009 at 7:04 PM, Felix Zielcke<fzielcke@z-51.de> wrote:
>   
>> Am Mittwoch, den 22.07.2009, 18:41 +0200 schrieb Edward Shishkin:
>>
>> Hi Edward,
>>
>>     

Hello.

>>> (CC linux-btrfs mailing list)
>>>       
>> Uhm there is no CC?
>> I'm unsure now if I should CC it or not.
>>     
> Edward had a problem sending to our list because grub-devel is
> subscriber-only list. Let's CC linux-btrfs
>   
>> Anyway, nice to see that you work on btrfs for grub.
>> But grub-legacy is totally dead now, it would be better if you would put
>> your efforts into grub2.
>>     

Mm.. I am not an individual contributor.
I work for RHEL and Fedora, which is on grub-0.97 for now..

> I would be happy to assist with this. I already have such experience
> porting zfs from grub-solaris to grub2
>   

It would be fine..

Thanks,
Edward.



