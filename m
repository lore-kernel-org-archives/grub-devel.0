Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U7kqw-0006fV-Dd
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2013 05:55:14 -0500
Received: from eggs.gnu.org ([208.118.235.92]:44697)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1U7kqn-0006bF-6S
	for grub-devel@gnu.org; Tue, 19 Feb 2013 05:55:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1U7kqe-00048o-7w
	for grub-devel@gnu.org; Tue, 19 Feb 2013 05:55:05 -0500
Received: from dgate10.ts.fujitsu.com ([80.70.172.49]:12097)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.wilck@ts.fujitsu.com>) id 1U7kqd-00048H-SH
	for grub-devel@gnu.org; Tue, 19 Feb 2013 05:54:56 -0500
DomainKey-Signature: s=s1536a; d=ts.fujitsu.com; c=nofws; q=dns;
	h=X-SBRSScore:X-IronPort-AV:Received:X-IronPort-AV:
	Received:Message-ID:Date:From:Organization:User-Agent:
	MIME-Version:To:Subject:References:In-Reply-To:
	X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=UCBwAxxdDVqbioayLBJuWskGfMHavexAgfOUiUhgMDKnNXcpaSv1TSLZ
	YyGKUdg2nCx2QRwEMVU9F1i2tGFXuNY7O8X587idEDvgMdPQGy2ldYzLc
	sT45GZUfzwTJeUzY8FMk7TafAn2X41/AhsewNNNma6phBdRkcNpLQ1GhR
	/+Zv9SX+MYS7bQTmVm6LCCZ2c9hiVzUV+ZhTHyMvEIl72P1ZJwf+8SrVF
	h6FINPvxItO+0qgTl45pa1txSAyez;
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
	d=ts.fujitsu.com; i=@ts.fujitsu.com; q=dns/txt;
	s=s1536b; t=1361271295; x=1392807295;
	h=message-id:date:from:mime-version:to:subject:references:
	in-reply-to:content-transfer-encoding;
	bh=oFRwzSWLj5ObIj5VgLBxGR8ieEb7NKncX3uLjAAuawc=;
	b=ipPXVR+D7Sg0BFPhJwPCk5B3EOxKiLLMm7xN3X/9NxxB2VbRLemPv96g
	VJBQOmcxkwhSBATScjuvRPWzuKLgLdiO6fJ+KJg5fiDT4xzzcnvR6ChwM
	bWqvQEg4Ms7eQtcBGjZW/mAJnaoil5tz6Dft20hGe8MWf3izAqKKBZLG7
	Qwk6IG96Sgui4xem7Nhd1qBQR/0QwtHC+Duc8642hPR9UwKEZbQDaweFH
	St8UzrWrRWFYqIdVwVt8o1MjN9zb/;
X-SBRSScore: None
X-IronPort-AV: E=Sophos;i="4.84,694,1355094000"; d="scan'208";a="137352907"
Received: from unknown (HELO abgdate50u.abg.fsc.net) ([172.25.138.66])
	by dgate10u.abg.fsc.net with ESMTP; 19 Feb 2013 11:54:51 +0100
X-IronPort-AV: E=Sophos;i="4.84,694,1355094000"; 
   d="scan'208";a="4444689"
Received: from unknown (HELO cooper.psw.pdbps.fsc.net) ([172.25.253.64])
	by abgdate50u.abg.fsc.net with ESMTP; 19 Feb 2013 11:54:52 +0100
Message-ID: <512359FB.4050407@ts.fujitsu.com>
Date: Tue, 19 Feb 2013 11:54:51 +0100
From: Martin Wilck <martin.wilck@ts.fujitsu.com>
Organization: Fujitsu Technology Solutions
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130110 Thunderbird/17.0.2
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: GRUB and the risk of block list corruption in extX
References: <51138645.4050405@ts.fujitsu.com>
	<CAA91j0Vs2H1ofaLzJRV9EHXQBMKOtukD+Utaed9nqhEyB+PgLw@mail.gmail.com>
In-Reply-To: <CAA91j0Vs2H1ofaLzJRV9EHXQBMKOtukD+Utaed9nqhEyB+PgLw@mail.gmail.com>
X-Enigmail-Version: 1.5.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 80.70.172.49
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
X-List-Received-Date: Tue, 19 Feb 2013 10:55:13 -0000

Andrey,

> I think this is simply the wrong question for upstream. The primary
> consideration is, what happens inside filesystem is outside of grub
> scope, so grub simply cannot commit itself to saying "it's fine and we
> support it everywhere". Because grub has no control over what happens.

But isn't the question about a real world corruption scenario legitimate
nonetheless? And who else but the GRUB developers would be able to
answer it?

Upstream possibly underestimates the unsettledness that the strong
wording of grub2-install's warning and the constraint to allow block
lists only with "--force" has caused among users and other developers.
The Fedora developers took this warning so seriously that the option of
installing anywhere else but in the MBR has been removed from the installer.

> grub2 does not stop you from doing it. It just wants you to do it
> consciously :)

Good :)

Martin


-- 
Dr. Martin Wilck
PRIMERGY System Software Engineer
x86 Server Engineering

FUJITSU
Fujitsu Technology Solutions GmbH
Heinz-Nixdorf-Ring 1
33106 Paderborn, Germany
Phone:			++49 5251 525 2796
Fax:			++49 5251 525 2820
Email:			martin.wilck@ts.fujitsu.com
Internet:		http://ts.fujitsu.com
Company Details:	http://ts.fujitsu.com/imprint

