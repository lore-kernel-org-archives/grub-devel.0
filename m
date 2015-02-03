Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIiPZ-0004pk-PE
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 13:41:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34260)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIiPW-0004pc-G0
	for grub-devel@gnu.org; Tue, 03 Feb 2015 13:41:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIiPV-0005CJ-FE
	for grub-devel@gnu.org; Tue, 03 Feb 2015 13:41:18 -0500
Received: from mail-pa0-x22c.google.com ([2607:f8b0:400e:c03::22c]:50733)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIiPV-0005CD-7r
	for grub-devel@gnu.org; Tue, 03 Feb 2015 13:41:17 -0500
Received: by mail-pa0-f44.google.com with SMTP id rd3so99361982pab.3
	for <grub-devel@gnu.org>; Tue, 03 Feb 2015 10:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=28vvGyRLiJhVezhXOd2QbiX0E4ZQiTpiPxddxofgEsw=;
	b=by2IUMGco+/yZcpaGPP6VRTEgJMGMt7BeMnPCej25f0iGRtqqE8Fq2yV4JplMiQfw+
	emu1o+XleWylu3Xf/NjCXOArdyFKGZY+KrgJ1T3TeddY0F5oQtbXujgCJituv/Ipis5q
	I147XuL7Sx0xKxrBD79Wz89qscqDxgG5VKVNm81p5KQSY4iZ5oTgfZ0ZeQ5WNu/Szsp+
	XXI8Wl0WbtZuPxNM7i6q+MXChwJX+8NP81nVBy3TRahcc0V4h/RamcKfOTHoVBxEJsrg
	FJ+O2CoQer4BDjNgA2kr/rSnA1CrSNgShm4zi5YyV/xTTNyW9JIqZcEQ7iRoNW/c4KZU
	hrpA==
MIME-Version: 1.0
X-Received: by 10.68.181.69 with SMTP id du5mr40050970pbc.157.1422988876248;
	Tue, 03 Feb 2015 10:41:16 -0800 (PST)
Received: by 10.70.88.35 with HTTP; Tue, 3 Feb 2015 10:41:16 -0800 (PST)
In-Reply-To: <54D0E390.9060208@redhat.com>
References: <87r3u92hln.fsf@gmail.com> <54CF5D70.4020904@redhat.com>
	<CAEvUa7k6nBgSfXwo9LaWE=OF7dbEGD1FMA_JT4Bi_2nv+vnQBQ@mail.gmail.com>
	<54CFCF5E.6040606@redhat.com> <54D0E390.9060208@redhat.com>
Date: Tue, 3 Feb 2015 13:41:16 -0500
Message-ID: <CAEvUa7=WuZNGEGR=iuTX1hM0XyDCKWE7iro-M4jLVzybgkxvkg@mail.gmail.com>
Subject: Re: [PATCH] Add a module for retrieving SMBIOS information
From: David Michael <fedora.dm0@gmail.com>
To: Prarit Bhargava <prarit@redhat.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::22c
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Andrei Borzenkov <arvidjaar@gmail.com>, Rajat Jain <rajatjain@juniper.net>,
	Sanjay Jain <sanjayj@juniper.net>, Stu Grossman <grossman@juniper.net>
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
X-List-Received-Date: Tue, 03 Feb 2015 18:41:20 -0000

On Tue, Feb 3, 2015 at 10:04 AM, Prarit Bhargava <prarit@redhat.com> wrote:
> On 02/02/2015 02:26 PM, Prarit Bhargava wrote:
>>
>>
>> On 02/02/2015 12:09 PM, David Michael wrote:
>>> On Mon, Feb 2, 2015 at 6:20 AM, Prarit Bhargava <prarit@redhat.com> wrote:
>>>> On 02/01/2015 09:05 PM, David Michael wrote:
>>>>> * grub-core/commands/i386/smbios.c: New file.
>>>>> * grub-core/Makefile.core.def (smbios): New module.
>>>>> * docs/grub.texi (smbios): New node.
>>>>> (Command-line and menu entry commands): Add a menu entry for smbios.
>>>>> ---
>>>>>
>>>>> Hi,
>>>>>
>>>>> There was some interest on help-grub about supporting SMBIOS access
>>>>> upstream.
>>>>
>>>> OOC, why?  Why would you need to do this?  I'm certainly not against doing this
>>>> but just wondering exactly why you want to do this.
>>>
>>> The thread on grub-help asked about booting particular kernel versions
>>> off a hot-pluggable drive based on the detected hardware, which this
>>> would allow.
>>>
>>> I originally wrote it to change what options are available based on
>>> whether a disk is being booted physically or virtually.  Since QEMU
>>> makes it easy to add SMBIOS entries on the command line, I've also
>>> been using it for random tweaks like showing a vga_text boot menu
>>> instead of gfxterm when running QEMU with "-display curses".
>>>
>>
>> Ah interesting David -- and good job on getting the efi.smbios stuff in there
>> too as that's an easy thing to miss.  I'll take a closer look ...
>>
>
> FWIW, I think it looks fine and it definitely has a valid use case.  I'd suggest
> that you update the description with Rajat's comment.

Okay, to be clear, by "description" here do you mean to put the use
case in the commit message?

> One odd thing in the patch (and it may be something weird on my end that I've
> never seen before).  When I saved and applied your patch via 'git am', the patch
> contained a few "^L" lines.

Yes, I used formfeeds to follow the GNU coding standards document when
I first wrote the module.  I'll take them out of the updated patch.

Thanks.

David

