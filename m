Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQYLw-0001e7-Ou
	for mharc-grub-devel@gnu.org; Mon, 13 Jul 2009 23:06:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQYLu-0001b3-Ex
	for grub-devel@gnu.org; Mon, 13 Jul 2009 23:06:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQYLp-0001T4-41
	for grub-devel@gnu.org; Mon, 13 Jul 2009 23:06:45 -0400
Received: from [199.232.76.173] (port=56605 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQYLo-0001Su-Lt
	for grub-devel@gnu.org; Mon, 13 Jul 2009 23:06:40 -0400
Received: from mail-pz0-f202.google.com ([209.85.222.202]:34449)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MQYLo-0002iN-8L
	for grub-devel@gnu.org; Mon, 13 Jul 2009 23:06:40 -0400
Received: by pzk40 with SMTP id 40so1409971pzk.14
	for <grub-devel@gnu.org>; Mon, 13 Jul 2009 20:06:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=k64dJ4ucxSHeA6QayCwJ+VXJNX1OQpDz9VyRhr+qkjU=;
	b=xFxPfpSOun7Boyd4+AtB8pezyTAqve+Sc/LzuI5T7P50fUisR/5NLJP7lTH0cBCnsD
	7EdPCzxt6jRUOopF6fSELpPMMCw71vagqWdH3Jqr35TTtSj4Uo12AMxMl4BqcFb+iH0J
	23TVpMnaLRiSCFs0k+0pXEgcYrXkVMbymZMyc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=c2N49R66nLcYz96aYAhWMu+GQr+cYlbkdx0UW+vyY95Ka/5CDvQrHg2qryuLImfrmQ
	2Q1oFmHiFlDEFVs9j/XtE4lXVMFh1Z7hRHkGMUODt3ay4zG/QtHtfWmqOjO3lxORBdj+
	KqC/HZQUNf0i/qXCtLTJutCi79b2OB6bvRK1A=
MIME-Version: 1.0
Received: by 10.114.58.8 with SMTP id g8mr8870039waa.19.1247540799029; Mon, 13 
	Jul 2009 20:06:39 -0700 (PDT)
In-Reply-To: <1247527216.3865.9.camel@mj>
References: <ca0f59980907120644j615c71c4h5bbdedc9d377a83c@mail.gmail.com>
	<1247527216.3865.9.camel@mj>
Date: Tue, 14 Jul 2009 11:06:38 +0800
Message-ID: <ca0f59980907132006m67fb9b64j6b2072ab45eeddb9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support graphics output protocol in EFI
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
X-List-Received-Date: Tue, 14 Jul 2009 03:06:46 -0000

Hi,

loader/i386/linux.c works for both i386 and x86_64, although the
directory might be a little misleading. In act, MacBook 5.x is x86_64
and users from ubuntu forum have confirmed that it works, so it should
be all right.

On Tue, Jul 14, 2009 at 7:20 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Sun, 2009-07-12 at 21:44 +0800, Bean wrote:
>> Hi,
>>
>> MacBooks 5.x supports the new graphics output protocol in UEFI, while
>> the older UGA draw protocol doesn't work anymore. This patch add
>> support for graphics output protocol so that linux loader can get
>> video information correctly.
>
> The patch looks good and doesn't introduce any compiler warnings.
>
> I wonder why it's only implemented for i386, but not for x86_64.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


