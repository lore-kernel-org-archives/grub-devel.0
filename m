Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1fGs-0004L4-Gu
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 09:03:30 -0400
Received: from [140.186.70.92] (port=35838 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1fGp-0004K2-QT
	for grub-devel@gnu.org; Fri, 01 Oct 2010 09:03:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1fGo-0004ZA-IR
	for grub-devel@gnu.org; Fri, 01 Oct 2010 09:03:27 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:39979)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1fGo-0004Z2-E0
	for grub-devel@gnu.org; Fri, 01 Oct 2010 09:03:26 -0400
Received: by iwn33 with SMTP id 33so5916899iwn.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 06:03:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=irK6Lita5Jx3yAZ5iTR0aC/owwcduu0NHYFP3xYwQ5s=;
	b=T27+deCbgcYM5R234RjFcK9iRU0unyXTHPewjzARx3qmNgYk1/Lz4Sp6ypPuDpKKSc
	b62CSYt9aHll7vsdzi/EpdU2OQnbezXV4dOtwz7LOyqtmFJxb6ZGSQmWUgNAaq1LgSN6
	K6phlVcEKgm1c2iAnOFFCxN8R6oE5nk09BS7Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Drr7FlOcosiBPZ5mfeI1yP9n27f0w1n0wOHRLkUCqXVD/1AQRH+gwrt2sRvy10BYU7
	XNQ9gLuvSwNSyTTnodpMJf6x8EUBbIxU2/Qf6FsDPpomTcQZnd7bbCxhWAdOdbz7JH9i
	fRlX7RyZY5oOWC0cAP/2g7WL3sxnJlLZYwtZc=
MIME-Version: 1.0
Received: by 10.231.160.77 with SMTP id m13mr5663442ibx.22.1285938205588; Fri,
	01 Oct 2010 06:03:25 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Fri, 1 Oct 2010 06:03:24 -0700 (PDT)
In-Reply-To: <4CA5D0A0.70107@gmail.com>
References: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
	<4CA5D0A0.70107@gmail.com>
Date: Fri, 1 Oct 2010 14:03:24 +0100
Message-ID: <AANLkTi=1VAu8n8ibJwb6aPiA0T+ogzVu8HFLcbcewJFu@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: jpeg image does not show in background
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
X-List-Received-Date: Fri, 01 Oct 2010 13:03:28 -0000

2010/10/1 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> Upgrade

I might try that. In the meantime I have applied the patch provided in
the Ubuntu bug to 1.98 but it has not made any difference (still no
image).

