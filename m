Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cjdyt-0006oz-8t
	for mharc-grub-devel@gnu.org; Thu, 02 Mar 2017 22:34:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46288)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cjdyq-0006n4-Pt
	for grub-devel@gnu.org; Thu, 02 Mar 2017 22:34:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cjdyn-0004Gr-Oq
	for grub-devel@gnu.org; Thu, 02 Mar 2017 22:34:08 -0500
Received: from mail-lf0-x22c.google.com ([2a00:1450:4010:c07::22c]:35205)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cjdyn-0004Fe-Hs
	for grub-devel@gnu.org; Thu, 02 Mar 2017 22:34:05 -0500
Received: by mail-lf0-x22c.google.com with SMTP id j90so5318902lfk.2
	for <grub-devel@gnu.org>; Thu, 02 Mar 2017 19:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=Mode2uZB1o3OXWazZug3+Bnc1W35GPmut5LdWKyA5H4=;
	b=hWVoIEWxCnp0d56R/p0J/UPJLhGn6J2z981Q1aCFiLhkGvquoz/xyDEto04q8yyq79
	NRGoitvUb92nL7XpLjl0TFdlldS/axnyUY/YilUVOjwE6lIGgI3+uIEy/rydrbb1SdQw
	/IRJJ2HlDna7SDoRMdf5rxDy655e3/zKVQmryJax7vrzIEEKXALGEo1Rs05lRfLtu5Rj
	Z6Fg27g1PyThkQFujzkB3th/7EhyqLFvtJEO/HSO3035rim21ZchaieFmu/12aXp7l7O
	or6SWl7jKGUcpCn69c9CPHgPY7zbZruIFf22ZwE0GcbxE/vzEPqs/g84lE8zH0YRGPjp
	cckQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=Mode2uZB1o3OXWazZug3+Bnc1W35GPmut5LdWKyA5H4=;
	b=LKIovvZ6wHbciUWCvCl1l6CJHaUtZR+5xxg+3o7DzKMe26+3AsMtffoF7xjuEyhabU
	RoQ0UE1W5fTXcllGwKgKk3d9rCJAbmb632EGZtR1Wto5W7o+aDFVshc2I5mfQhP0E6FU
	wUgjzgL+zlaLsNtr5j1pOENjeC6fmneAYXCle6NFkpl7mwgYcVimtWxYWl5FC+OpJVZ0
	9sKUqK21uRKAQ3dQKjk6GYA7kp30y3ys0UGYOTZfoBU1hZYefODdpItfXeAGJaK+ByZy
	rCLE1cCPoYv3TYsvozlhhvw/4ObyszL+Y0S6ttI1IolM14xHlIMp0EyRoez6wesoUWX9
	bA0w==
X-Gm-Message-State: AMke39nJWXU20ZSh2gn5gvlBpruA3yj+P5U3XfTp7NLjLpzCXCkBcXoLsoXIfbciwpUrXQ==
X-Received: by 10.25.18.225 with SMTP id 94mr155667lfs.131.1488512043959;
	Thu, 02 Mar 2017 19:34:03 -0800 (PST)
Received: from [192.168.1.6] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id 31sm1092730lja.17.2017.03.02.19.34.03
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 02 Mar 2017 19:34:03 -0800 (PST)
Subject: Re: Menu for booting BTRFS snapshots
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <CAANLjFoVbytniNFJeiA-ujcVdh2+=BbFrZ_ZL7127YiR=Padkg@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <c3cb7210-aa80-86d1-7b02-cfe5bba020c8@gmail.com>
Date: Fri, 3 Mar 2017 06:34:02 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAANLjFoVbytniNFJeiA-ujcVdh2+=BbFrZ_ZL7127YiR=Padkg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22c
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
X-List-Received-Date: Fri, 03 Mar 2017 03:34:09 -0000

03.03.2017 00:40, Robert LeBlanc пишет:
> I'm trying to add some menuentry items to move between btrfs
> snapshots. I've added the following in the non-snapshot
> /etc/grub.d/40_custom.
> 
> menuentry 'RXE Snapshot' {
>        load_env -f /snaps/rxe-boot/grub2/grubenv
>        configfile /snaps/rxe-boot/grub2/grub.cfg
> }
> 
> It loads the config for my RXE snapshot, but in doesn't select the
> default menuentry as specified in the snapshot's grubenv. This makes

What is exact "default" value in loaded grubenv?

> it so that it won't boot automatically into a snapshot kernel (I
> created a 09_header file to add a noop menuentry that tells me I'm
> using the RXE snapshot config and that is what is selected). It
> doesn't matter if load_env is before or after configfile. Other than
> this, it works as expected.
> 
> I don't think I can use chainload because it is a 'directory' on the
> btrfs file system.
> 
> Any ideas on how to accomplish what I want?
> 

You can load other grub image directly without chainloading.


