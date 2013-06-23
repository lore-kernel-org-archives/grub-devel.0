Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uqhlb-0001on-QS
	for mharc-grub-devel@gnu.org; Sun, 23 Jun 2013 06:43:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50377)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1UqhlZ-0001of-Ff
	for grub-devel@gnu.org; Sun, 23 Jun 2013 06:43:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1UqhlY-0005yN-Fu
	for grub-devel@gnu.org; Sun, 23 Jun 2013 06:43:29 -0400
Received: from mail-ie0-x22c.google.com ([2607:f8b0:4001:c03::22c]:40902)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1UqhlY-0005yA-C3
	for grub-devel@gnu.org; Sun, 23 Jun 2013 06:43:28 -0400
Received: by mail-ie0-f172.google.com with SMTP id 16so22585176iea.17
	for <grub-devel@gnu.org>; Sun, 23 Jun 2013 03:43:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=eEmzvkf3JWIIvlDTqcENjYMn9+O6lNriIAbiHeI7anw=;
	b=CNf9aF2PSinUo3y/fhZNRuXW6Xza8QKQj2V86OP/Jp2AMP7M070FjfgWpHcRH3gopd
	8QI2zEmBxCaJwmOY3SnWDlFfmY4LXno0WmDqu6AcdUUnytvs+n02Lk83cKsEMsz9Q/nP
	V9ozpojLs3PR5atqzwslJitF6aGJXOznYcsyHq2OXft1WgUXnC2nAkmy9U7OP0CwLqOQ
	jWAEriT5MvCz5YHlXk+dJk2t9T5aMTexgWWWEXOXi/VGKpiy7lgkdhZexWs/iBspq5M6
	JwjJQRRVoGcR57ES5y+7r1IWVjUwEGROOtRaEhu9cZaqM4LdkLOVezZB731YxIlbyn3j
	cXiQ==
MIME-Version: 1.0
X-Received: by 10.42.80.9 with SMTP id t9mr9632249ick.14.1371984207352; Sun,
	23 Jun 2013 03:43:27 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.64.170.104 with HTTP; Sun, 23 Jun 2013 03:43:27 -0700 (PDT)
In-Reply-To: <51C43D96.2010201@gmail.com>
References: <CAOx4COVgfbdjQnJzNOPmkfJq_Mk+EodqOWrsBt-B7T55kp7acw@mail.gmail.com>
	<51C43D96.2010201@gmail.com>
Date: Sun, 23 Jun 2013 18:43:27 +0800
X-Google-Sender-Auth: v9OlgofW50fTNvVAW6sol6XsG2c
Message-ID: <CAOx4COUQ-xUZNJsQ4XU3caZdSi35YsfsC1iAC+HWdnc=wLR6jA@mail.gmail.com>
Subject: Re: i386/pc/chainloader.c fails with syntax like chainloader (hd1,
	msdos1)+1
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 Jun 2013 10:43:30 -0000

2013/6/21 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 21.06.2013 11:23, Michael Chang wrote:
>> Hi,
>>
>> The i386/pc/chainloader.c hangs when attempting to chainload other
>> disk's boot sector (or mbr) with a syntax like this. Say if current
>> environment setting root=3Dhd0,msdos2.
>>
>>   $ chainloader (hd1,msdos1)+1
>>
>> However doing it this way always works.
>>
>>   $ set root=3Dhd1,msdos1
>>   $ chainloader +1
>>
>> I suppose the first syntax is valid as it should override $root [1]
>> thus two cases should have identical result. But looking into the
>> chainloader source it seems that the $root is always used to obtain
>> the boot drive number and partition table. So there's a discrepancy if
>> root is not set to the chainloader device which is explicitly
>> specified in file.
> No, the behaviour you see is intended consider someone copying
> bootsector from (hd1,1) to (hd0,2)/boot.bin. It can still be booted with:
> root=3Dhd1,1
> chainloader (hd0,2)/boot.bin
> The disk passed in %dl and where the sector is loaded from isn't
> necessarily the same.

Thanks to your explaination. I now realize what has happened.

Although it's sensible to me, but in syntax wise it would confuse
people if they map their experience from other commands to this one.
Not a big deal really, but will be great if could have some highlight
about this case in the documentation.

Thanks,
Michael

>>
>> The attached file fixes the problem for me, I'd like to contribute if
>> you think this is a problem or how to improve the patch.
>>
>> [1] http://www.gnu.org/software/grub/manual/grub.html#root
>> [2] http://www.gnu.org/software/grub/manual/grub.html#chainloader
>>
>> Thanks,
>> Michael
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

