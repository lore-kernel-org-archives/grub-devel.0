Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cC8yw-0007xJ-Rh
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2016 12:47:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55086)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cC8yv-0007wV-2c
	for grub-devel@gnu.org; Wed, 30 Nov 2016 12:47:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cC8yr-0005Sn-V4
	for grub-devel@gnu.org; Wed, 30 Nov 2016 12:47:45 -0500
Received: from mail-wj0-f179.google.com ([209.85.210.179]:33722)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1cC8yr-0005SE-OA
	for grub-devel@gnu.org; Wed, 30 Nov 2016 12:47:41 -0500
Received: by mail-wj0-f179.google.com with SMTP id xy5so182482730wjc.0
	for <grub-devel@gnu.org>; Wed, 30 Nov 2016 09:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=b1N1FDS9ptChOosUsqC6CwDyO1+ZIViC9ZTp1N4DiNY=;
	b=zxEDNvbfoNmjrwcDQuIKwXscm7AOQ0HWagwPesbsNGC3Ze3l/jB9bZipztZrpQ0sbT
	x572/boabVqKz9x7TLvY78qoWXOgsAzjv1Bl3+xNDO9KoIUmwhqxeOw97rCu1dQTQStl
	APg7tTKGEIpHaS7S1lrrmmvMEkPjgb9wyAUgLrcy0uKvpRbxXAnEtkZqkg1T9192Z+05
	0MQ9AueYpzOpgjxnjIalEjd8duZpQMCET1wEvhD5Y7kZ+EMNKWoJ1khSMTEfkpKmg8b7
	X+fE8GpQXUYlQAytXnYFnUgTk6AUjOLPee2FxvFjE+VTaPy+w3qCMGROvyV5dhfr2CAM
	Du1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=b1N1FDS9ptChOosUsqC6CwDyO1+ZIViC9ZTp1N4DiNY=;
	b=T+saGtYQWLHjgRaB/nC5IC7c9vwpnWBNmCGbUhKp4ajQWMovJnDHkTkFz7C8L/omju
	poAi1j6j0EVhnFKj7XYH1tzGsrtmkPU3Lt/PaOjhjl0kmPS73wJhIILK2wIZ0s9g1Yex
	9f1ZleeBbm7e6ydBan7E8+dz0ebikn3R3p9DvJP/iGsIQtrBPPot3hzst/2mS2XMxHRL
	cLPynVngNcVsrW4AzR23GL+00rfbMrXkkV4jONRojgDSoQoZ4MV9nmJW7rrU8PjhrY2Q
	R54e8uZhkg/PcyBeGRk5nPYB4WBIEU+BLBpByRz455xg79dxhoL6JjF0dbSVu/Ins9mj
	WJzw==
X-Gm-Message-State: AKaTC03mzUVEN46ax/uvE+TvkY8f5yjLKPqoNefcfRbvHSEhcufYM7O+2b7rqN9uqtpL8+NcMnbl0Dgp1fU4Ag==
X-Received: by 10.194.90.231 with SMTP id bz7mr28395982wjb.35.1480528000333;
	Wed, 30 Nov 2016 09:46:40 -0800 (PST)
MIME-Version: 1.0
Received: by 10.80.154.97 with HTTP; Wed, 30 Nov 2016 09:46:39 -0800 (PST)
In-Reply-To: <fbbde8fc-b752-d9a5-6207-e71e0f8596ae@gmail.com>
References: <CAEYzJUF9YiYaq+Gyecx87hU3j_rhKy4GVA7XqVe0RqeMR15guQ@mail.gmail.com>
	<fbbde8fc-b752-d9a5-6207-e71e0f8596ae@gmail.com>
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Wed, 30 Nov 2016 18:46:39 +0100
Message-ID: <CAEYzJUHoQpSxWaDBmba4XrTe5diG-Gq+iKzEuzs8UGPzkpH14w@mail.gmail.com>
Subject: Re: GRUB stdint.h is "leaky"
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.210.179
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Nov 2016 17:47:46 -0000

On 30 November 2016 at 17:54, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 30.11.2016 18:42, Bj=C3=B8rn Forsman =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> Hi all,
>>
>> I noticed that grub-core/lib/posix_wrap/stdint.h leaks symbols. It
>> pulls in <sys/types.h>, which in turn pulls in <grub/misc.h>. And that
>> is how we end up with symbols like "grub_printf" from stdint.h.
>
> What exact problem does it cause?

It just feels sloppy. I was purging some dependencies from a source
file and thought I had fixed it all (by only depending on <stdint.h>),
but later found out I had some "grub_printf" in there even though I
didn't pull in any GRUB headers. In other words, it makes writing code
which cares for it's dependencies more error prone.

Best regards,
Bj=C3=B8rn Forsman

