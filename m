Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNOVP-0004gc-3l
	for mharc-grub-devel@gnu.org; Sun, 05 Jul 2009 05:59:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNOVF-0004fQ-J1
	for grub-devel@gnu.org; Sun, 05 Jul 2009 05:59:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNOV7-0004dw-6f
	for grub-devel@gnu.org; Sun, 05 Jul 2009 05:59:18 -0400
Received: from [199.232.76.173] (port=57506 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNOV3-0004df-Vq
	for grub-devel@gnu.org; Sun, 05 Jul 2009 05:59:10 -0400
Received: from mail-px0-f200.google.com ([209.85.216.200]:53243)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MNOV3-0000VD-GD
	for grub-devel@gnu.org; Sun, 05 Jul 2009 05:59:09 -0400
Received: by pxi38 with SMTP id 38so2096009pxi.14
	for <grub-devel@gnu.org>; Sun, 05 Jul 2009 02:59:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=an/xxh9epNc0lu+3xPKXu2xh5Qc3RRFrHaNUrZk2ZqI=;
	b=ss5rcFd4voHXeUAP1+JrnWDCNZ7G78SOeZX8HV/g53EAZ7bk9nDFCGel+wgtqg1aJK
	OHswVeHlCD/0jNmuuygpftPbjJs2T8tzp6aRQflNfSU2Cf8hcSeiKFqjn39SmaFFexnw
	rVYEwIkGsmgJp/OzQpVTJHOkAUG1/JX+W5v9I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rI5ibnkmcYlXs7R8kK1Ztg22dACfX4MwHjH9eT/ZY0GiD13C4sf+9eVpcCCzO3ah+5
	7BUBhfhSfD3Jm+pzh7Hujfb1QTnoeybO3v/JJw+69VQxKwP8i8jiAJGUBRMdh4oduYuz
	SMJjoRn4adCymLw8SjoEPeGPmCBpgY8VehH0A=
MIME-Version: 1.0
Received: by 10.114.211.17 with SMTP id j17mr5273291wag.225.1246787948531; 
	Sun, 05 Jul 2009 02:59:08 -0700 (PDT)
In-Reply-To: <ca0f59980906262114l78bc8077v69e70b218a8453e9@mail.gmail.com>
References: <ca0f59980906210433j1d89d0a6td3a9add7a427ae11@mail.gmail.com>
	<ca0f59980906221250g6912ce6fh3cde605cffbac08d@mail.gmail.com>
	<1245701210.2754.12.camel@mj>
	<ca0f59980906230227y723b12afw8c825a7dbb160cf3@mail.gmail.com>
	<1245795036.3204.26.camel@mj>
	<ca0f59980906232141i648c03a6s3ac92863b51e807b@mail.gmail.com>
	<1246062150.20234.70.camel@mj>
	<ca0f59980906262053s2fe6bb23ma9318b3f271433d@mail.gmail.com>
	<1246075477.4569.5.camel@mj>
	<ca0f59980906262114l78bc8077v69e70b218a8453e9@mail.gmail.com>
Date: Sun, 5 Jul 2009 17:59:08 +0800
Message-ID: <ca0f59980907050259n6bfa2e0eg4136d441c04e8d05@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] File access library for lua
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
X-List-Received-Date: Sun, 05 Jul 2009 09:59:21 -0000

Committed.

On Sat, Jun 27, 2009 at 12:14 PM, Bean<bean123ch@gmail.com> wrote:
> On Sat, Jun 27, 2009 at 12:04 PM, Pavel Roskin<proski@gnu.org> wrote:
>> On Sat, 2009-06-27 at 11:53 +0800, Bean wrote:
>>
>>> Yes, actually it's just a bunch of file_exist AND or OR together, but
>>> I think if we use this kind of test often enough, implement it in c
>>> would be more efficient.
>>
>> So far, we only have one file.
>>
>> I checked the Lua reference manual, and no file related functions take
>> lists of filenames:
>>
>> http://www.lua.org/manual/5.1/
>>
>> If it was ineffective, I think Lua developers would have designed the
>> file access differently.
>
> All right then, I'd change it back to single parameter. Actually it's
> not a big deal, but I just hate long lines, :)
>
> --
> Bean
>



-- 
Bean


