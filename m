Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UDTvZ-0005lJ-8j
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2013 01:03:41 -0500
Received: from eggs.gnu.org ([208.118.235.92]:49957)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UDTvW-0005kg-65
	for grub-devel@gnu.org; Thu, 07 Mar 2013 01:03:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UDTvU-0002Eu-UI
	for grub-devel@gnu.org; Thu, 07 Mar 2013 01:03:38 -0500
Received: from mail-la0-x234.google.com ([2a00:1450:4010:c03::234]:56131)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UDTvU-0002Ej-Mi
	for grub-devel@gnu.org; Thu, 07 Mar 2013 01:03:36 -0500
Received: by mail-la0-f52.google.com with SMTP id fs12so74402lab.25
	for <grub-devel@gnu.org>; Wed, 06 Mar 2013 22:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=t+V+tBOvsOlud1hfxcH2SHrCwPU2azEDfcnsflCLrJ8=;
	b=ixX7Qw4f5arrUL5iQ0scBi4V4mTzgA9IqtEnKjEshVWBoX9NoFNEXjQ78K0+vsiNOX
	9myOFfUVWU9PzyoOcGsmem7+giGH0dRB0fbtfewAI5RwBAMufHOS/nA7fyj6uRTuvYl7
	YgEOjNvl4K4F+aTJ7JfcVg0ATHmRHuEBcS5diZ8l7sW+zXwn+6vVI8qM2vOIAlQB7lfV
	fFNfrctmGqAxNW+tiASLNaqK4X5viu+sddHDNgblX/Bayd7ZDEg91x6kIXbWQsYisXoo
	mziTQS4G1auDq55PUK6NOWhHCU+TDigojA2ysPfro2Awn9w0Gd8PFzNOIHk3/kK6b4UC
	74mg==
MIME-Version: 1.0
X-Received: by 10.112.43.38 with SMTP id t6mr8568653lbl.69.1362636215123; Wed,
	06 Mar 2013 22:03:35 -0800 (PST)
Received: by 10.112.138.227 with HTTP; Wed, 6 Mar 2013 22:03:34 -0800 (PST)
In-Reply-To: <2003250.qxhAB4PHaT@icedphoenix>
References: <2003250.qxhAB4PHaT@icedphoenix>
Date: Thu, 7 Mar 2013 10:03:34 +0400
Message-ID: <CAA91j0WSG-ytrpcmyxTXgtJFJtGWgRMncc_cKpoXh6rQ4xuZXw@mail.gmail.com>
Subject: Re: [PATCH] gfxterm: check elements' properties and hadle errors.
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::234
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
X-List-Received-Date: Thu, 07 Mar 2013 06:03:39 -0000

On Thu, Mar 7, 2013 at 8:22 AM, Vladimir Testov
<vladimir.testov@rosalab.ru> wrote:
>>This loses original OOM error if it was returned. May be make it return
>
>>true/false and check if grub_errno is set on false. Not sure.
>
>>
>
>>Do you have any real problem to solve? I wonder if these errors are
>
>>visible to user at all; if not, setting them does not really buy
>
>>anything.
>
>
> The original error is not beeing processed at all in the current state.
>
> So if we have error in global option or in component's name - the error is
> displayed.
>
> But if we have error in component's option - (in current state) nothing is
> displayed and the option is just beeing ignored.
>
> With this patch the error will be displayed in all cases.
>

Again - what problem are you trying to solve? I added unknown option
to theme element and it was loaded and displayed just fine. Why
aborting theme loading in this case is better?

>
>
> Andrey, maybe you should try to compile GRUB with the patch or read source
> code more carefully before making conclusions? Or should I sent you
> screenshot with displaying of the error? Or you just don't know how the
> theme file is beeing parsed?
>

May be you should be less hostile to simple questions? I take it you
are expert in GRUB2 themes. I'm not and I'm trying to learn. OK?

>
> Please, try to be more concrete. :)
>

You conveniently ignored comment about losing original error.

