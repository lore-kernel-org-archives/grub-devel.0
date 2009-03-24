Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lm4LB-0000kr-ED
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2009 06:58:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lm4L8-0000kk-Qm
	for grub-devel@gnu.org; Tue, 24 Mar 2009 06:58:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lm4L4-0000kJ-1Q
	for grub-devel@gnu.org; Tue, 24 Mar 2009 06:58:38 -0400
Received: from [199.232.76.173] (port=35316 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lm4L3-0000kG-Rv
	for grub-devel@gnu.org; Tue, 24 Mar 2009 06:58:33 -0400
Received: from mail-bw0-f167.google.com ([209.85.218.167]:38602)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1Lm4L3-0004wu-8j
	for grub-devel@gnu.org; Tue, 24 Mar 2009 06:58:33 -0400
Received: by bwz11 with SMTP id 11so2008589bwz.42
	for <grub-devel@gnu.org>; Tue, 24 Mar 2009 03:58:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=iq8XrajGVjPrktPOZ355Hxq+JR2djyowSS4hz53lYOE=;
	b=rOxsRA/NH8asSlV141w8UbO3anh7Y9N8C5hDANCkAKM3iTsTTSWSqAKfPxFTAN8hP8
	iloOUM4KMavngLcOkLp4xd8I74FYPzObWLc5L1uPc6k8gt1JHXMDQR/qxB4GDsvjnEtB
	Dnl9cRPEEekZ8FV3P8v00R7OR/z1Rr3L/FW/E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=c+0sCG/ame1ToVED4SCnqlXxjDzRIPm0svJTfbcALWHbjzu27FAvNC9CoCxo/nimAL
	9EN+BuaA9ia2rztOQKKxsEuKQLT2z26E5bM/UvQAfxwv0GMN0aUY5Aq/gyVoco+9LdrU
	OrkM/Bo6CiAgfPgS6+Yq3njgXo+tLgCuK8kBg=
MIME-Version: 1.0
Received: by 10.204.119.16 with SMTP id x16mr2892198bkq.102.1237892311379; 
	Tue, 24 Mar 2009 03:58:31 -0700 (PDT)
In-Reply-To: <49C8BC02.4090104@gmail.com>
References: <49C780C3.4010403@gmail.com>
	<fd8d61830903231416m4f61e791vd8dc0add241113b0@mail.gmail.com>
	<49C809BB.2000006@gmail.com>
	<fd8d61830903240331q1d3901b2r41a2cece67713e32@mail.gmail.com>
	<49C8BC02.4090104@gmail.com>
Date: Tue, 24 Mar 2009 12:58:31 +0200
Message-ID: <fd8d61830903240358x3dedca6el378db2db776e2727@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: multiboot on EFI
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
X-List-Received-Date: Tue, 24 Mar 2009 10:58:39 -0000

Ok. I see.

So I will wait for rediffed patches and number of revision.

Thank you in advance.

On Tue, Mar 24, 2009 at 12:54 PM, phcoder <phcoder@gmail.com> wrote:
> Hello. I have to write rights to svn. And even if I had I would never com=
mit
> a code in such stage (not reviewed, tested only on qemu, still in
> developement)
> However I'll rediff the code against HEAD when I'll have time
>
> uzer cheg wrote:
>>
>> Dear Vladimir,
>> I tried rev 2030 and 2037.
>> And I also had few errors on patching stage.
>>
>> I think it is a good idea to commit your code to head branch.
>> I will wait for it and try it asap.
>>
>> Thank you.
>>
>> On Tue, Mar 24, 2009 at 12:14 AM, phcoder <phcoder@gmail.com> wrote:
>>>
>>> Try with 2030. Actually it's diffed against 2030+some of my posted and
>>> unposted patches. If it still doesn't apply please report I'll update a=
nd
>>> rediff it against HEAD.
>>> I'm interested in behaviour of this code on real EFI however doesn't
>>> expect
>>> this version to be able to work completely.
>>> x86_64-efi isn't supported by this patch yet
>>> Also if xen uses any bios interrupts it will probably triple fault. On
>>> IRC
>>> we discussed a possibility of loading seabios and it's probably feasibl=
e
>>> but
>>> will take more time
>>> uzer cheg wrote:
>>>>
>>>> Vladimir,
>>>>
>>>> First of all I'd like to say thank you for a quick feedback and
>>>> development.
>>>>
>>>> I =A0tried to apply your patches and test it on my Apple Xserve Intel =
32
>>>> bit.
>>>> I've done following;
>>>>
>>>> # svn co svn://svn.sv.gnu.org/grub/trunk/grub2
>>>> # cd ./grub2
>>>> # patch -b -p1 < ./uppermem.diff
>>>> patching file conf/i386.rmk
>>>> patching file lib/i386/uppermem.c
>>>> =A0--- it's Ok
>>>> =A0--- Than
>>>> # =A0patch -b -p1 < ./efiboot.diff
>>>> patching file conf/common.rmk
>>>> Hunk #1 succeeded at 503 (offset -4 lines).
>>>> patching file conf/i386-coreboot.rmk
>>>> Hunk #1 succeeded at 99 with fuzz 2 (offset -3 lines).
>>>> Hunk #2 succeeded at 200 (offset -10 lines).
>>>> patching file conf/i386-efi.rmk
>>>> Hunk #1 FAILED at 80.
>>>> Hunk #2 FAILED at 103.
>>>> ...
>>>> etc.
>>>>
>>>>
>>>> I would like to ask you for what revision of grub2 this patches where
>>>> done?
>>>> Do I have to checkout any specific branch of grub2?
>>>>
>>>> Thank you in advance.
>>>>
>>>> 2009/3/23 phcoder <phcoder@gmail.com>:
>>>>>
>>>>> Hello. Here is an initial version of patch for booting multiboot
>>>>> kernels
>>>>> on
>>>>> i386-efi. No Changelog yet because it's not for inclusion yet.
>>>>> --
>>>>>
>>>>> Regards
>>>>> Vladimir 'phcoder' Serbinenko
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>> --
>>>
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


