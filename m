Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ou1gE-0005dv-UH
	for mharc-grub-devel@gnu.org; Fri, 10 Sep 2010 07:22:06 -0400
Received: from [140.186.70.92] (port=40692 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ou1gB-0005dj-8C
	for grub-devel@gnu.org; Fri, 10 Sep 2010 07:22:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Ou1gA-0001IJ-7l
	for grub-devel@gnu.org; Fri, 10 Sep 2010 07:22:03 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:48331)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Ou1gA-0001IF-0t
	for grub-devel@gnu.org; Fri, 10 Sep 2010 07:22:02 -0400
Received: by gyf3 with SMTP id 3so1437185gyf.0
	for <grub-devel@gnu.org>; Fri, 10 Sep 2010 04:22:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type;
	bh=eH9xKWNi2oTEW9OsxXvG8jdL0R1qzmEjRN0DTMEmO3Y=;
	b=KP9lZY4vMRSh7O07QI73ffeGcQ3B5ESomeqbXtLFoL7RBjPrBAlaPql3oM3w2jPN2C
	H7nFC8thY6GHKGGo4Snwe2Y/4cVIIwLzm13S0LSh4SnZxsiP1RLzfT0EtAm7mdDtXWV3
	I5HgZjDAxO+h83lbUoiBcjll6x6Q6+yy4Rwzc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	b=UUnW+Q5iXbvsEpD4PCYeqzEuNbFuu2s3iK5s6muX/xSooynsbHrk8PPFHVX84F3uwL
	xP4GIm30ZhHrLLcm05bT2FwSSSVL/ZeyDztU6MGG1F9+B4L6tdXuwiz93+2Re2royuz7
	XIhfq+7qXtdV1xjc0+kYdZaC1pjK88qRy4dyQ=
MIME-Version: 1.0
Received: by 10.100.197.3 with SMTP id u3mr422911anf.208.1284117721391; Fri,
	10 Sep 2010 04:22:01 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.181.86 with HTTP; Fri, 10 Sep 2010 04:22:00 -0700 (PDT)
In-Reply-To: <COL109-W249AB66129C3295EEE2DA5FF740@phx.gbl>
References: <COL109-W249AB66129C3295EEE2DA5FF740@phx.gbl>
Date: Fri, 10 Sep 2010 13:22:00 +0200
X-Google-Sender-Auth: DpgU9HksI3Vo6BGBuWZgEy6xsFA
Message-ID: <AANLkTikZA1QHjcP7_A5EsZoKZrtNf4uASDEHE33aya0A@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: lode leroy <lode_leroy@hotmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org
Subject: Re: future of grub commands setup and install ?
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
X-List-Received-Date: Fri, 10 Sep 2010 11:22:04 -0000

2010/9/10, lode leroy <lode_leroy@hotmail.com>:
> It may be easy to copy files onto the filesystem, but
> not-so-easy
> to create a working native grub.

What's hard about grub-install /dev/sda ?

-- 
Robert Millan

