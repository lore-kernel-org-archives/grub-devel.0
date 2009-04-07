Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lr3ow-0003ey-Sg
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 01:26:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lr3ov-0003eJ-If
	for grub-devel@gnu.org; Tue, 07 Apr 2009 01:26:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lr3op-0003Zj-Vz
	for grub-devel@gnu.org; Tue, 07 Apr 2009 01:26:00 -0400
Received: from [199.232.76.173] (port=41309 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lr3op-0003ZY-Sf
	for grub-devel@gnu.org; Tue, 07 Apr 2009 01:25:55 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:17183)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lr3op-0007yJ-5w
	for grub-devel@gnu.org; Tue, 07 Apr 2009 01:25:55 -0400
Received: by ti-out-0910.google.com with SMTP id y8so2022105tia.10
	for <grub-devel@gnu.org>; Mon, 06 Apr 2009 22:25:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Unv0xHbJq2EcE+X9sxi8bD/2aj18Kwg3WLBzyTMpleA=;
	b=DizwWgLj7xlb3KTlcFhsz+F6XevqEPI25er/O0LaFCgCcZXwZaiuIYmNj8HalX2yGB
	dqsiHdSLlXM3IgmJJwTKhUe3E+Gy5XeB9IiC1J3nU6jS0dxbNs7fqbicIdnPHLYMxK5u
	+ScDlzsYuBfFB7S/DYvze/zHTxkdBAU6MRj+4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=kFElK4TEQFUljWVSZZydUTNon3HAQL6ALQuMKS6KVpxfv2CXkNY0x1GssKNR1FGXkO
	f+I6V8A76le+HojjhnWBDlM7c8PUdgn3eMz0t7UHJfmdLRGx0ZusHAEASY61psa2etQo
	LxmZFv+fzfAI8ZsI4XuBMpyaSMacFPhaBDewc=
MIME-Version: 1.0
Received: by 10.110.50.19 with SMTP id x19mr7569494tix.42.1239081953157; Mon, 
	06 Apr 2009 22:25:53 -0700 (PDT)
In-Reply-To: <200904070937.47193.okuji@enbug.org>
References: <200904041830.27016.okuji@enbug.org>
	<ca0f59980904040553l373bdd4blcec0379fd5af4de7@mail.gmail.com>
	<ca0f59980904060943v5a5dc23aj20086b88f653bb50@mail.gmail.com>
	<200904070937.47193.okuji@enbug.org>
Date: Tue, 7 Apr 2009 13:25:53 +0800
Message-ID: <ca0f59980904062225o392401f0sf77a59c7a796bcfe@mail.gmail.com>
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
X-List-Received-Date: Tue, 07 Apr 2009 05:26:02 -0000

On Tue, Apr 7, 2009 at 8:37 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Tuesday 07 April 2009 01:43:17 Bean wrote:
>> On Sat, Apr 4, 2009 at 8:53 PM, Bean <bean123ch@gmail.com> wrote:
>> > On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji <okuji@enbug.org>
> wrote:
>> >> I've undone r2063, since we're still discussing how to / not to split
>> >> modules. Bean, you must respect teamwork. If you are unable to follow
>> >> such a fundamental rule, I will have to disable your permission.
>> >
>> > Hi,
>> >
>> > I thought the previous mail is about replacing grub_printf with
>> > grub_dprint, I'm ok with that. This patch has been in mail list for
>> > sometime, it is essential to get a working display in intel macs.
>>
>> Hi,
>>
>> How about this patch ? The split is necessary as it introduces new
>> command loadbios and fakebios that uses the fake_bios_data function,
>> and it would be ugly to put them all inside linux.c.
>
> Do you have any strong reason to make loadbios and fakebios separate? I think
> the overhead is negligible.

Hi,

loadbios and fakebios are sort of like hacks for the efi platform, I
think they shouldn't be placed in the linux loader. Also, by moving
the platform dependent code out, we can merge it with i386 generic
loader loader/i386/linux.c.

-- 
Bean


