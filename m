Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsIjf-0007v3-UP
	for mharc-grub-devel@gnu.org; Fri, 10 Apr 2009 11:33:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsIjc-0007tF-OO
	for grub-devel@gnu.org; Fri, 10 Apr 2009 11:33:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LsIjY-0007pd-7z
	for grub-devel@gnu.org; Fri, 10 Apr 2009 11:33:40 -0400
Received: from [199.232.76.173] (port=60724 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LsIjX-0007pP-Mp
	for grub-devel@gnu.org; Fri, 10 Apr 2009 11:33:35 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:25538)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LsIjX-00082G-15
	for grub-devel@gnu.org; Fri, 10 Apr 2009 11:33:35 -0400
Received: by ti-out-0910.google.com with SMTP id y8so812718tia.10
	for <grub-devel@gnu.org>; Fri, 10 Apr 2009 08:33:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=jYkoNNU18iolzM3akbsFgc87wVjHzc4y+u7P56aQcoA=;
	b=wu5Gg404Lf0zU1b0EAMioxPtVl1ZBqAIlIvi+ec+i5TPBguN4D1k6XkKoeymuINM2G
	EYOxvmn0l0/FQb8PuJwPEuxDNJ7+6GP0xjzuI2g62wW1Bsf1Sc+hUrgtooj3CRSS/S3F
	evbpXwygeRaiD4Kiin29/7tayJnj2eOYhzatE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=inh+nAsor2248phbmzEuPFmezyVaZEdjNnUnMPN54NBLWlSCwn3C4cLT54uukiVibI
	egVkrJpnrv6+aYsi6czt/D4TVBZJShsy9ETrr3qg4/n5X06awV5bdAZcdNdHOrh+VJaC
	3+ug+6+amw54Gch8iAhuD6WFzxsn4DwJ4Z8ek=
MIME-Version: 1.0
Received: by 10.110.2.2 with SMTP id 2mr5064764tib.2.1239377613039; Fri, 10 
	Apr 2009 08:33:33 -0700 (PDT)
In-Reply-To: <200904100826.10820.okuji@enbug.org>
References: <200904041830.27016.okuji@enbug.org>
	<200904070937.47193.okuji@enbug.org>
	<ca0f59980904062225o392401f0sf77a59c7a796bcfe@mail.gmail.com>
	<200904100826.10820.okuji@enbug.org>
Date: Fri, 10 Apr 2009 23:33:32 +0800
Message-ID: <ca0f59980904100833n32df1980k72606e048619de4f@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: no commit allowed under discussion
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
X-List-Received-Date: Fri, 10 Apr 2009 15:33:41 -0000

On Fri, Apr 10, 2009 at 7:26 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Tuesday 07 April 2009 14:25:53 Bean wrote:
>> On Tue, Apr 7, 2009 at 8:37 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
>> > On Tuesday 07 April 2009 01:43:17 Bean wrote:
>> >> On Sat, Apr 4, 2009 at 8:53 PM, Bean <bean123ch@gmail.com> wrote:
>> >> > On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji <okuji@enbug.org>
>> >
>> > wrote:
>> >> >> I've undone r2063, since we're still discussing how to / not to split
>> >> >> modules. Bean, you must respect teamwork. If you are unable to follow
>> >> >> such a fundamental rule, I will have to disable your permission.
>> >> >
>> >> > Hi,
>> >> >
>> >> > I thought the previous mail is about replacing grub_printf with
>> >> > grub_dprint, I'm ok with that. This patch has been in mail list for
>> >> > sometime, it is essential to get a working display in intel macs.
>> >>
>> >> Hi,
>> >>
>> >> How about this patch ? The split is necessary as it introduces new
>> >> command loadbios and fakebios that uses the fake_bios_data function,
>> >> and it would be ugly to put them all inside linux.c.
>> >
>> > Do you have any strong reason to make loadbios and fakebios separate? I
>> > think the overhead is negligible.
>>
>> Hi,
>>
>> loadbios and fakebios are sort of like hacks for the efi platform, I
>> think they shouldn't be placed in the linux loader. Also, by moving
>> the platform dependent code out, we can merge it with i386 generic
>> loader loader/i386/linux.c.
>
> I reviewed your patch again, and I confirmed that it was good. Thanks.

Hi,

Thanks, commit it now.

-- 
Bean


