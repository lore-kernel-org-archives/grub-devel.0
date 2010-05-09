Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OB7vn-0007YW-Mi
	for mharc-grub-devel@gnu.org; Sun, 09 May 2010 10:56:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OB7vm-0007Y5-5c
	for grub-devel@gnu.org; Sun, 09 May 2010 10:56:34 -0400
Received: from [140.186.70.92] (port=53708 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OB7vk-0007XK-VW
	for grub-devel@gnu.org; Sun, 09 May 2010 10:56:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jarno.ilari.suni@gmail.com>) id 1OB7vj-0000zB-Gm
	for grub-devel@gnu.org; Sun, 09 May 2010 10:56:32 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:46954)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jarno.ilari.suni@gmail.com>) id 1OB7vj-0000yo-BO
	for grub-devel@gnu.org; Sun, 09 May 2010 10:56:31 -0400
Received: by ewy6 with SMTP id 6so940511ewy.32
	for <grub-devel@gnu.org>; Sun, 09 May 2010 07:56:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JZqjtfXh/sZ0x9BdEBoTr3iGX/3c+KoQVKdbRPT/66A=;
	b=VEvV6lpWPya7Rvx2xgB899QqfknYZ2w7Pa1m5BCWXiHTjsGqdjY01NJQKK7/yRV+3F
	0+LDJ2eCnDKoaKQ7MWKZIcl+WTUscIEppxEXeOd/GvS3rsw7SIqZ9BRPClEZvEB6JwJx
	IpihsK/duEI0LQHazMpdr+ZVyS/jz3PIG/qNs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rGlJOVVVkaqT00gd24GLvGOF92by7hJuuauX2HDUwRtyYXO9gMTHMt+f+/mbrcKa4n
	/TfEK1QwGdX9TRpzinZpckYrnwJ9ZrThSJKBNKzNM+V3mDeH6/5NgqX8bcT9S8TDPVaz
	zuW8NczUjg3DcMBqaSdsYmH/HzzNtgcrT/yns=
MIME-Version: 1.0
Received: by 10.213.52.199 with SMTP id j7mr737752ebg.79.1273416989344; Sun, 
	09 May 2010 07:56:29 -0700 (PDT)
Received: by 10.213.27.129 with HTTP; Sun, 9 May 2010 07:56:29 -0700 (PDT)
In-Reply-To: <4BE6C049.2000108@gmail.com>
References: <AANLkTina5mpGyO4qAFYYbWR6x2hGD8t8pa2PIxOquGOJ@mail.gmail.com>
	<4BE6C049.2000108@gmail.com>
Date: Sun, 9 May 2010 17:56:29 +0300
Message-ID: <AANLkTikr2cfSxHBZPJDLcWATH1t4zvfXSxhXPrGd6qGK@mail.gmail.com>
From: Jarno Suni <jarno.ilari.suni@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Adding support for top grub menu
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
X-List-Received-Date: Sun, 09 May 2010 14:56:34 -0000

2010/5/9 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> I don't understand what you're exactly saying but if you install
> os-prober grub will discover other OS in update-grub.

But if you use os-prober, I suppose it finds all kernels installed in
all distributions and makes the grub menu too big. And the
distributions found by os-prober can not update the grub menu, when
they get new kernel.


I want to chainload grubs to make menus more tidy and modular, but
installing the top grub could be more elegant.

The top menu grub partition is independent of the operating system
installed so the menu would continue to exist even if all partitions
of all distributions and other operating systems were reformated; on
the other hand any linux distribution that has grub 2 could be used to
maintain the top grub. My approach uses chainloading grubs, but if I
have understood correctly, installing to boot sector of a partition is
not recommended.

--=20
http://www.iki.fi/8/


