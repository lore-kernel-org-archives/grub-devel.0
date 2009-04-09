Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrvA0-00046G-IX
	for mharc-grub-devel@gnu.org; Thu, 09 Apr 2009 10:23:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lrv9y-00043D-HW
	for grub-devel@gnu.org; Thu, 09 Apr 2009 10:23:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lrv9t-0003vX-ID
	for grub-devel@gnu.org; Thu, 09 Apr 2009 10:23:17 -0400
Received: from [199.232.76.173] (port=59140 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lrv9t-0003um-6d
	for grub-devel@gnu.org; Thu, 09 Apr 2009 10:23:13 -0400
Received: from rv-out-0708.google.com ([209.85.198.244]:3164)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1Lrv9s-0006lC-Oy
	for grub-devel@gnu.org; Thu, 09 Apr 2009 10:23:12 -0400
Received: by rv-out-0708.google.com with SMTP id f25so743625rvb.6
	for <grub-devel@gnu.org>; Thu, 09 Apr 2009 07:23:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=eErJe9y1YBNnKE0e//8Mbhr6oEo5KLefOJUHiWdmsxo=;
	b=VBckmr0fknbX3SjJqTb9Hfh17DxIrWxWgo8IFa7Rp6JWCU6g85K6ojdhEZJ1u3M5qd
	GD3fl2moyOQHLS9mso+EE65yNfk0Eccw6j+yr7MokpD/Fiy/sv5DmWkUaex4BK/ebbq8
	gm0dZh8G5Xo/CQcyV2uVc3xtr0/qqAKClhFp4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=CjoAqKhFgfqfnfStJy7ITkxeOcd2NsTYYmi9eRprkhold3FCFhITbRQCMeoRFkOdw5
	MGFAYYTEyLlF5gq4/2Yyuz14W4F2EHTLakAIlNZh+++eOk0wDSVPj01O7hgUjwMUumM5
	dB1eFClbFkO9f/QsgoXZHXSw9SUfkUBWQZzB4=
MIME-Version: 1.0
Received: by 10.142.133.19 with SMTP id g19mr898383wfd.116.1239286990615; Thu, 
	09 Apr 2009 07:23:10 -0700 (PDT)
In-Reply-To: <ca0f59980904062225o392401f0sf77a59c7a796bcfe@mail.gmail.com>
References: <200904041830.27016.okuji@enbug.org>
	<ca0f59980904040553l373bdd4blcec0379fd5af4de7@mail.gmail.com>
	<ca0f59980904060943v5a5dc23aj20086b88f653bb50@mail.gmail.com>
	<200904070937.47193.okuji@enbug.org>
	<ca0f59980904062225o392401f0sf77a59c7a796bcfe@mail.gmail.com>
Date: Fri, 10 Apr 2009 00:23:10 +1000
Message-ID: <48f46e890904090723p63dcf4cxedc7f3c347b9908@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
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
X-List-Received-Date: Thu, 09 Apr 2009 14:23:19 -0000

Hi,
It will be good to get this resolved and on SVN grub2 so people
(ubuntuforums) can build for Apple efi with the latest 'hacks'
(fakebios, loadbios etc) found necessary in testing. Particlarly
Xserve which requires efi boot.


On 4/7/09, Bean <bean123ch@gmail.com> wrote:
> On Tue, Apr 7, 2009 at 8:37 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
>> On Tuesday 07 April 2009 01:43:17 Bean wrote:
>>> On Sat, Apr 4, 2009 at 8:53 PM, Bean <bean123ch@gmail.com> wrote:
>>> > On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji <okuji@enbug.org>
>> wrote:
>>> >> I've undone r2063, since we're still discussing how to / not to split
>>> >> modules. Bean, you must respect teamwork. If you are unable to follow
>>> >> such a fundamental rule, I will have to disable your permission.
>>> >
>>> > Hi,
>>> >
>>> > I thought the previous mail is about replacing grub_printf with
>>> > grub_dprint, I'm ok with that. This patch has been in mail list for
>>> > sometime, it is essential to get a working display in intel macs.
>>>
>>> Hi,
>>>
>>> How about this patch ? The split is necessary as it introduces new
>>> command loadbios and fakebios that uses the fake_bios_data function,
>>> and it would be ugly to put them all inside linux.c.
>>
>> Do you have any strong reason to make loadbios and fakebios separate? I
>> think
>> the overhead is negligible.
>
> Hi,
>
> loadbios and fakebios are sort of like hacks for the efi platform, I
> think they shouldn't be placed in the linux loader. Also, by moving
> the platform dependent code out, we can merge it with i386 generic
> loader loader/i386/linux.c.
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Cros (pxw)


