Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7YfH-0006X3-Iy
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 12:31:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7YfC-0006Ry-U2
	for grub-devel@gnu.org; Sat, 14 Jun 2008 12:31:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7Yf4-0006Kk-Fq
	for grub-devel@gnu.org; Sat, 14 Jun 2008 12:31:32 -0400
Received: from [199.232.76.173] (port=59719 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7Yf3-0006KD-CU
	for grub-devel@gnu.org; Sat, 14 Jun 2008 12:31:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:20794)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K7Yf0-0006Gd-1i
	for grub-devel@gnu.org; Sat, 14 Jun 2008 12:31:27 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1399844tia.10
	for <grub-devel@gnu.org>; Sat, 14 Jun 2008 09:31:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=9D3H6+qTZ0621PsW3tHiwYLWqQTOddUKIdd4/Cm/Zgc=;
	b=rlHbl9Odn8uxwsbfz5B1UVAicRpI31E7ipN4JCKDa1K7s1Rw1K7rFHneVSLYCkjGsr
	k2sZIYhJfcAogkL7B82XEj/TFcZn+/C51wgn5BgSNZ+XZD6OoYDhvtpDBo8fFRH30L2t
	p3YE3D3w+7JmTadbSZPqoiogW0oZos4b7SaA0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=tnmzGUu+J2kzcnHlsC0QcqldSxHKAiQCXvmdIvNJWfbb0y0Mkvd2g/JGVPfH6ETmHP
	BPiTeEeAfaVgy7OQtha2wZx3sQLoAxn3fy2hBRo4XtzYuum/h2Ur+rR7LMlfuMZG2Mgp
	oRFDsMs44qOMiMicWjOMM/gSt26T3vbf4NC6A=
Received: by 10.110.70.5 with SMTP id s5mr2803121tia.21.1213461083800;
	Sat, 14 Jun 2008 09:31:23 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 14 Jun 2008 09:31:23 -0700 (PDT)
Message-ID: <ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
Date: Sun, 15 Jun 2008 00:31:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080614113703.GA5636@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
	<20080614113703.GA5636@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Sat, 14 Jun 2008 16:31:41 -0000

On Sat, Jun 14, 2008 at 7:37 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Fri, Jun 13, 2008 at 03:08:44PM +0800, Bean wrote:
>> On Mon, Jun 2, 2008 at 11:41 PM, Bean <bean123ch@gmail.com> wrote:
>> > Hi,
>> >
>> > This patch move the elf program header to the beginning, it should
>> > solve the problem with coreboot.
>> >
>> > --
>> > Bean
>> >
>>
>> Any comment ?
>
> I don't have time to check atm, but please make sure it doesn't break
> ieee1275 support.

Hi,

I test it with olpc and it works. I don't have ppc, would someone check it ?

-- 
Bean


