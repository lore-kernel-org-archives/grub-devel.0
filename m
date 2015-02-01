Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHswN-0004HV-9t
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2015 06:43:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38741)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHswJ-0004FM-Ex
	for grub-devel@gnu.org; Sun, 01 Feb 2015 06:43:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHswI-0007R1-D7
	for grub-devel@gnu.org; Sun, 01 Feb 2015 06:43:43 -0500
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:46752)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHswI-0007Qv-6d
	for grub-devel@gnu.org; Sun, 01 Feb 2015 06:43:42 -0500
Received: by mail-wi0-f175.google.com with SMTP id fb4so11287588wid.2
	for <grub-devel@gnu.org>; Sun, 01 Feb 2015 03:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=bRTQ4y4kt2UK2ofoOohEp0j8fabhFSXCXkwUiy4mRgE=;
	b=QgPuO/wHQI4Yxt4QqmjdtEllHaEulQ9F8YnOyR+yxZyH4kzEp9cNhDQMSF5gnHnxTn
	UiZEfmCt/ePYquhKDr147WMnYTcMMbWqudfgieeaEjA/JNh1uf0VrammJFgY4lwzaoX2
	W4PFPXhaF3HJS2JvKTXTN23HRErXATK+WIKikAEXb3e58+h/K6eaK9t1qGZn9qWKb57v
	S32v3478/CUa8TTJqTa9U1ZXJlwxje7sFkg/XvXuiH5OfSZ62Ib8yxjzrotFPfpGeuFd
	aD8zrYew1QU3bPqAMO88SOJAYeUXmmAjQL3HiILAPYl5V3dvGIHjHZirtn406dzL/5Wz
	ZtqA==
MIME-Version: 1.0
X-Received: by 10.194.23.6 with SMTP id i6mr31160436wjf.26.1422791020717; Sun,
	01 Feb 2015 03:43:40 -0800 (PST)
Received: by 10.194.153.132 with HTTP; Sun, 1 Feb 2015 03:43:40 -0800 (PST)
In-Reply-To: <20150201105112.GO4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
	<20150201105112.GO4278@bivouac.eciton.net>
Date: Sun, 1 Feb 2015 12:43:40 +0100
Message-ID: <CAN9vWDLET8ef2hUL01yeQ__CvpQWxJ-xvxL9uy=qbd-1hsJO0A@mail.gmail.com>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22f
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
X-List-Received-Date: Sun, 01 Feb 2015 11:43:44 -0000

mkimage:
grub-mkimage -c load.cfg -O arm-uboot -o uboot.img -d ./grub-core -T
0x89000000 m list of modules

I add these cflags to get static tools(mkimage etc). If I remove it I
get the same result.

On Sun, Feb 1, 2015 at 11:51 AM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> On Sat, Jan 31, 2015 at 01:00:29PM +0100, Michael Zimmermann wrote:
>> The configure line:
>> ./configure --host arm-linux-gnueabihf CFLAGS='-static-libgcc
>> -Wl,-static' TARGET_CFLAGS='-O3'
>>
>> My compiler is gcc-linaro-arm-linux-gnueabihf-4.9-2014.09 (
>> http://releases.linaro.org/14.09/components/toolchain/binaries )
>
> Hmm, I am unable to reproduce this, using the same toolchain and those
> options to configure.
>
> How are you invoking mkimage?
>
> (And why are you adding those additional CFLAGS.)
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

