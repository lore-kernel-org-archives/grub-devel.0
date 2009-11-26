Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDUlt-0006Jt-O4
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2009 22:11:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDUls-0006Jb-C7
	for grub-devel@gnu.org; Wed, 25 Nov 2009 22:11:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDUln-0006GG-Q8
	for grub-devel@gnu.org; Wed, 25 Nov 2009 22:11:52 -0500
Received: from [199.232.76.173] (port=34686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDUln-0006G5-Kk
	for grub-devel@gnu.org; Wed, 25 Nov 2009 22:11:47 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:63753)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tumashu@gmail.com>) id 1NDUln-0002qY-Er
	for grub-devel@gnu.org; Wed, 25 Nov 2009 22:11:47 -0500
Received: by pwi9 with SMTP id 9so259110pwi.26
	for <grub-devel@gnu.org>; Wed, 25 Nov 2009 19:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=0V/zoxgPKidjV/X+Miinnynu9+PzGBLREfkyAUA8KAo=;
	b=a+tClbEGfyGHNny41UVbXvqEOYv59F7G3ErkQ6P9iPAcH7FnhzBY6AuIMURWPwuIp2
	y+Q0MuuQWHw2akB/m+hRWB1AcL97jpxzxuqS90Q3141PQuInjwZlHyg3C/krSo6kItdk
	bO62evr6FwhORS/KyOkP7ejOr+Iziw48HoxUI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=fpF1stn2J52Z1qBPoDJAvwG1QlU5+GjlWExrepLdqhaqoDBLu/TN++4qygL9UH9Apd
	BheLV2H4KOTsdQufffJceQATHZ8Gbj3TY27my0zt7ZqzjP5WJk4dkxuXDfJxc7FacrWt
	xqUSQ/pDtNzgueLQ5epm4FUFo8MldiSGeFJ2g=
MIME-Version: 1.0
Received: by 10.143.153.29 with SMTP id f29mr855189wfo.294.1259205104451; Wed, 
	25 Nov 2009 19:11:44 -0800 (PST)
In-Reply-To: <a5d587fb0911250804u7e45508y3c0d2725302489a3@mail.gmail.com>
References: <20091124121027.GA317@thorin> <20091124110646.42f051d6@svelte>
	<4B0C3762.9000700@gmail.com> <20091124232059.GA5332@thorin>
	<a5d587fb0911250101s53a34ccbo7d681ab6a74f3248@mail.gmail.com>
	<4B0D07BB.9060400@gmail.com>
	<a5d587fb0911250312v5683a19bjbfe14535c73d345b@mail.gmail.com>
	<4B0D16D1.70300@gmail.com>
	<86dc1cfc0911250557i71443457mafb50aaf54cf389d@mail.gmail.com>
	<a5d587fb0911250804u7e45508y3c0d2725302489a3@mail.gmail.com>
Date: Thu, 26 Nov 2009 11:11:44 +0800
Message-ID: <86dc1cfc0911251911s3bee2632qf05426011fb07358@mail.gmail.com>
From: feng shu <tumashu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fonts for gfxmenu, help needed
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Nov 2009 03:11:52 -0000

2009/11/26 Michal Suchanek <hramrach@centrum.cz>:
> 2009/11/25 feng shu <tumashu@gmail.com>:
>> 2009/11/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
>>> Michal Suchanek wrote:
>
>>>>
>>>> Also if worse comes to worst Indic, Arabic or Hebrew can be feasibly
>>>> written in Latin, Chinese cannot.
>>>>
>>> pinyin. I know it's disagreable to read for native speakers, but it's
>>> similar for Arabic.
>>
>> show grub menu with pinyin? =C2=A0it is very very stupid.
>>
>
> I guess most people in Europe simply don't understand that pinyin is
> unreadable.
>
> Fortunately, displaying Chinese characters should be well within the
> capabilities of current gfxterm although the font is likely poor
> quality.

you can find ttf fonts : wqy-zenhei and wqy-microhei

http://sourceforge.net/projects/wqy/files/

>
> Any testers who can tell the difference between commonly used Chinese
> fonts and GNU Unifont are welcome.
>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


