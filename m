Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEZps-00089p-LM
	for mharc-grub-devel@gnu.org; Wed, 28 Aug 2013 03:06:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46321)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEZpl-00089Q-Pe
	for grub-devel@gnu.org; Wed, 28 Aug 2013 03:06:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEZph-0002j6-0j
	for grub-devel@gnu.org; Wed, 28 Aug 2013 03:06:29 -0400
Received: from mail-wi0-f178.google.com ([209.85.212.178]:60499)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEZpg-0002id-RW
	for grub-devel@gnu.org; Wed, 28 Aug 2013 03:06:24 -0400
Received: by mail-wi0-f178.google.com with SMTP id c10so2235804wiw.11
	for <grub-devel@gnu.org>; Wed, 28 Aug 2013 00:05:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type;
	bh=OBpSRcg3eQACnnys0Km68brXJTP96AV5th0JZDh7F8w=;
	b=bnJb076V4hs7Ayc2pn1YXfqq49mbmlyhy8nyuVrPgqkRtIr1i5tkw3RLXAoqOCALGM
	OPs0xP37U61CZBETxSH0ps15rKWsk5clv7yYru0b4HxFu4MBHoQAuFTDGZCBLwvV4XHa
	5tW47i7SFmknhXkcgXao8qlJcyqWwtjoyH9b0irmrGpOzxao4UCEYLpRqeEpEfIHtiyq
	DkO7wn0XNstzkxIIyH3zTygZNYHKOrIvEu6jDQaTgfCBLtG5Kr1ZJ7XZdhQn/SYMbBBd
	dCu7Kp7lxLi63KpV5Gzo3FUkoHYujBU1F/yHbAhjrz7wuCFPEQshjbbssYpa2eboI2Wc
	yOPQ==
MIME-Version: 1.0
X-Received: by 10.194.241.228 with SMTP id wl4mr17688200wjc.2.1377673545706;
	Wed, 28 Aug 2013 00:05:45 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.194.221.201 with HTTP; Wed, 28 Aug 2013 00:05:45 -0700 (PDT)
In-Reply-To: <20130329164335.6d89ab0a@opensuse.site>
References: <20130329164335.6d89ab0a@opensuse.site>
Date: Wed, 28 Aug 2013 15:05:45 +0800
X-Google-Sender-Auth: 9K0xf1_mcgKMes9vak_j-JCVFIg
Message-ID: <CAOx4COUHBGsbPx0nC7B1HK20TZvn6FmNp-=2FJb4Y6xOkDy86A@mail.gmail.com>
Subject: Re: GRUB_CRYPTODISK_ENABLE undocumented
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.178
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
X-List-Received-Date: Wed, 28 Aug 2013 07:06:34 -0000

Hi Andrey,

2013/3/29 Andrey Borzenkov <arvidjaar@gmail.com>:
> Is it intentional? I hit it when testing grub on encrypted partition.
> When no, I'll submit a patch.

Do you have any progress on this? Besides document it, IMHO why not we
consider to remove it or make it default enable to receive more
testing from downstream ? Is there any consequence to enable it or
because it's not officially supported yet?

Even if it's immature, more testing is welcome to get all bugs sorted
and resolved.

Thanks,
Michael

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

