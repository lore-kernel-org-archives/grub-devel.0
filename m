Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZriO-0006ts-9Z
	for mharc-grub-devel@gnu.org; Thu, 23 Jun 2011 17:45:32 -0400
Received: from eggs.gnu.org ([140.186.70.92]:43907)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QZriJ-0006tG-Tu
	for grub-devel@gnu.org; Thu, 23 Jun 2011 17:45:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QZriI-00086D-9L
	for grub-devel@gnu.org; Thu, 23 Jun 2011 17:45:27 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:49466)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zepini@gmail.com>) id 1QZriH-000867-Vb
	for grub-devel@gnu.org; Thu, 23 Jun 2011 17:45:26 -0400
Received: by vxg38 with SMTP id 38so2103683vxg.0
	for <grub-devel@gnu.org>; Thu, 23 Jun 2011 14:45:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=748ixJL6FX/tC9w08sswiwlyoVxu/4v8Ge5zlXX4kGQ=;
	b=PNltL6mTAqnQlPL4RH45P/mJQkCzaCwUf12wGHFGjvvVIQiVzKn9vGwiLKEZsXQ7OJ
	ofhMEKXujbizai482Y9NjZSMBy43H3n1qW4JjjZarN0rJczN1IhCHglI2MHkb2N9XqWB
	iWG3vVqAb3DY4wiKBZqs/1Y7coucjrxfZip6A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=WjlVEv9ctGthd1EsqlQ2f8OhBg2RTsWi7Ga/++z9WoEfdah28yJV46HojVfg+EGmr8
	1rV/Lv/sG/Va4e7HqjSYGciu3I0viOZGY5TVXKs3sfLsnPof69uzPfufO/tYPR9pHak2
	fyCuLsCk7yL/xoK1tI0nU36yzyjVegmi11MNs=
MIME-Version: 1.0
Received: by 10.220.103.18 with SMTP id i18mr867889vco.211.1308865524614; Thu,
	23 Jun 2011 14:45:24 -0700 (PDT)
Sender: zepini@gmail.com
Received: by 10.220.83.208 with HTTP; Thu, 23 Jun 2011 14:45:24 -0700 (PDT)
In-Reply-To: <4E039AB8.1050701@gmail.com>
References: <BANLkTikOnfjuu-7z-pYDFQuA-J2gpkUDPg@mail.gmail.com>
	<4E035EF8.8050803@gmail.com>
	<BANLkTinXi9LyQ81hyQxmgJZd4Y121sqtHg@mail.gmail.com>
	<4E039AB8.1050701@gmail.com>
Date: Thu, 23 Jun 2011 23:45:24 +0200
X-Google-Sender-Auth: lrTA5J4tfPyiXl0zQ8iobPLRH1s
Message-ID: <BANLkTik3cnia7oJ4-haxbb4kYu2pQGB7Jw@mail.gmail.com>
Subject: Re: Contribution: a file loading module
From: Pierre-Nicolas Clauss <pini@tuxfamily.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Thu, 23 Jun 2011 21:45:30 -0000

> You need to just add a small header to make this kernel
> multiboot-compliant (read multiboot header and multiboot kludge)

I know, but I have to give up my chainloader if I want to use a
multiboot kernel.

> Nope. We won't maintain loaders for a single system which will always
> stay extremely minor (if your OS becomes major it can be reconsidered).

That's perfectly understandable, so I'll maintain the loader on my side.

Cheers,

-- 
pini

