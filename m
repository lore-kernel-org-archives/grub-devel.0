Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UBaYN-0007GC-E4
	for mharc-grub-devel@gnu.org; Fri, 01 Mar 2013 19:43:55 -0500
Received: from eggs.gnu.org ([208.118.235.92]:46408)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UBaYL-0007FB-1R
	for grub-devel@gnu.org; Fri, 01 Mar 2013 19:43:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UBaYK-0007Ww-0m
	for grub-devel@gnu.org; Fri, 01 Mar 2013 19:43:52 -0500
Received: from mail-da0-f50.google.com ([209.85.210.50]:46807)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1UBaYJ-0007Vw-Qr
	for grub-devel@gnu.org; Fri, 01 Mar 2013 19:43:51 -0500
Received: by mail-da0-f50.google.com with SMTP id h15so1631588dan.9
	for <grub-devel@gnu.org>; Fri, 01 Mar 2013 16:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:in-reply-to:references:from:date:message-id
	:subject:to:content-type;
	bh=jCHSM+p8RwK7n96ohKsBaUElqbHXFgJhMGrAYDLf/4I=;
	b=fD1zheOgadZD6BWmJ2V0QiYg0FK6wfMvvG3NHF8IIawrnK+ND/Aro2+I9QPkixGl/B
	lMUWCUiC5A/Zi1MR0LV9OD6VLEDzPhM5sfT0PUsEqCr4/q4TwxGSBVXpttjEplTVQgC+
	wg5PjD55hWtIORoX3I9KGyzK/z7EHoVi+YsQBUNfOoFhKTDMbRIVZJMrWTQeCDaM7lMz
	PDXUXkf+XSwEPW7KlNq2H74rYwkIfxgQxYtx0APXSNxrPG5mOCiALoo2iTqaygJzyyW2
	izQjhrOrK0KQodaH7HwjIvKIzWn1EPQPvsH6IUE+6wvZn3jx16cxytgAJkYss2HztZ06
	ccxQ==
X-Received: by 10.66.51.72 with SMTP id i8mr21198928pao.46.1362185030110; Fri,
	01 Mar 2013 16:43:50 -0800 (PST)
MIME-Version: 1.0
Received: by 10.70.45.2 with HTTP; Fri, 1 Mar 2013 16:43:10 -0800 (PST)
In-Reply-To: <CADO5Rbib8Mapa7SzRqCgPaoQ9861_3w08gZY7xRp_Ue=UVrtxQ@mail.gmail.com>
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<7BA83AD3-3A95-48E9-A48D-32A2EA555D7C@colorremedies.com>
	<5110B696.6040705@gmail.com>
	<CADO5Rbhi5Z80MeDv5X58f8r1VBqG9pGr1PnZMMaCw6wZ=g4KpQ@mail.gmail.com>
	<CADO5Rbi_0sC33nSfohfFFALRVHPoftPmNx7FAbtWmSwoxiYoUw@mail.gmail.com>
	<CADO5RbjxQpxaJStfYva47UP3RFWvS0+V-P-T7GzWscgfT4RRUw@mail.gmail.com>
	<5112DCBA.2070003@catcity.dyndns.org>
	<CADO5Rbh_-CkZCco-iC3XFE-xGVbA30HUrU-pJuvY6zLfhCLdsA@mail.gmail.com>
	<CADO5Rbhh27+AzN3ZdPeokPWHfwRO179n7LpytYz7rgAgfd-CiA@mail.gmail.com>
	<51269D62.4050604@gmail.com>
	<CADO5Rbibm4EQZ3t7kpQvEnGQHcHeAZgp2BGo+KoFqaingEOkqg@mail.gmail.com>
	<B3F100E8-1AD8-4C40-9B8A-454B0C521B44@colorremedies.com>
	<CADO5Rbib8Mapa7SzRqCgPaoQ9861_3w08gZY7xRp_Ue=UVrtxQ@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Fri, 1 Mar 2013 16:43:10 -0800
Message-ID: <CAHh2SOQUcFOsXpX=sS=UTADkquK1iY3kMJOc1-CZ3RyWiRcNLw@mail.gmail.com>
Subject: Re: Console Resolution with GRUB2
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.210.50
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
X-List-Received-Date: Sat, 02 Mar 2013 00:43:54 -0000

Frankly this entire thread is absurd, confusing the situation immensely.

All that you need to know is that GRUB_GFXMODE in /etc/default/grub
specifies the resolution for grub's menu, and that (unless
GRUB_GFXPAYLOAD is set explicitly to something else) this same mode is
passed on to the kernel.

So if GRUB_GFXMODE=640x480 is not getting you what you want, then
you're not seeing a difference between grub legacy and grub2, you're
seeing a difference between older *kernels* and newer *kernels* with
technology like Kernel Mode Setting. Grub doesn't control what the
linux kernel does for its ttys beyond the mode it hands off and the
kernel parameters that it passes. Check with your distribution to see
the best way to get a lower resolution (or larger fonts) for your
ttys.

All this discussion of writing a grub.cfg by hand and everything else
is tangental to the actual problem that you're having, which is that
the linux kernel and the way that distributions configure things has
changed, not grub.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

