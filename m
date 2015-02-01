Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHtlA-0007j1-Dk
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2015 07:36:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43150)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHtl6-0007e3-Mm
	for grub-devel@gnu.org; Sun, 01 Feb 2015 07:36:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHtl5-0005b3-HF
	for grub-devel@gnu.org; Sun, 01 Feb 2015 07:36:12 -0500
Received: from mail-we0-x22f.google.com ([2a00:1450:400c:c03::22f]:61119)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHtl5-0005az-Ap
	for grub-devel@gnu.org; Sun, 01 Feb 2015 07:36:11 -0500
Received: by mail-we0-f175.google.com with SMTP id p10so34532176wes.6
	for <grub-devel@gnu.org>; Sun, 01 Feb 2015 04:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=69Vc1P51oyUwnb3Mydz3cpxemn/pLJdDTGhCkMqQTrw=;
	b=Ats8/AKknil+R0Np+XOT24XoMISVb5j/OJaaO+yDG6nvY/+CqB+s9VGncocb9khbyK
	wtIHmvVdzJsEG8VelKomguEO7kGj+bJF1catnfKc6/qTP2PYNyCe+iTSmohNnBznp75n
	2gLvb8aLL0sHvglvqNvlIXtIQvYQX4UGjlkh7F27PWK56F4Z3lxSQ7LHimtduR8/TiYH
	84U1r9ihGvYwwU6I0aJZXF+Y2+W3Rz5YG1jRLd0QxRdItGoYVdi0CCgnQkEGF6De501P
	F6eIeWAzP8CPlCXdRl46ZvLNnikUZPkDd2nYf/FNaInY5IqsXrmo8ZaHUlqmxrgBN6Wt
	w42A==
MIME-Version: 1.0
X-Received: by 10.194.24.103 with SMTP id t7mr32352126wjf.15.1422794170625;
	Sun, 01 Feb 2015 04:36:10 -0800 (PST)
Received: by 10.194.153.132 with HTTP; Sun, 1 Feb 2015 04:36:10 -0800 (PST)
In-Reply-To: <20150201123253.GP4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
	<20150201105112.GO4278@bivouac.eciton.net>
	<CAN9vWDLET8ef2hUL01yeQ__CvpQWxJ-xvxL9uy=qbd-1hsJO0A@mail.gmail.com>
	<20150201123253.GP4278@bivouac.eciton.net>
Date: Sun, 1 Feb 2015 13:36:10 +0100
Message-ID: <CAN9vWD+3N73iaD6n2rYaEp-mWrKJkbxk2WJXz7MC-NXXLd9OCg@mail.gmail.com>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22f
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
X-List-Received-Date: Sun, 01 Feb 2015 12:36:15 -0000

Oh sry, I totally forgot that I picked patches for mkimage.
That's the point is where I started forking grub to add Ian's patches:
https://github.com/grub4android/grub/commits/master?page=7

On Sun, Feb 1, 2015 at 1:32 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> On Sun, Feb 01, 2015 at 12:43:40PM +0100, Michael Zimmermann wrote:
>> mkimage:
>> grub-mkimage -c load.cfg -O arm-uboot -o uboot.img -d ./grub-core -T
>> 0x89000000 m list of modules
>
> Ok, so that command line tells me you are not using a plain upstream
> grub, but have added Ian Campbell's patches to relocate the image base
> address at mkimage time:
> http://lists.gnu.org/archive/html/grub-devel/2013-12/msg00421.html
> (This would have been useful to mention up front.)
>
> Did you get this source code from somewhere, or have you applied it
> yourself to a current version?
>
>> I add these cflags to get static tools(mkimage etc). If I remove it I
>> get the same result.
>
> OK.
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

