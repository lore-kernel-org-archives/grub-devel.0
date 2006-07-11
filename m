Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G0NwN-0006Pv-2k
	for mharc-grub-devel@gnu.org; Tue, 11 Jul 2006 15:30:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G0NwK-0006O0-Sd
	for grub-devel@gnu.org; Tue, 11 Jul 2006 15:30:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G0NwH-0006JK-Nc
	for grub-devel@gnu.org; Tue, 11 Jul 2006 15:30:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G0NwH-0006Iw-Ip
	for grub-devel@gnu.org; Tue, 11 Jul 2006 15:30:33 -0400
Received: from [66.109.95.20] (helo=mailgw06.flightsafety.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G0Nxe-00064z-Ds
	for grub-devel@gnu.org; Tue, 11 Jul 2006 15:31:59 -0400
Received: from mailgw06.flightsafety.com (localhost [127.0.0.1])
	by mailgw06.flightsafety.com (8.13.6/8.13.1) with ESMTP id
	k6BJPJ2h001338
	for <grub-devel@gnu.org>; Tue, 11 Jul 2006 15:25:20 -0400 (EDT)
Received: from ssdmx.ssd.fsi.com (internal-77-19.flightsafety.com
	[192.168.77.19])
	by mailgw06.flightsafety.com (8.13.6/8.13.1) with ESMTP id
	k6BJPIjB001334
	for <grub-devel@gnu.org>; Tue, 11 Jul 2006 15:25:19 -0400 (EDT)
Received: from [10.253.13.55] ([10.253.13.55]) by ssdmx.ssd.fsi.com with
	Microsoft SMTPSVC(6.0.3790.1830); Tue, 11 Jul 2006 14:30:04 -0500
Message-ID: <44B3FC3B.5070305@ssd.fsi.com>
Date: Tue, 11 Jul 2006 14:30:03 -0500
From: Ted Dennison <dennison@ssd.fsi.com>
User-Agent: Thunderbird 1.5.0.4 (Windows/20060516)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <44B3E9B8.8070608@ssd.fsi.com> <87ejws6kmi.fsf@xs4all.nl>
	<44B3F285.3060509@corest.com>
In-Reply-To: <44B3F285.3060509@corest.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-OriginalArrivalTime: 11 Jul 2006 19:30:04.0344 (UTC)
	FILETIME=[68DC4380:01C6A520]
Subject: Re: Finding the list of NIC names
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
X-List-Received-Date: Tue, 11 Jul 2006 19:30:37 -0000

Gerardo Richarte wrote:
> Marco Gerards wrote:
>   
>> Ted Dennison <dennison@ssd.fsi.com> writes:
>>   
>>     
>>> I tried looking through the sources too, but couldn't find anything
>>> enlightening. What am I missing?
>>>     
>>>       
>> GRUB 2 does not have networking support yet.  Better use GRUB Legacy.
>>     
Ah. That explains it.

> lots of strings describing the different supported netcards. However,
> your e1000 is not supported (although e100 is... are they compatible? I
> don't think so. If they are you'll need to hack the PCI identification
> values).
>   
I don't think so either. I did a search on the Intel site, and those 
cards have been discontinued for over 8 years now.

E1000 (aka Intel 8254X - series) is the interface that comes on pretty 
much every Intel-based motherboard's built-in NIC for at least the last 
3 years or so. Probably 8 years, since the last series was discontinued.

Anyway, thanks for the (apparently off-topic) help.

-- 
T.E.D.   Work     -  mailto:dennison@ssd.fsi.com
         Home     -  mailto:dennison@telepath.com (Yahoo: Ted_Dennison)
         Homepage -  http://www.telepath.com/~dennison/Ted/TED.html



