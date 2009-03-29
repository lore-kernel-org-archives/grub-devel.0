Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lnwm0-0004Hp-FT
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2009 11:18:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lnwlx-0004GP-UW
	for grub-devel@gnu.org; Sun, 29 Mar 2009 11:18:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lnwlt-0004Dr-Gb
	for grub-devel@gnu.org; Sun, 29 Mar 2009 11:18:05 -0400
Received: from [199.232.76.173] (port=46689 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lnwlt-0004Do-Ab
	for grub-devel@gnu.org; Sun, 29 Mar 2009 11:18:01 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:29597)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lnwls-00012m-Mo
	for grub-devel@gnu.org; Sun, 29 Mar 2009 11:18:01 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1085101tia.10
	for <grub-devel@gnu.org>; Sun, 29 Mar 2009 08:17:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RU7MAU64mZLz3/WF6qlslYBqdAnLX6NHUKnO6RiLGDM=;
	b=gbviTtqgnwVEQrJLJn4Kswvb4WJG/EY9s0r3twj2/TWNYppPCS1ctjAkx7HRjX3xNt
	w375pdW1nAgvVcLMYoAAzY3WakSkHmJeDME1smYpIAFdmPppvzGbCbzpz87fhiS3h/yC
	E5BgkdATFBcU82ZzDVIX1poe9SOPyxnJmo9Dg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=fqobgl6Q08lHH2Ks/ANZqoX0pzScQq9iW2/3/cJqV9ZSqW1VVT/dzvDX4y3ipprjsB
	WNh+ShNha/atKyPyxBGhbUN6f1wjEm1Yy633V8GPtZykwUWMewpIQ7qnKFqkYE29lzmU
	skv83hFYy1GwWy8aasltMRbh0NVfa/XOup8SI=
MIME-Version: 1.0
Received: by 10.110.62.4 with SMTP id k4mr5467527tia.54.1238339879218; Sun, 29 
	Mar 2009 08:17:59 -0700 (PDT)
In-Reply-To: <200903292354.48625.okuji@enbug.org>
References: <ca0f59980903290225u784b2421u5a50a9822ae27c7d@mail.gmail.com>
	<200903292320.38804.okuji@enbug.org>
	<ca0f59980903290730h23ad2d4bwaee0fc1ab73e4736@mail.gmail.com>
	<200903292354.48625.okuji@enbug.org>
Date: Sun, 29 Mar 2009 23:17:59 +0800
Message-ID: <ca0f59980903290817p5e4621dbt5389f0a083ff7de@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Sun, 29 Mar 2009 15:18:06 -0000

On Sun, Mar 29, 2009 at 10:54 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Sunday 29 March 2009 23:30:48 Bean wrote:
>> > If you use a label, label support should be loaded automatically.
>> > If you use an uuid, uuid support should be loaded automatically.
>> > If you set up a network, network support should be loaded automatically.
>> >
>> > So I see no reason to stop automatic loading.
>>
>> But how to store the parameters ? Boot media is not available, so we
>> can't read file, and we can't embed them in code.
>
> Could you be more specific? What case are you talking about?
>

For example, something the boot modules can't detect boot partition
properly, such as some raid/lvm, etc. We might want to use uuid or
label to identify the partition. Then, there is a problem, how to
store the uuid value for the boot modules to use.

Previously, I have thought of embedding a envblk in the kernel, then
modules can read variables at startup. But this method is quite
clumsy, and it needs to reserve valuable kernel size. Using a boot
script seems much flexible to me. Besides, it doesn't require
additional kernel space. The kernel can already parse commands in
rescue shell, I just reuse this function to run the boot script.

>> >> >> 3. Currently, the structure of normal.mod just mix things together to
>> >> >> a point that make modification difficult, if not impossible. For
>> >> >> example, the current bash script engine is not quite suitable for gui
>> >> >> interaction. With the split mode, we could develop a new parser
>> >> >> without interfere with existing function.
>> >> >
>> >> > I prefer that you replace the existing code with a better
>> >> > implementation in this case. From my point of view, fancy menu support
>> >> > is a key feature in GRUB, thus if the current engine is not good
>> >> > enough, we need to improve it rather than to provide an alternative.
>> >>
>> >> If I were to fix this problem, I'd separate parser and reader code
>> >> anyway. In fact, colin already separate the menu viewer code. The
>> >> problem is to still keep them in a single normal.mod, or to move them
>> >> to logical independent modules. I see no problem with the later.
>> >
>> > Views can be separete. I don't deny this. But the scripting engine itself
>> > should stay in normal mode. What is wrong with this?
>>
>> The script engine is quite large, if we put them all in normal.mod,
>> it'd be messy.
>
> Do you want to use GRUB without the scripting engine?

The point is to support alternative script engine. Actually, I'm
thinking about integrating clisp into grub2. But some people may not
know about it, so they can still use the old bash engine.

-- 
Bean


