Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIck7-0003Ss-Oa
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 07:38:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38477)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YIck4-0003PP-Sq
	for grub-devel@gnu.org; Tue, 03 Feb 2015 07:38:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YIck3-0003vE-M2
	for grub-devel@gnu.org; Tue, 03 Feb 2015 07:38:08 -0500
Received: from mail-wi0-x233.google.com ([2a00:1450:400c:c05::233]:33803)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YIck3-0003v2-FZ
	for grub-devel@gnu.org; Tue, 03 Feb 2015 07:38:07 -0500
Received: by mail-wi0-f179.google.com with SMTP id l15so21458048wiw.0
	for <grub-devel@gnu.org>; Tue, 03 Feb 2015 04:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=ZfTO95r9fd/FU0jFjgXRqqg0+1V7/B7CiCKdBlcF8Lg=;
	b=ONWqL4fPpzREXczglbAtxdwL1IQ1hpQJA/ssB2fxrOP/RDqpZZrFb8y7HChLMJo4Q1
	n8rhsV+hHsEFPnwwIvt1Ts9YLiEKSF7OOFg90fYZ7s7lqZWReCWSEA7k5Kq0CvrGeFcb
	LIBAJ3rufJJP9hEHZLZ5z8OTUYfc/XG//3OjtcYbQjfA4fFrqSMWrbcGs7AAVK1Ez2xa
	rqXh3hwjYRkX/Ve5SxrFl4xVs6zWjopr3OsFhI8ef3BrGOiKv0IWLKOpdIKuMV8vpnLu
	ay3ON2isqaM6KNkZnzHNssmDGfxafuVlAGSZJx7N8kOdrliRxwHTEGEW9PXDf46G0XSy
	NMtQ==
MIME-Version: 1.0
X-Received: by 10.194.23.6 with SMTP id i6mr52246226wjf.26.1422967086769; Tue,
	03 Feb 2015 04:38:06 -0800 (PST)
Received: by 10.194.153.132 with HTTP; Tue, 3 Feb 2015 04:38:06 -0800 (PST)
In-Reply-To: <20150203122714.GU4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
	<20150201105112.GO4278@bivouac.eciton.net>
	<CAN9vWDLET8ef2hUL01yeQ__CvpQWxJ-xvxL9uy=qbd-1hsJO0A@mail.gmail.com>
	<20150201123253.GP4278@bivouac.eciton.net>
	<CAN9vWD+3N73iaD6n2rYaEp-mWrKJkbxk2WJXz7MC-NXXLd9OCg@mail.gmail.com>
	<CAN9vWDKgz5p9xqK3q9+f=Yz4JuSg-6L0uw9dMrutkFUTjyW+Ng@mail.gmail.com>
	<20150203122714.GU4278@bivouac.eciton.net>
Date: Tue, 3 Feb 2015 13:38:06 +0100
Message-ID: <CAN9vWDKHpP7cP9EMULu6XMkjgTtgjiWSQoAHZREH1dV+N5OjAg@mail.gmail.com>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::233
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
X-List-Received-Date: Tue, 03 Feb 2015 12:38:09 -0000

Hi,

I guess with "get in touch offline" you mean via IM?
What kind of setup annoys you? The repo is compile-able outside my build system.
I guess this is related to picking the new features, because the bug I
reported should be reproduce-able with the mainline branch(u should
get the error at runtime then).

Michael

On Tue, Feb 3, 2015 at 1:27 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> Hi Michael,
>
> Sorry for delay - travelling back from FOSDEM, then catching up on
> work.
>
> On Tue, Feb 03, 2015 at 08:26:58AM +0100, Michael Zimmermann wrote:
>> I reverted his commits and compiled using O3 and it worked, but: I get
>> the same error on runtime:
>>
>> relocation 0x2f is not implemented yet
>> Aborted. Press any key to exit.bdev_dec_ref:242: last ref,
>>
>> So I guess the upstream GRUB is affected, too the error just happens
>> at runtime.
>
> I had a look at your tree. There's some interesting stuff in there,
> like the U-Boot framebuffer and the touchscreen support.
>
> However, the way the repo is currently set up makes it very difficult
> for me to look at it for debugging. If you would be willing to take
> the time to clean it up for easier tracking against upstream, get in
> touch offline and I can provide some pointers about how to do that.
> (It would make your own life easier as well.)
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

