Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ltdvk-0004Zp-FO
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 04:23:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ltdvi-0004ZF-J0
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:23:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ltdvd-0004XC-MO
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:23:41 -0400
Received: from [199.232.76.173] (port=42229 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ltdvd-0004X8-IQ
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:23:37 -0400
Received: from asmtpout011.mac.com ([17.148.16.86]:50541)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <drewsta@mac.com>) id 1Ltdvd-0003UI-8P
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:23:37 -0400
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Received: from drewsta.home ([98.112.63.147])
	by asmtp011.mac.com (Sun Java(tm) System Messaging Server 6.3-8.01
	(built Dec
	16 2008; 32bit)) with ESMTPSA id <0KI300F360N7B770@asmtp011.mac.com> for
	grub-devel@gnu.org; Tue, 14 Apr 2009 01:23:31 -0700 (PDT)
Message-id: <9C597192-9E40-4894-9354-58047308B32F@mac.com>
From: Drew Rosen <drewsta@mac.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <48f46e890904090723p63dcf4cxedc7f3c347b9908@mail.gmail.com>
Date: Tue, 14 Apr 2009 01:23:31 -0700
References: <200904041830.27016.okuji@enbug.org>
	<ca0f59980904040553l373bdd4blcec0379fd5af4de7@mail.gmail.com>
	<ca0f59980904060943v5a5dc23aj20086b88f653bb50@mail.gmail.com>
	<200904070937.47193.okuji@enbug.org>
	<ca0f59980904062225o392401f0sf77a59c7a796bcfe@mail.gmail.com>
	<48f46e890904090723p63dcf4cxedc7f3c347b9908@mail.gmail.com>
X-Mailer: Apple Mail (2.930.3)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: no commit allowed under discussion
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
X-List-Received-Date: Tue, 14 Apr 2009 08:23:42 -0000

Hi Peter Cros,

If you need anyone to run tests on the Xserve, I have a score of  
machines that we want to use on Linux...



On Apr 9, 2009, at 7:23 AM, Peter Cros wrote:

> Hi,
> It will be good to get this resolved and on SVN grub2 so people
> (ubuntuforums) can build for Apple efi with the latest 'hacks'
> (fakebios, loadbios etc) found necessary in testing. Particlarly
> Xserve which requires efi boot.
>
>
> On 4/7/09, Bean <bean123ch@gmail.com> wrote:
>> On Tue, Apr 7, 2009 at 8:37 AM, Yoshinori K. Okuji  
>> <okuji@enbug.org> wrote:
>>> On Tuesday 07 April 2009 01:43:17 Bean wrote:
>>>> On Sat, Apr 4, 2009 at 8:53 PM, Bean <bean123ch@gmail.com> wrote:
>>>>> On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji <okuji@enbug.org 
>>>>> >
>>> wrote:
>>>>>> I've undone r2063, since we're still discussing how to / not to  
>>>>>> split
>>>>>> modules. Bean, you must respect teamwork. If you are unable to  
>>>>>> follow
>>>>>> such a fundamental rule, I will have to disable your permission.
>>>>>
>>>>> Hi,
>>>>>
>>>>> I thought the previous mail is about replacing grub_printf with
>>>>> grub_dprint, I'm ok with that. This patch has been in mail list  
>>>>> for
>>>>> sometime, it is essential to get a working display in intel macs.
>>>>
>>>> Hi,
>>>>
>>>> How about this patch ? The split is necessary as it introduces new
>>>> command loadbios and fakebios that uses the fake_bios_data  
>>>> function,
>>>> and it would be ugly to put them all inside linux.c.
>>>
>>> Do you have any strong reason to make loadbios and fakebios  
>>> separate? I
>>> think
>>> the overhead is negligible.
>>
>> Hi,
>>
>> loadbios and fakebios are sort of like hacks for the efi platform, I
>> think they shouldn't be placed in the linux loader. Also, by moving
>> the platform dependent code out, we can merge it with i386 generic
>> loader loader/i386/linux.c.
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> -- 
> Cros (pxw)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



