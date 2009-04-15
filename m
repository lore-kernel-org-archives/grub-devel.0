Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lu8iP-0004qf-LW
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2009 13:16:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lu8iN-0004pn-5i
	for grub-devel@gnu.org; Wed, 15 Apr 2009 13:15:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lu8iI-0004nM-CO
	for grub-devel@gnu.org; Wed, 15 Apr 2009 13:15:58 -0400
Received: from [199.232.76.173] (port=34784 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lu8iI-0004nC-4i
	for grub-devel@gnu.org; Wed, 15 Apr 2009 13:15:54 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:29510)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lu8iH-00062t-Kh
	for grub-devel@gnu.org; Wed, 15 Apr 2009 13:15:54 -0400
Received: by ti-out-0910.google.com with SMTP id b6so179tic.10
	for <grub-devel@gnu.org>; Wed, 15 Apr 2009 10:15:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=5twkoXsGVRhFRN556KqDo8YvFIN5q8raotbS9gUQeOQ=;
	b=hYZtcGLH2n3IAUxkKzbt1C3U4W8n6t6n+oFF+N3iySnlotCgr1mYWsupWmIpHz+RlK
	1tkmkaJ46SInYdzL/CvTkobQBhUfgkpXR5Meo2OK9CjHfmnaQbKlR8Fk56REiDaWt9/t
	D4MYhohpLnfOmtRxNbPnyqmOtIBVqQQc34+yg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=HU1EwXISVSzNfNTYSp/QSNgRDvP8AiMZeEtvK45G8laacSokSDEzYtrbmSNu0cKshK
	YgNyiu9CcfQtpz/vHYq6BlD/yRzM2fT91VCX+cy37BykTqFfmFO/a6KZwzb0zfJty5rq
	IrDYDU/Yod5zEC9OiQkYwC3zcnKhBOIbH4Qss=
MIME-Version: 1.0
Received: by 10.110.84.3 with SMTP id h3mr396184tib.22.1239815750226; Wed, 15 
	Apr 2009 10:15:50 -0700 (PDT)
In-Reply-To: <8D5A091E-984A-435F-9D64-316BB7FF87D9@mac.com>
References: <fd8d61830903180608l2ad4b32ag8122fbc748c64515@mail.gmail.com>
	<fd8d61830903180622w622c5892wf92ad2d7de73ad00@mail.gmail.com>
	<63BFAF74-73DE-4AB9-9243-FB54293863C8@mac.com>
	<49E45389.8040301@gmail.com>
	<3DCAF722-1A21-4614-B511-D7DA787F8C39@mac.com>
	<ca0f59980904150824n77e47ca7t184cec684cc34917@mail.gmail.com>
	<8D5A091E-984A-435F-9D64-316BB7FF87D9@mac.com>
Date: Thu, 16 Apr 2009 01:15:50 +0800
Message-ID: <ca0f59980904151015m3df9ccedne1434fd9b184125@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: multiboot module in grub2 --with-platform=efi --target=i386 - 
	TestingOnXserve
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
X-List-Received-Date: Wed, 15 Apr 2009 17:15:59 -0000

Hi,

On Thu, Apr 16, 2009 at 12:23 AM, Drew Rosen <drewsta@mac.com> wrote:
> Thanks Bean. Totally appreciate your help with this.
>
> I'm not familiar with the x86_64 support, and these notes were created 6
> months ago, but I thought they would be a good place to start... Don't
> hesitate to remove anything you think is misleading. I'm going to try to
> update it with better info as soon as possible.
>

Oh never mind, it would be nice if you can get it working, then there
is another efi platform supported by grub2.

> Also, please be clear, we are not talking about Xserver. I'm trying to run
> 64 Bit Linux on an Apple MacIntel Xserve.
>
> The systems I have are 2 x 2.66 Dual-Core Intel Xeon.
>

I don't know they're different, but I guess the efi firmware is more
or less the same.

> Thanks!
>
>
>
> On Apr 15, 2009, at 8:24 AM, Bean wrote:
>
>> Hi,
>>
>> From the wiki page you put up, you're obvious not familiar with
>> grub2's efi support. x86_64-efi have been in grub2 for a long time,
>> you just need to know how to build it, take a look at this page:
>>
>> http://grub.enbug.org/TestingOnMacbook
>>
>> Also, you can check out this post at ubuntu forum:
>>
>> http://ubuntuforums.org/showthread.php?t=995704
>>
>> D4T have successfully booted both 32-bit and 64-bit linux with Xserver
>> 1.1 and 1.2.
>>
>> BTW, please don't put anything you're not sure of to the wiki page,
>> it's misleading for other users.
>>
>> On Wed, Apr 15, 2009 at 9:58 PM, Drew Rosen <drewsta@mac.com> wrote:
>>>
>>> We're interested, I've got 30 Xserves that will be paper weights pretty
>>> soon
>>> if we don't get a 64 bit linux OS on them... rendering for 3d fx in
>>> movies.
>>>
>>> I'll try to start a http://grub.enbug.org/TestingOnXserve page shortly to
>>> combine all the info we've gathered so far.
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


