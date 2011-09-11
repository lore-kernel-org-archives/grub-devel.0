Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R2rES-0006Ua-Cs
	for mharc-grub-devel@gnu.org; Sun, 11 Sep 2011 17:06:28 -0400
Received: from eggs.gnu.org ([140.186.70.92]:37197)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <b3no.gamedev@googlemail.com>) id 1R2rEQ-0006US-BQ
	for grub-devel@gnu.org; Sun, 11 Sep 2011 17:06:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <b3no.gamedev@googlemail.com>) id 1R2rEO-0005NH-1B
	for grub-devel@gnu.org; Sun, 11 Sep 2011 17:06:26 -0400
Received: from mail-yi0-f41.google.com ([209.85.218.41]:33223)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <b3no.gamedev@googlemail.com>) id 1R2rEN-0005Mz-TF
	for grub-devel@gnu.org; Sun, 11 Sep 2011 17:06:23 -0400
Received: by yic24 with SMTP id 24so2340625yic.0
	for <grub-devel@gnu.org>; Sun, 11 Sep 2011 14:06:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=bNa2IGziXo3wNvqHz+CWZSuKmNbAtOqxOuUW1Ov6orI=;
	b=BlHfKas8vek4JId2w9C+DvWnMqZBxvP/3C4ItWhhoGJUe2fZBbKhPTESDSy1VEzeBN
	pVZZra/12OB4povtuTd5MTP39xBRSJ7bVY/YsWLXM+iFvLDkvqbw/FrRjSbpkHMYGZW6
	tLm7ds3PhF07z94wQGfGR1iT7I7eKeqai0+tc=
MIME-Version: 1.0
Received: by 10.42.157.199 with SMTP id e7mr1036256icx.290.1315775181941; Sun,
	11 Sep 2011 14:06:21 -0700 (PDT)
Sender: b3no.gamedev@googlemail.com
Received: by 10.42.240.73 with HTTP; Sun, 11 Sep 2011 14:06:21 -0700 (PDT)
In-Reply-To: <4E6D0D26.9000106@gmail.com>
References: <CAKw11hpSt1M+9j=3jjCmN=4SiE6w2eoDqPR24yL7=PgputP-pg@mail.gmail.com>
	<4E6D0D26.9000106@gmail.com>
Date: Sun, 11 Sep 2011 23:06:21 +0200
X-Google-Sender-Auth: ow6rLyOth_4nhIa8mVOQ2pfypFs
Message-ID: <CAKw11hpG5-eOwE2KtL_WgFV0RccJ2FEMN4KjGh+OfRETt9DPHg@mail.gmail.com>
Subject: Re: Gfxmenu does not work for me
From: Bernard Kolobara <bernard.kolobara@fer.hr>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.218.41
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
X-List-Received-Date: Sun, 11 Sep 2011 21:06:27 -0000

Thank you.
"terminal_output gfxterm" did it.

I could nowhere find up to date documentation for the grub.cfg file.
Can you recommend some resources? Also for the theming file?

2011/9/11 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 11.09.2011 21:22, Bernard Kolobara wrote:
>> Hello,
>>
>> I downloaded the latest GRUB source from the Bazaar today and compiled
>> it for the i686-pc platform.
>> I installed grub on a NTFS formatted USB flash drive with:
>>
>> grub-install --no-floppy --boot-directory=3D/media/USB /dev/sdb
>> (this takes 100x more time than installing to a fat32 USB)
>>
>> After that I got grub to boot without grub.cfg
>>
>> I tried Colin Bennett's grub.cfg file from here:
>>
>> http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz
>>
> Format for old version. New ones are under
> http://download.savannah.nongnu.org/releases/grub-extras/
>> with all the themes/fonts.
>>
>> But after booting grub complains about not having the pc.mod file and
>> boots into the standard UI.
>>
>> Here is the grub.cfg:
>>
>> insmod pc
>> insmod biosdisk
> both of above useless
>> insmod font
>> insmod vbe
>> insmod gfxterm
>> insmod videotest
>> insmod tga
>> insmod png
>> insmod gfxmenu
>>
>> menuviewer=3D"gfxmenu"
> useless
>> gfxmode=3D"640x480"
>>
>> theme=3D"/grub/themes/ubuntu1/theme.txt"
>>
>> gfxterm_font=3D"Fixed Regular 12"
>>
> missing "terminal_output gfxterm"
>> timeout=3D8
>> default=3D"3"
>> fallback=3D"2 1"
>>
>> menuentry "OpenSUSE" --cl
>> .....
>> .....
>>
>> loadfont /grub/fonts/10x20.pf2
>> loadfont /grub/fonts/4x6.pf2
>> .....
>>
>> What am I doing wrong?
>
>> Regards, Bernard.
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

