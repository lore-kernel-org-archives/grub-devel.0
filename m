Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XFP3j-0002Bc-Hq
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2014 10:52:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34124)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XFP3c-00023g-Ic
	for grub-devel@gnu.org; Thu, 07 Aug 2014 10:52:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XFP3W-0002Ji-Jj
	for grub-devel@gnu.org; Thu, 07 Aug 2014 10:52:44 -0400
Received: from mail-wi0-x236.google.com ([2a00:1450:400c:c05::236]:43322)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XFP3W-0002JW-9h
	for grub-devel@gnu.org; Thu, 07 Aug 2014 10:52:38 -0400
Received: by mail-wi0-f182.google.com with SMTP id d1so5187517wiv.9
	for <grub-devel@gnu.org>; Thu, 07 Aug 2014 07:52:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:cc:subject:message-id:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding;
	bh=oUwrozh0qiRIaeG3V+5EIQrdvlJDV8TrY+36fxqnyjg=;
	b=Vr9vOfA65XvUhhCczhtNPfzyVDNkOin5h0GR6trdT80MZ+3hsNH3YcVtwfmjiLVcpW
	GVw+CZ8B6TgAZjv9Kw7J0xJhMy/STTi2WVkMfUNxkvPdH1FevhePTiXzCnd3aS7A71uy
	rJYVFpeRNHFJOMBnmsG/h9nnwUKs/t2UJlpEE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:cc:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=oUwrozh0qiRIaeG3V+5EIQrdvlJDV8TrY+36fxqnyjg=;
	b=Q5rNi0o/HwZaz3w6wlSCKGGKZJOjbvkbBkKogcS2+95Bry5HYuROW8AR9CmxCmbAQw
	YnWNfU391GWlqCV8CsK71P15MmGYL9k2bET37dz1k4PjUrrsJrEvJGwPynRnANE5YcWj
	tapfzkvGDYahxXmS/Jedkb4Emx+DjVZMqQBg6Tie+ZCEuVijUIArzBifpkTXQXQKSOxx
	vlOG2tyuV9gc90SBu9MgU3wI/8+AGZQstJzxs42mbfgw6CZkYNlS7foqg1uM0jdEv6nW
	fQiDgnhK3qw75Iy2qF92sQ/F4YsR003mVA7fcv1hBLreeBkJ0WZ0uAqsywPgpOk7g6V5
	hcEw==
X-Gm-Message-State: ALoCoQlLiFFkIgmeVYISNupKmsAsyzWCbCyiX4ZkuTSEPlYqhKid0aUqjRlILqF5IFtZuvwQt8nH
X-Received: by 10.180.104.42 with SMTP id gb10mr58373576wib.65.1407423156770; 
	Thu, 07 Aug 2014 07:52:36 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.210.160])
	by mx.google.com with ESMTPSA id gc8sm387761wic.3.2014.08.07.07.52.35
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 07 Aug 2014 07:52:36 -0700 (PDT)
Date: Thu, 7 Aug 2014 17:52:25 +0300
From: Beeblebrox <zaphod@berentweb.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Chainloadig from grub2 to isolinux
Message-ID: <20140807175225.4ecdfcbd@rsbsd.rsb>
In-Reply-To: <CAKcyEGq4SCY+FgRkiOKXgEy4-4YOcf2SwojQgZZJ21hdeoxEVQ@mail.gmail.com>
References: <20140702124650.683dd1a1@rsbsd.rsb>
	<20140702163755.50be186b@rsbsd.rsb>
	<20140702175254.5bc1b2ab@rsbsd.rsb> <53CD678D.6090704@gmail.com>
	<CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>
	<20140722005525.0872c093@rsbsd.rsb>
	<CAKcyEGq4SCY+FgRkiOKXgEy4-4YOcf2SwojQgZZJ21hdeoxEVQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::236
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
X-List-Received-Date: Thu, 07 Aug 2014 14:52:50 -0000


>> yes,but a local repo takes care of that. (and that repo can be the conte=
nts of the cd)
>> extracting the kernel, initrd, cmdline and rootfs (I have done it with a=
 gparted iso))

All that work is just so not worth it. I'd rather do something else with my=
 time.

>> It is a monster, to extract each live.iso then copy the kernel and the i=
nitrd, then find out the correct parameters and loopmout it.

My thoughts exactly, tuxracer. It's why I made the suggestion (post 7 of th=
is thread) for a wiki page showing grub.cfg entries using loopback for each=
 individual distro. It would be incumbent upon the distro maintainers to te=
st and submit the proper loopback menu entry, since they are the ones maint=
aining the distro (did someone say concrete proposals?)

>> There is no sane way to use isolinux cfg from iso simply because it's no=
t designed to handle iso scenario, only real CD one.

I'm happy to have that cleared up...

>> If you use loopback.cfg as intended it will all work.
loopback.cfg contains the linux/initrd entries relevant to each distro's is=
o (or at least that's what the wiki page shows). That's exactly the problem=
 - each iso has different settings for linux/initrd entries, and if you get=
 them wrong, it really does not matter what file the entry was placed in.

Also as confirmed by ben, it's apparently not going to work on a number of =
Debian-based iso's. Usually the solution is to include casper in the CD to =
make this happen AFAIK.

May I suggest one more thing? I have "mail delivery" turned off for this li=
st, and I must remember to check the mail-list web page in order to follow =
my threads. A solution would be to use nabble, where one can mark the threa=
ds to be followed. Posts to those threads will then be automatically delive=
red via email. There's about a half hour delay between a mail list and deli=
very to nabble, but it's better than a delay of several days.

Regards.

