Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0lJt-0007Iq-7b
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2012 21:55:41 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39643)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S0lJn-0007I5-Cl
	for grub-devel@gnu.org; Thu, 23 Feb 2012 21:55:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S0lJj-0004SB-32
	for grub-devel@gnu.org; Thu, 23 Feb 2012 21:55:35 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:35810)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1S0lJi-0004S5-Vt
	for grub-devel@gnu.org; Thu, 23 Feb 2012 21:55:31 -0500
Received: by obbta7 with SMTP id ta7so2730686obb.0
	for <grub-devel@gnu.org>; Thu, 23 Feb 2012 18:55:30 -0800 (PST)
Received-SPF: pass (google.com: domain of jordan.uggla@gmail.com designates
	10.60.26.163 as permitted sender) client-ip=10.60.26.163; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of jordan.uggla@gmail.com
	designates 10.60.26.163 as permitted sender)
	smtp.mail=jordan.uggla@gmail.com;
	dkim=pass header.i=jordan.uggla@gmail.com
Received: from mr.google.com ([10.60.26.163])
	by 10.60.26.163 with SMTP id m3mr139243oeg.40.1330052130340 (num_hops =
	1); Thu, 23 Feb 2012 18:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=y7JKVZz0u93LonFy4Peaa5lFMQ98v2uOR9SVugpLkjM=;
	b=hmpvmNaoY6ezI9f/lC2iTcRKy8CdhpqSIWmhr6ylYKxoK743NEEzW6kZYraBgkpkHh
	AozoPcaul7P4ebM7cJ3oyCxPM9t4a9yPE+yMhDU2e6aJhMeC2q8hmC+Dg+bSnwOuRjAB
	rDSoq+Y4hhafQABF5WpehJ3bv4kzFt1BeloIE=
Received: by 10.60.26.163 with SMTP id m3mr123380oeg.40.1330052130256; Thu, 23
	Feb 2012 18:55:30 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.49.233 with HTTP; Thu, 23 Feb 2012 18:54:50 -0800 (PST)
In-Reply-To: <4F45D228.5030409@gmail.com>
References: <fc00e67ec8f0e787bdad4d23f9a1e0bb.squirrel@webmail.frugalware.org>
	<4F45D228.5030409@gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Thu, 23 Feb 2012 18:54:50 -0800
Message-ID: <CAHh2SOT0mX9DajUSiHcwSBfSH_2aFFOE_mLpoWSS0zyN82rRPA@mail.gmail.com>
Subject: Re: grub legacy to grub2 upgrade path
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Fri, 24 Feb 2012 02:55:39 -0000

2012/2/22 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>
> See parallel thread for heuristics. However note that this setup is
> fundamentally broken

To make it easier to find, said thread is available here:
http://lists.gnu.org/archive/html/grub-devel/2012-02/msg00003.html

And ryuo, I assume that phcoder's recent request there for testing of
a patch for this applies to you as well.

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

