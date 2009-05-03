Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0YQf-0007ot-KS
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 05:56:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0YQZ-0007nZ-RK
	for grub-devel@gnu.org; Sun, 03 May 2009 05:56:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0YQU-0007lI-BR
	for grub-devel@gnu.org; Sun, 03 May 2009 05:56:06 -0400
Received: from [199.232.76.173] (port=57740 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0YQT-0007kv-IJ
	for grub-devel@gnu.org; Sun, 03 May 2009 05:56:01 -0400
Received: from mail-qy0-f116.google.com ([209.85.221.116]:60503)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1M0YQT-0001qr-8P
	for grub-devel@gnu.org; Sun, 03 May 2009 05:56:01 -0400
Received: by qyk14 with SMTP id 14so6021909qyk.14
	for <grub-devel@gnu.org>; Sun, 03 May 2009 02:55:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IJiWdxITJr2NCeTa/vfA3xLTCjIMR/ZqXJDMJ3k1Fd8=;
	b=KFaPCi9FBWKiHHooIP05nUvXX1GVMRM5hAMKTxYWJMVJyWbSB/qW/g8MHbBghulSVU
	DQkuVBYHzLhbdkySkLuzLh3lQFYNPt/iHYLgbiQsbSZ9Ji/10r1NYxiI3IWelBJCakzL
	kTCzjc3DT2GMWGWpJ9BafnLgggfMYCnCrxwzU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gNVC27WZCluWQHhEpOAYJEhq7k1uUvvqb0XqyOMr6WB0UNzCr4LjoBasCLls436ZcH
	EqY5ih7XVfF0NHGWk6Jh/O9mV7bCmBu7lVGX+nxhPu0ks4qjMzDLz3qkO2TzSdqt634w
	ruX0GH/aZXVTJa/iy38J2OZgAhTYn4wsKDkAI=
MIME-Version: 1.0
Received: by 10.220.97.137 with SMTP id l9mr7122642vcn.98.1241344557517; Sun, 
	03 May 2009 02:55:57 -0700 (PDT)
In-Reply-To: <d7ead6de0905030213v28a80ee8qcd311e12c6aaa15b@mail.gmail.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<d7ead6de0905030213v28a80ee8qcd311e12c6aaa15b@mail.gmail.com>
Date: Sun, 3 May 2009 19:55:57 +1000
Message-ID: <7abf96460905030255xf46f05fkdb5829405a8ce2f3@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Sun, 03 May 2009 09:56:09 -0000

Beautiful!

Thanks a heap for all your help phcoder & Bean! (& Joey for working
out some bugs)

Thanks once again guys,

Chip D. Panarchy

On Sun, May 3, 2009 at 7:13 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Added code for mmap services and commited
>
> On Sun, Apr 12, 2009 at 9:19 PM, Bean <bean123ch@gmail.com> wrote:
>>
>> Hi,
>>
>> This patch allows you to load amd64 freebsd kernel directly, here is an
>> example:
>>
>> set root=(hd0,1,a)
>> freebsd /boot/kernel/kernel
>> freebsd_loadenv /boot/device.hints
>> set FreeBSD.vfs.root.mountfrom=ufs:/dev/ad0s1a
>> boot
>>
>> Test successfully on FreeBSD 7.1 amd64.
>>
>> --
>> Bean
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


