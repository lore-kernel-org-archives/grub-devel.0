Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHjTC-00037F-KM
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 14:05:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHjTB-00036y-Uf
	for grub-devel@gnu.org; Sat, 12 Jul 2008 14:05:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHjTA-00036m-Ck
	for grub-devel@gnu.org; Sat, 12 Jul 2008 14:05:17 -0400
Received: from [199.232.76.173] (port=59847 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHjTA-00036j-7P
	for grub-devel@gnu.org; Sat, 12 Jul 2008 14:05:16 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:39693)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KHjT9-00011y-Cw
	for grub-devel@gnu.org; Sat, 12 Jul 2008 14:05:15 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1814707tia.10
	for <grub-devel@gnu.org>; Sat, 12 Jul 2008 11:05:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=uexaSHeb5lDou7g2/uido1y9Qtr3MHIYoqDJgbuIM8E=;
	b=YJ5cTVUh8HTWLOm+Qt7C95Is3k24iJoZ2jl26dcNIDVjdFLpiiN9lmbcnQqTMhHN+R
	/aykB2wDpv2uguV6nJJ4FkKHxMehCPvPIB5cX4IpjzAALREwuk5iwbAeYaj8sBTHiwik
	zaFC711EFD8e4exJ/sOdLaYcsEHAVtSmmo+SM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=mJnbUIug7S7Y7fHCtv+DY8Xge5658qcNONW9qTroz9xTiyZ58zVKmNLZGvbnGkGWhl
	FjssIqHbQ/iUg1eFhV6OXpvVv6V34piet+gvyz+I5Un57IkQinVRArO7NxdlMn8tcjhS
	NB3yKszYhmYV0XSuWXKH+vK4b2KqdmWYx0F8I=
Received: by 10.110.10.16 with SMTP id 16mr7303738tij.15.1215885913197;
	Sat, 12 Jul 2008 11:05:13 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 12 Jul 2008 11:05:13 -0700 (PDT)
Message-ID: <ca0f59980807121105u5bcf8c90n6a9229ca77013253@mail.gmail.com>
Date: Sun, 13 Jul 2008 02:05:13 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080712171052.GA29804@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
	<486FFD84.5000607@isaac.cedarswampstudios.org>
	<ca0f59980807052131s5ecaabb6ge04e1a0299d4fab0@mail.gmail.com>
	<487392C9.40208@isaac.cedarswampstudios.org>
	<ca0f59980807080931j158f133dpe08c964bf8e806d1@mail.gmail.com>
	<20080712144131.GE25455@thorin>
	<ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
	<ca0f59980807120826x59b20111sb5c126a922ab60f@mail.gmail.com>
	<20080712171052.GA29804@thorin>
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
X-List-Received-Date: Sat, 12 Jul 2008 18:05:18 -0000

On Sun, Jul 13, 2008 at 1:10 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Jul 12, 2008 at 11:26:25PM +0800, Bean wrote:
>> On Sat, Jul 12, 2008 at 11:16 PM, Bean <bean123ch@gmail.com> wrote:
>> >> Can you be more specific?  I thought grub was completely agnostic about Linux
>> >> parameters.
>> >
>> > In the parameter passed to linux kernel, there are fields for video
>> > adapter information, for example, frame buffer address, line length,
>> > etc. Normally, we don't have to worry about it, but in the case of
>> > efi, we must fill it in, as kernel can't detect the information
>> > properly.
>>
>> Hi,
>>
>> BTW, it's the real mode part of Linux kernel that takes care of such
>> job. It gathers video information by querying vbe. But in efi, we skip
>> the real mode part and jump to protected mode directly, so we must
>> also provide kernel with similar information that would be setup by
>> the real mode part.
>
> Ah, I suppose this explains why Linux crashes when we try to load it via
> grub-linuxbios (I reused the i386-pc loader when doing the port, unaware
> that this would be an issue).

Hi,

Here are the information gathered in real mode:

memory map information
video information
monitor information (edid)
hard disk information
perhaps more

The first two can be retrieved in grub, others are optional, kernel
can normally get the value itself.

Perhaps we can write a generic protected mode linux loader for i386.
Functions such as claiming memory, getting memory map and the like can
be wrapped in platform dependent call arch_xxx.

-- 
Bean


