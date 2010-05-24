Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGamZ-0003ea-KU
	for mharc-grub-devel@gnu.org; Mon, 24 May 2010 12:45:40 -0400
Received: from [140.186.70.92] (port=52781 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGamV-0003bm-C9
	for grub-devel@gnu.org; Mon, 24 May 2010 12:45:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1OGamT-0004pe-2Q
	for grub-devel@gnu.org; Mon, 24 May 2010 12:45:35 -0400
Received: from babylon.hostgo.com ([65.19.169.34]:57612)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1OGamS-0004p0-Ty
	for grub-devel@gnu.org; Mon, 24 May 2010 12:45:33 -0400
Received: from 71-10-224-192.dhcp.oxfr.ma.charter.com ([71.10.224.192]
	helo=[192.168.1.102])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1OGamM-0002EE-8J; Mon, 24 May 2010 12:45:26 -0400
Message-ID: <4BFAAD24.2090102@isaac.cedarswampstudios.org>
Date: Mon, 24 May 2010 12:45:24 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100330 Shredder/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>	<4BF5CB75.20101@gmail.com>	<AANLkTinAUJcvAdvzZQNpvRAVDUkEf_PMyZe3EGFVqeyH@mail.gmail.com>	<4BF5D564.6090701@gmail.com>
	<cone.1274676537.299695.12334.1000@toolshiner.phx1.kidfixit.com>
In-Reply-To: <cone.1274676537.299695.12334.1000@toolshiner.phx1.kidfixit.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - babylon.hostgo.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - isaac.cedarswampstudios.org
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: update-grub & Xen boot stanza generation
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
X-List-Received-Date: Mon, 24 May 2010 16:45:37 -0000

On 05/24/10 00:48, Joey Korkames wrote:
>>>  This is aready worked on but the problem is that it generates too much
>>> entries. If you have 5 different versions of hypervisor and 10
>>> different
>>> kernels you have 100 entries.
>>>
>>>
>>> What if I add a max_entries option. Say, don't generate more than 4
>>> stanzas total. Although I suppose then I need to go through and pick
>>> the most recent kernel and hypervisor versions.
>>>
>> It feels like a kludgy solution

It seems like the non-kludgy setup (while avoiding quadratic menu sizes) 
would be one in which, in one menu you pick which Xen hypervisor, and in 
the next menu you pick which Xen kernel. Is that feasible to implement? 
useful?

-Isaac

