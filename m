Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0ic3-0005GW-Fa
	for mharc-grub-devel@gnu.org; Mon, 26 May 2008 15:44:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0ic0-0005GP-MY
	for grub-devel@gnu.org; Mon, 26 May 2008 15:44:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0iby-0005GA-N5
	for grub-devel@gnu.org; Mon, 26 May 2008 15:44:03 -0400
Received: from [199.232.76.173] (port=59100 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0iby-0005G7-Ht
	for grub-devel@gnu.org; Mon, 26 May 2008 15:44:02 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:38136)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K0ibx-0002g1-VX
	for grub-devel@gnu.org; Mon, 26 May 2008 15:44:02 -0400
Received: by ti-out-0910.google.com with SMTP id u5so2382743tia.10
	for <grub-devel@gnu.org>; Mon, 26 May 2008 12:43:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=8wMUoYtleFrs8yIkTUVRwt/GBTzsqMg/rXClzFxzEGA=;
	b=E5izgDKUKozyKz75tV9u1fyJprHn29sPwnTnSdFLfIMXF5x5nCANtswXVEz0mOtk/1sN9GVrDXH4rVFHBQ4zfosJZIvWjZeAiA+dkI3M8Unz7DKi/dNcMrdy8tH1W/4NTSlFF3gTLtTVkB17sxKpnKgATdjXOkDfWwj9LR3rLzY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=hm1pCK15SFqwq7Ga4sP+kn5sq8hkbbLyX0sSKRJFLzymaC/pqoT/txLXOceMDafyfUdCu+2/ubJ2Amgj4xmqYQZA0eMS2Md6dgOfiFJhaSfYta0FQ48ewNGW6g8QCEUGMWpcNNQNoIgN1stcXANNsLPf/qRuL57fLUrW6D6YLAE=
Received: by 10.110.3.15 with SMTP id 15mr66770tic.15.1211831038519;
	Mon, 26 May 2008 12:43:58 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 26 May 2008 12:43:58 -0700 (PDT)
Message-ID: <ca0f59980805261243k5a4baf59m61d6b8539bcc4c64@mail.gmail.com>
Date: Tue, 27 May 2008 03:43:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <483B0B53.1090001@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
	<48398A66.5010902@isaac.cedarswampstudios.org>
	<ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>
	<483ABA62.6080308@isaac.cedarswampstudios.org>
	<ca0f59980805260723r12e3b828y7a45b89c48786fe7@mail.gmail.com>
	<483B0B53.1090001@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Mon, 26 May 2008 19:44:05 -0000

On Tue, May 27, 2008 at 3:11 AM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>>
>>> And I meant that if I had to compile anything grub2, I wasn't sure if a
>>> 32bit Linux could make a 64bit grub efi image.. but if you can make the
>>> image, then no problem at all!
>>
>> With the cross compilation tool, it's possible to create 64bit image
>> in 32bit environment. In debian, all you need to do is install the
>> grub-multilib package and use the -m64 compile option in gcc.
>
> I'm using Ubuntu (the newest version, Hardy 8.04).  Perhaps you meant
> gcc-multilib?

Oh yep, some typo.

BTW, you can check out the firmware info in "About rEFIt" icon in the
refit boot menu. Here is my info:

EFI Revision 1.10
Platform: x86_64 (64 bit)
Firmware: Apple 1.10

I guess your firmware is 32-bit, even though the cpu is 64-bit.

-- 
Bean


