Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CyFGN-0000xp-6A
	for mharc-grub-devel@gnu.org; Mon, 07 Feb 2005 15:13:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CyFGL-0000xF-BW
	for grub-devel@gnu.org; Mon, 07 Feb 2005 15:13:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CyFGJ-0000wm-MH
	for grub-devel@gnu.org; Mon, 07 Feb 2005 15:13:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CyF3u-0007rx-Hl
	for grub-devel@gnu.org; Mon, 07 Feb 2005 15:00:46 -0500
Received: from [216.71.64.138] (helo=ida.host4u.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CyEZD-0001cc-5o
	for grub-devel@gnu.org; Mon, 07 Feb 2005 14:29:03 -0500
Received: from [127.0.0.1] (189.134.252.64.snet.net [64.252.134.189] (may be
	forged)) by ida.host4u.net (8.11.6/8.11.6) with ESMTP id j17JT1V07005
	for <grub-devel@gnu.org>; Mon, 7 Feb 2005 13:29:02 -0600
Message-ID: <4207C175.5030709@weiinc.com>
Date: Mon, 07 Feb 2005 14:28:53 -0500
From: Mike <mjwestkamper@weiinc.com>
User-Agent: Mozilla Thunderbird 1.0 (Windows/20041206)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4207A648.2090101@weiinc.com> <4207AB9B.1080004@list.ru>
In-Reply-To: <4207AB9B.1080004@list.ru>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: Query/Suggestion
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
X-List-Received-Date: Mon, 07 Feb 2005 20:13:37 -0000

Thanks Vladimir,

If I had enough documentation I would give it a try. Alas I have other 
priorities as well.

Mike
 
Serbinenko Vladimir wrote:

> Mike wrote:
>
>>
>> Will Grub2 boot Windows w/o NTLDR?
>>
>> If not, it would ba nice feature, for a bunch of reasons, not the 
>> least of which is to boot from non-traditional devices and in to an 
>> embedded environment.
>>
>> Mike
>>
> I thought about it but when I saw the size of ntldr and ntdetect.com I 
> gave up the idea to rewrite it. But I thought about the kind of 
> adaptor that forces ntldr to read kernel from specificed memory 
> location instead of file. Other idea is to have a llok at freeloader 
> of ReactOS but I don't know if it's compatible with kernel of Windows 
> from Microsoft. Anyway I have other prioritary features to realise at 
> the moment. Later after some other things I'll try but not right now
>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> .
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>




