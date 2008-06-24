Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBC39-0001NW-2p
	for mharc-grub-devel@gnu.org; Tue, 24 Jun 2008 13:11:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBC37-0001NB-PZ
	for grub-devel@gnu.org; Tue, 24 Jun 2008 13:11:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBC36-0001Mf-CJ
	for grub-devel@gnu.org; Tue, 24 Jun 2008 13:11:21 -0400
Received: from [199.232.76.173] (port=50977 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBC36-0001Mc-8I
	for grub-devel@gnu.org; Tue, 24 Jun 2008 13:11:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:63403)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KBC35-0008PS-F8
	for grub-devel@gnu.org; Tue, 24 Jun 2008 13:11:19 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1412510tia.10
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 10:11:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=TLy5pbFhVvoBDb5hpPMB7/+jBDS1CHb4No52Qjba1kY=;
	b=LlpjWfRBCugQwVN+3QyHH/i+iA7PSjYFDvEIcqOpJGX+Bp/JgkRDDQi5GVeZXhrMKC
	ASJvzy1hiY1/1yzJ9R3S8yPHaxPAWTx/hzZvP03LFAe37xvbnw4ghr0HygeYC6tNTWEA
	cm5Xm0+C1hUjaegnEHFana01mUyPxtTedEfhE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=j4eRGAKgRWUV1WV0HnDy5C3IV/x/T2Kg8+Jo01m/jwzehKBoT+Zp4vNz7yp46B8Rv3
	co5S0e0ygdLToZ6XzG4P9YMxgSYtrPmnxSVF6oMFmRGmH5djzEqAE0F1rFk0rjInkG6K
	CgzpU+s8YOTYMqe0w1URHtO+bbMs0+kUJzbXU=
Received: by 10.110.15.9 with SMTP id 9mr7191094tio.44.1214327476802;
	Tue, 24 Jun 2008 10:11:16 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 24 Jun 2008 10:11:16 -0700 (PDT)
Message-ID: <ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>
Date: Wed, 25 Jun 2008 01:11:16 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48612762.1090808@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>
	<4860EE1F.7000207@isaac.cedarswampstudios.org>
	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>
	<48612762.1090808@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Tue, 24 Jun 2008 17:11:22 -0000

On Wed, Jun 25, 2008 at 12:57 AM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>>
>>> - linux then initrd doesn't run out of memory (that fix is still there).
>>>  On
>>> the other hand, 'linux' with wrong parameters so I repeated the command,
>>> did
>>> give me such an error.  In any case, trying again perfectly and booting,
>>> gave me the same (as my last test with your EFI patches) hanging on the
>>> GRUB
>>> terminal, not booting successfully.
>>>
>>
>> What's the kernel version ? Perhaps you need the latest 2.6.25 series.
>
> oh, maybe. It's an Ubuntu kernel.
>> uname -a
> Linux east 2.6.24-19-generic #1 SMP Wed Jun 18 14:43:41 UTC 2008 i686
> GNU/Linux
>
>> Also, you can try adding video=efifb to the command line, does it show
>> kernel message ?
>
> I'll try that soon, does it need any special customization of the kernel?

You can try the kernel I extract from Fedora's efidisk:

http://grub4dos.sourceforge.net/grub2/efi.rar

It's 2.6.25. But there is a small problem with this kernel, the screen
would scramble after some kernel output. This is caused by the agp
driver, not grub's fault.

>
>>> - appleloader always tells me "Model : Core Duo/Solo" and nothing else
>>> (no
>>> matter whether I give it a parameter or not).  If I say "boot" nothing
>>> happens, it just stays in GRUB prompt and I can enter more commands.
>>>  (admittedly, I think I didn't *have* anything to boot in my CD drive,
>>> USB
>>> or MBR)
>>
>> The model is quite old, it's possible that it uses xom. Is there a
>> /System/Library/CoreServices/xom.efi in the OSX partition ?
>
> only one year old :)))

Interesting, according to refit, this should be an early 2006 model.
Refit does work, doesn't it ?

-- 
Bean


