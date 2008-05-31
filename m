Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2X85-0005QE-NL
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 15:52:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2X84-0005Oq-G5
	for grub-devel@gnu.org; Sat, 31 May 2008 15:52:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2X82-0005J4-1l
	for grub-devel@gnu.org; Sat, 31 May 2008 15:52:40 -0400
Received: from [199.232.76.173] (port=48614 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2X81-0005Iv-Tz
	for grub-devel@gnu.org; Sat, 31 May 2008 15:52:37 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:26149)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K2X81-0006QB-Hd
	for grub-devel@gnu.org; Sat, 31 May 2008 15:52:38 -0400
Received: by ti-out-0910.google.com with SMTP id u5so142701tia.10
	for <grub-devel@gnu.org>; Sat, 31 May 2008 12:52:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=4qaQGzC5jReDd9bBlTTtZXU2yRQr8oaROtx5c5sapqE=;
	b=JJrWLGrJtR8Wa4pH57VN6qn4Np9RTx0dLXf6IPRsBijlP8NV9M7JPRZtvmlRY115Ctt9sZMDkAZxvR0IW85/8iZ0slt3VFZKS5mf/Whv+W5aRsjFfBYweCsrfqAYxx9pzJ5pzMUkMhagYOSyoUr/WTJhQb4tf3mF2VU8JZSMm8k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=bjwRb7uw+Jx33FiyB/+o9aL652yQmMgzqk+Hjy/AwS0xuI4jE94rclkITMTJwNN4rCFg40oURxf5EPSW3QFmH4KdK5FQgrE7T+X2AtK6IcNQKZj62LrZlyehM674f6CwJj7oKvMg1gMAkHKYSTD+raWOAZ7NmcHxI4miyCkRnUg=
Received: by 10.110.109.12 with SMTP id h12mr986449tic.34.1212263555409;
	Sat, 31 May 2008 12:52:35 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 31 May 2008 12:52:35 -0700 (PDT)
Message-ID: <ca0f59980805311252r6d9c6a6fh5190c18c4b1ba0a4@mail.gmail.com>
Date: Sun, 1 Jun 2008 03:52:35 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080531192640.GA25920@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4840123A.5020003@isaac.cedarswampstudios.org>
	<20080530151837.GA7529@thorin>
	<48402600.8090805@isaac.cedarswampstudios.org>
	<ca0f59980805300917n69ec5010s5c89dd30bf15b9e9@mail.gmail.com>
	<48402B87.6060201@isaac.cedarswampstudios.org>
	<20080530192626.GA29768@thorin>
	<48406B3F.1070704@isaac.cedarswampstudios.org>
	<20080531093501.GA6619@thorin>
	<48419F91.3070408@isaac.cedarswampstudios.org>
	<20080531192640.GA25920@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Sat, 31 May 2008 19:52:41 -0000

On Sun, Jun 1, 2008 at 3:26 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, May 31, 2008 at 02:57:21PM -0400, Isaac Dupree wrote:
>> >
>> >You're confusing BIOS-based boot with msdos partition labels.  You can use
>> >GPT just fine when booting from BIOS (although Intel tries to hide that
>> >fact by embedding the GPT spec inside the EFI spec).
>>
>> I have the hack which combines the two partition labels so I have both
>> GPT and msdos labels.  Which means that my first four partitions (only)
>> are listed in msdos, and GPT is the really accurate one that MacOS and
>> Linux use.
>
> I'm not sure if this would confuse GRUB partition-wise.  Can it access all
> partitions?
>

I'm not sure about your config, but recently, I install debian lenny
on my macbook, it kind of work OFTB. libparted support gpt, so no need
to use mbr at all. At the boot loader stage, I install grub2 to my
linux partition (hd0,3), then reboot. Refit is smart enough to
recognized my linux setup, and start grub from the boot menu. In
grub2, it actually uses gpt, I can access all the partitions from it.

-- 
Bean


