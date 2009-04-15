Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lu0uC-0002b0-L2
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2009 04:55:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lu0uA-0002ad-MI
	for grub-devel@gnu.org; Wed, 15 Apr 2009 04:55:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lu0u7-0002Zh-1S
	for grub-devel@gnu.org; Wed, 15 Apr 2009 04:55:38 -0400
Received: from [199.232.76.173] (port=38500 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lu0u6-0002Zd-Pn
	for grub-devel@gnu.org; Wed, 15 Apr 2009 04:55:34 -0400
Received: from smtp103.vzn.mail.re1.yahoo.com ([69.147.103.190]:25568)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <jpsinthemix@verizon.net>) id 1Lu0u6-0007bt-82
	for grub-devel@gnu.org; Wed, 15 Apr 2009 04:55:34 -0400
Received: (qmail 29500 invoked from network); 15 Apr 2009 08:55:33 -0000
Received: from unknown (HELO ?192.168.2.5?) (jpsinthemix@68.239.115.78 with
	plain)
	by smtp103.vzn.mail.re1.yahoo.com with SMTP; 15 Apr 2009 08:55:33 -0000
X-YMail-OSG: nqPXctUVM1kB1DDfjqGNoVM3.g4vPx6F3lwe58aG5MKNniejmaXytYfnInBawd7fNzcyynkbfZRV4s115eHP9K6fYO0HI8i8vP7.QVXYC_tmlhgTJPPMfy.tzjl977p3C73vQgFAUxkNxYl3VbYdKbZGOo3_aDdx.wY0AC8FWwHr6fLNLNfI7AMKeMs5UMaFjd3CeLvnol2MOb4hhSIqYGHmCqe4ekvOhaMkgg00Qv53YKTrvSGSOekqgyhB7o2EPfnUbaXgUM9xGnUpORz_LHnQ.1iKr4jYobLJSvVVOuozPw--
X-Yahoo-Newman-Property: ymail-3
Message-ID: <49E5A102.40701@verizon.net>
Date: Wed, 15 Apr 2009 04:55:30 -0400
From: John Stanley <jpsinthemix@verizon.net>
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49E3E0FB.1070907@verizon.net>
	<1239694395.3718.5.camel@fz.local>	<49E455B7.5040402@verizon.net>
	<49E4518D.1090301@gmail.com>
In-Reply-To: <49E4518D.1090301@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Wed, 15 Apr 2009 08:55:39 -0000

I have your preboot hooks patch incorporated into grub-r2106 along with 
a suitably updated version of drivemap, which remains flawlessly working 
with  2nd-harddisk Windows XP boots (grub being installed on the 1st 
harddisk along with Linux). Had to make a few minor changes to the 
preboot hooks patch to get it to build in r2106.

I have also incorporated  your mmap services patch as well (again with  
minor mods to build in r2106). My question at this point, is how best to 
incorporate mmap services into drivemap. I see that in 
mmap/i386/pc/mmap.c there is some sort of support for int12 and int15 
services. Should I incorporate the drivemap int13 handler here ? Looks 
relatively straightforward -- just insert the asm handler into 
mmap/i386/pc/mmap_helper.S and update mmap/i386/pc/mmap.c -- (except for 
how I place the mapped drives table), or, should I use the mmap.c code 
as a template for the drivemap int13 handler plus mapped drives table ?

thanks for any help/suggestions,
John

phcoder wrote:
> I haven't yet looked in depth in drivemap patch but it has some 
> problems. It uses preboot hook interface for which I proposed an 
> update in my recent patch "preboot hooks". Also it doesn't update 
> memorymap correctly. For this it should use my "mmap services" interface
> John Stanley wrote:
>> Thanks Felix,
>>
>> Hurm.. Well, if anyone is interested, I have just made a couple of 
>> additional updates to the drivemap.path.8 code,
>> and now with r2104 the "unaligned pointer" issue is gone, and it is 
>> working great on my systems. I can post the patch if you or anyone 
>> else is interested.
>> John
>>
>>
>> Felix Zielcke wrote:
>>> Am Montag, den 13.04.2009, 21:03 -0400 schrieb John Stanley:
>>>  
>>>> Hi all,
>>>> I was wondering what the current status of a grub2 port of the 
>>>> grub-0.97 "map" and "rootnoverify" commands is?  I have found some 
>>>> work done to this end in the "drivemap.patch" work, but I find 
>>>> nothing more recent than drivemap.patch.8 dated around Aug 2008.
>>>>     
>>>
>>> The current status of it are exactly what you found out.
>>> I don't know if that'll ever change.
>>>
>>>
>>>  
>>>> Could anyone give me any pointers/direction on what might be 
>>>> happening here? Could it be that the "norootverify"-functionality 
>>>> of grub-legasy is lacking here? Or, perhaps, that the "--force" 
>>>> option is not being honored ?
>>>>     
>>>
>>> rootnoverify isn't needed anymore, because root is now just a variable
>>> and not anymore a command which tried to verify it. So basically
>>> rootnoverify is default now.
>>> chainloader --force just skips the check for 0xaa55, normally it
>>> shouldn't be needed with a valid windows bootsector.
>>>   
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


