Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhhjN-00068v-3z
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2011 07:10:41 -0500
Received: from [140.186.70.92] (port=38280 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhhjK-00066c-UY
	for grub-devel@gnu.org; Tue, 25 Jan 2011 07:10:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhhjJ-0005Uk-P9
	for grub-devel@gnu.org; Tue, 25 Jan 2011 07:10:38 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:48485)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhhjJ-0005Ug-Hp
	for grub-devel@gnu.org; Tue, 25 Jan 2011 07:10:37 -0500
Received: by iwn40 with SMTP id 40so6151459iwn.0
	for <grub-devel@gnu.org>; Tue, 25 Jan 2011 04:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=NEW/jtbGp966iyT7oJ06zKgoJ7EYesrgnbVagFEuSrE=;
	b=MckUgrSjjBt3QyqgesFcdN6rSz6B1zCx8IbDwXMChq6KZfDtKyyy2xsvPgrNbi02eC
	u/BStrDZDNiqy9YdGvVNPwWANvesw4rB3X/MXqoYjYvGQJIGNMeRDI5jYR24cnmy3mjN
	luAWAADTVTw0z6hNbyIiyJZAkd9caZq/65uME=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=LsTYxzksBF8HDKvt6gy5TO2eib0MNfNpmVZsQGyc1rUItmLsLKiPGGP6XXR4bCAIki
	pG0k1lm9WLEzLUqWA9twjeTY0953lEiQHXANq5mlaA0+r9TthzACD2riq+A2cQiMG3ci
	NadMMqAPUQNybFEKtqLowzGzV0lD0t8lpYS6o=
MIME-Version: 1.0
Received: by 10.231.31.131 with SMTP id y3mr6439736ibc.179.1295957436717; Tue,
	25 Jan 2011 04:10:36 -0800 (PST)
Received: by 10.231.35.129 with HTTP; Tue, 25 Jan 2011 04:10:36 -0800 (PST)
In-Reply-To: <AANLkTinbYuH4UapeAH0LsoxS12oaEL125DGb+zB4E1Fr@mail.gmail.com>
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>
	<4D3DB112.2000008@gmail.com>
	<AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>
	<4D3DC48F.20906@gmail.com>
	<AANLkTim9Gv9pE27oqp0XExU9wG09Z=waJ3UqvEmLrwE+@mail.gmail.com>
	<AANLkTinbYuH4UapeAH0LsoxS12oaEL125DGb+zB4E1Fr@mail.gmail.com>
Date: Tue, 25 Jan 2011 13:10:36 +0100
Message-ID: <AANLkTi=Zpiqom5sB+1ZeoKT5Vt3xpAPdbtBv9aCCE0Ca@mail.gmail.com>
From: Alberich de megres <alberich2k5@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Tue, 25 Jan 2011 12:10:40 -0000

Using gfxterm, is now booting with a 800x600 resolution.

But i still could not change menu layout using a theme file:
http://www.gnu.org/software/grub/manual/html_node/Theme-file-format.html

I put GRUB_THEME=/path/to/theme.txt on etc/default/grub file, did
grub-mkconfig but nothing happens, not even  a single line is added to
grub.cfg file referencing the theme.txt file.

Also i tried manually add set theme=/path/to/theme.txt and set
menuviewer=gfxmenu + insmod gfxmenu, but it didn't worked.

I'm using grub 1.99 rc1 (and also the bzr version).

any suggestion?
thanks!!!

