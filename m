Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhrIk-0004Lu-Dj
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2011 17:23:50 -0500
Received: from [140.186.70.92] (port=47987 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhrIf-0004GU-Sy
	for grub-devel@gnu.org; Tue, 25 Jan 2011 17:23:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhrId-0000M5-Mg
	for grub-devel@gnu.org; Tue, 25 Jan 2011 17:23:45 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:44113)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhrId-0000Lj-JQ
	for grub-devel@gnu.org; Tue, 25 Jan 2011 17:23:43 -0500
Received: by iyj17 with SMTP id 17so6732368iyj.0
	for <grub-devel@gnu.org>; Tue, 25 Jan 2011 14:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=5hVu3cToQOJsdiHgQO+aXDop5bg6jzg4AuPPupWTolI=;
	b=pAIPcLOPs4JFL9MEaZmMYR3Dc+Fi16XBhIgy7dOMY5SGFOGCrGkDzRfHt9R1nfx6Pn
	L+E7ivFZzo6LKKVQxQyhUmWgw6CM0Yl7TrXG26s2WWxa5Zp8amc+hVZ9zvfeEzu3YFBp
	6r0d5UiFZJaIeOzKa1pllegsR6tzqoZkssu20=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=bjK2H5h7PB7eaMxYWYAlHwM52AhwPgAq2rB4VNyWY4utu1xtctwCCloGVDEs221HEd
	+1qhoxAgDvOYo/NV7g0n4HNdCnC6RsjPX/yY0jHJ+0P4oI1kcy9n7VbqIDObqC4iHU0j
	AAscIxG+EcK3XelcnXxRzMVWxXm+lpkbd7Wh4=
MIME-Version: 1.0
Received: by 10.231.173.67 with SMTP id o3mr7365634ibz.29.1295994222344; Tue,
	25 Jan 2011 14:23:42 -0800 (PST)
Received: by 10.231.35.129 with HTTP; Tue, 25 Jan 2011 14:23:42 -0800 (PST)
In-Reply-To: <4D3EC007.3060500@gmail.com>
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>
	<4D3DB112.2000008@gmail.com>
	<AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>
	<4D3DC48F.20906@gmail.com>
	<AANLkTim9Gv9pE27oqp0XExU9wG09Z=waJ3UqvEmLrwE+@mail.gmail.com>
	<AANLkTinbYuH4UapeAH0LsoxS12oaEL125DGb+zB4E1Fr@mail.gmail.com>
	<AANLkTi=Zpiqom5sB+1ZeoKT5Vt3xpAPdbtBv9aCCE0Ca@mail.gmail.com>
	<4D3EC007.3060500@gmail.com>
Date: Tue, 25 Jan 2011 23:23:42 +0100
Message-ID: <AANLkTi=SSPFtk+GuOkhzfRvbiNA0LpxFwFwqEBrH8NJe@mail.gmail.com>
From: Alberich de megres <alberich2k5@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB_THEME
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Jan 2011 22:23:49 -0000

I'm not sure it worked.
I only can see a black screen.

To test gfxmenu, can i use a dummy theme.txt like:

title-text: "Boot Menu"
title-font: "Helvetica Regular 18"
title-color: "40, 40, 40"

With only this lines, should I be able to see at least the title on the scr=
een?

How could i debug grub to see if there are any error while loading the them=
e?
(i'm using qemu to test it)

Thanks!


2011/1/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 01/25/2011 01:10 PM, Alberich de megres wrote:
>> Using gfxterm, is now booting with a 800x600 resolution.
>>
>> But i still could not change menu layout using a theme file:
>> http://www.gnu.org/software/grub/manual/html_node/Theme-file-format.html
>>
>> I put GRUB_THEME=3D/path/to/theme.txt on etc/default/grub file, did
>> grub-mkconfig but nothing happens, not even =C2=A0a single line is added=
 to
>> grub.cfg file referencing the theme.txt file.
>>
>>
> Usually means that you have 2 GRUBs in your system: in /usr and
> /usr/local and the one you launch is in /usr/local which uses
> /usr/local/etc/default/grub
>> Also i tried manually add set theme=3D/path/to/theme.txt and set
>> menuviewer=3Dgfxmenu + insmod gfxmenu, but it didn't worked.
>>
>>
> menuviewer variable isn't used anymore. Be sure to use path the way how
> GRUB sees it. Also check that all theme components are present. If even
> a single file is missing, the theme won't be loaded.
>> I'm using grub 1.99 rc1 (and also the bzr version).
>>
>> any suggestion?
>> thanks!!!
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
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
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

