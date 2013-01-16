Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TvXxY-0002yN-9a
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2013 13:43:36 -0500
Received: from eggs.gnu.org ([208.118.235.92]:45994)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvXxT-0002u7-MC
	for grub-devel@gnu.org; Wed, 16 Jan 2013 13:43:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvXxR-0004SL-9P
	for grub-devel@gnu.org; Wed, 16 Jan 2013 13:43:31 -0500
Received: from mail-vc0-f173.google.com ([209.85.220.173]:50343)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvXxR-0004SD-5Q
	for grub-devel@gnu.org; Wed, 16 Jan 2013 13:43:29 -0500
Received: by mail-vc0-f173.google.com with SMTP id fl15so1677874vcb.32
	for <grub-devel@gnu.org>; Wed, 16 Jan 2013 10:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=ThKQerTknTHs3XrjNuckp4CZsPEEmWhLKSlszK+x3zg=;
	b=gMoiZunfnHKDHFIMX3mySRi9aiksuTxIqAcMN37BSy8wMbnOvq0wF2ltxAylY4nNG7
	1QWSjTGZd2iuF/44Njt91v38qOiyoOCYiaPTUmxFfq/0s/p4+XJZx9XFrA8IlDtLIFFW
	0CXkouJD22YHVDBkCRFclKQI/mbGxNYfnZc21TyPOUNc9TgIz8O+/u/c0fy2iF9vdf6y
	CstpZrWKxsAuSX6XRk2FtIBBGSN5R8N7bgU6NGA6nFJNIBgcaeQEN1w1wzU5CRsZ1a+Z
	z8O7Qhc2hStW+BMHV6j8v3Nw0evikf1oqGxvgBKCbFm2ULkizz35wmemjR1gPWIDUkbt
	D0FA==
MIME-Version: 1.0
X-Received: by 10.52.25.2 with SMTP id y2mr2062719vdf.60.1358361808382; Wed,
	16 Jan 2013 10:43:28 -0800 (PST)
Received: by 10.52.24.140 with HTTP; Wed, 16 Jan 2013 10:43:28 -0800 (PST)
In-Reply-To: <20130115224809.3e999c38@opensuse.site>
References: <CAG=dCO0h9+4hej27PGG-2nVTNud11e5K4HE1p_x00LnbmMgjqg@mail.gmail.com>
	<20130115224809.3e999c38@opensuse.site>
Date: Wed, 16 Jan 2013 19:43:28 +0100
Message-ID: <CAG=dCO1c+hrDiU0hwTXVgZP-qw-Hgox5Q6OazNPbVLdq1aT+Mg@mail.gmail.com>
Subject: Re: Enabling DragonFly BSD disklabel64 read support
From: =?UTF-8?Q?Rados=C5=82aw_Szymczyszyn?= <lavrin@gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.173
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 16 Jan 2013 18:43:35 -0000

2013/1/15 Andrey Borzenkov <arvidjaar@gmail.com>:
> I use git-bzr-ng: https://github.com/termie/git-bzr-ng

Hmmm, I'm a little worried, as my bzr version is 2.6 and the github
page mentions 2.3 as the newest. The cloning went fine though, so I'll
give it a try. Thanks for the hint.

