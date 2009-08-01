Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXGAg-0004Al-QR
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 11:06:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXGAe-0004AM-MD
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:06:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXGAa-0004AA-Ti
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:06:52 -0400
Received: from [199.232.76.173] (port=53905 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXGAa-0004A7-QU
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:06:48 -0400
Received: from mailout03.t-online.de ([194.25.134.81]:43954)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1MXGAa-0007EA-9V
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:06:48 -0400
Received: from fwd10.aul.t-online.de by mailout03.t-online.de with smtp 
	id 1MXGAY-0001gY-03; Sat, 01 Aug 2009 17:06:46 +0200
Received: from [10.3.2.2]
	(VgfHcOZL8hM7MVowoVtVM1aX6EluFru3xHx47PtmJlvdG+zDynhube8oVg-hh3uQx4@[217.235.203.98])
	by fwd10.aul.t-online.de
	with esmtp id 1MXGAR-0TtvjU0; Sat, 1 Aug 2009 17:06:39 +0200
Message-ID: <4A745A06.4010604@t-online.de>
Date: Sat, 01 Aug 2009 17:06:46 +0200
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.21) Gecko/20090403 SeaMonkey/1.1.16
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090731144632.GA14036@thorin> <4A7337AE.5020505@t-online.de>
	<20090801142523.GB22989@thorin>
In-Reply-To: <20090801142523.GB22989@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: VgfHcOZL8hM7MVowoVtVM1aX6EluFru3xHx47PtmJlvdG+zDynhube8oVg-hh3uQx4
X-TOI-MSGID: e57b508f-8841-4097-b925-9ba1bbb608f3
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-pe2elf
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
X-List-Received-Date: Sat, 01 Aug 2009 15:06:53 -0000

Robert Millan wrote:
> On Fri, Jul 31, 2009 at 08:27:58PM +0200, Christian Franke wrote:
>   
>>> First of all, I'm worried that we have discussions to decide things and they
>>> are later forgotten or ignored.  Bean, please can you provide some explanation
>>> on what happened?
>>>
>>> Also, I think this commit should be reverted (at least the part that adds
>>> grub-pe2elf).  
>>>       
>> I would regret this. Then you could also revert all my Cygwin related  
>> additions (some also included in Bean's r1726) because these no longer  
>> make much sense unless someone fixes BFD or maintains a ELF toolchain  
>> for Cygwin.
>>     
>
> But we supported Cygwin before grub-pe2elf.  What has changed?
>
>   

Since ~r1584, util/grub-* could be build and run on Cygwin. Commit r1726 
added support to build kernel and modules on Cygwin.

-- 
Regards,
Christian Franke



