Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkCjT-0001ID-NJ
	for mharc-grub-devel@gnu.org; Sat, 23 Nov 2013 07:54:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53010)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkCjM-0001H2-Au
	for grub-devel@gnu.org; Sat, 23 Nov 2013 07:54:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkCjG-0001fu-IH
	for grub-devel@gnu.org; Sat, 23 Nov 2013 07:54:36 -0500
Received: from mail-qa0-x231.google.com ([2607:f8b0:400d:c00::231]:40046)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkCjG-0001fp-DH
	for grub-devel@gnu.org; Sat, 23 Nov 2013 07:54:30 -0500
Received: by mail-qa0-f49.google.com with SMTP id ii20so4595532qab.15
	for <grub-devel@gnu.org>; Sat, 23 Nov 2013 04:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=xlBk6SM1JWP5K05qVyE2/CEvz2bQE2/kmLwWLTZofEw=;
	b=fblud0/mb9cj1QHVnivXDISLBy9Z6Ze07aZXbOrSMRpAwVx1udZbyI0Q9+Rsjchusy
	Q1TWP9+SITLGbmaMjq04a5nUTTnUXXi8Evk2ELqFrbHcpw5ssFYTui3L8WTuR/eotOvI
	HR8c83315vH7m8AObZEyvfEWESLVKNV4YncPw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=xlBk6SM1JWP5K05qVyE2/CEvz2bQE2/kmLwWLTZofEw=;
	b=e0SyLjy1Rcj4wd4L/7aa1ohQ6XjXM3ZkRC8IPYOrVqVfvuotHj9O6sB/rzrujachlq
	wYSLYAAFROaxG+8Lc++zckdLviZDDFZugwd8X62cSZww5qtmI1Jie8QsR72xufBSjXce
	fduD4BYWwoxmaB7TmjahMu2rmI3GtmDtQdD30SO9gfSqWzvHVCpHbALXjcZ2B+j8TDBO
	G/SRVASYBUPD7Y1NbAiuprgrfAWyJDzGLHl0TjfH2dh/NnMT6ETJJ2pMJpfI5qRqfBwK
	xCxYcKV7hH3LdWqGeyOxugha3vtGsceWJEJxqkH3YXOsx9raeSau7ZSFES+dWGuy/tR0
	VVBQ==
X-Gm-Message-State: ALoCoQnF7dV2wKuCQIrCQW/OB4vOJ4Azh083nPno3/r2s3TiHwpn9FHl5tInQ15X6yCzUahttuee
MIME-Version: 1.0
X-Received: by 10.49.94.177 with SMTP id dd17mr30166426qeb.14.1385211269680;
	Sat, 23 Nov 2013 04:54:29 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Sat, 23 Nov 2013 04:54:29 -0800 (PST)
X-Originating-IP: [83.66.216.233]
In-Reply-To: <CAPSTsksdrJGFik68s-GrHPdPyCqo5xPPkn9HMOQPVa67S+-dMw@mail.gmail.com>
References: <CAPSTsksnEsjLfhjzT1+mXhFmwc4DpiAEQq4eg6Aiyxevfdua_A@mail.gmail.com>
	<CAPSTskuZ2nHt6iKHfgFfWeBxpRyuqPmyXHd3AYCr1muaua+H7w@mail.gmail.com>
	<CAPSTskthox0_u0FUsMFZiazwf9MhBBFkgXmK031uOgf+hD6HVA@mail.gmail.com>
	<CAPSTsksdrJGFik68s-GrHPdPyCqo5xPPkn9HMOQPVa67S+-dMw@mail.gmail.com>
Date: Sat, 23 Nov 2013 14:54:29 +0200
X-Google-Sender-Auth: KWjbs7iiMEiIDNsjRX8qURXaTdw
Message-ID: <CAPSTskvHOU2PPfXgH3CE1_QNOfq4LZ6KS8sgeHX7DECwcOUjuA@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::231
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
X-List-Received-Date: Sat, 23 Nov 2013 12:54:42 -0000

Applied the diff but got error elsewhere. Git repo on
1bba40f57813c2ccf790e6aca8b96292634b04ca
Date:   Sat Nov 23 12:39:21 2013 +0100
FreeBSD 11.0-CURRENT_amd64

config.status: creating grub-shell
chmod a+x grub-shell
(for x in tests/util/grub-shell-tester.in ; do cat ./"$x"; done) |
./config.status --file=grub-shell-tester:-
config.status: creating grub-shell-tester
chmod a+x grub-shell-tester
cc -o garbage-gen  -DGRUB_FILE=\"util/garbage-gen.c\" -I. -I. -I. -I.
-I./include -I./include -I./grub-core/lib/libgcrypt-grub/include
-I./grub-core/lib/libgcrypt-grub/src/  util/garbage-gen.c
util/garbage-gen.c:35:18: error: variable has incomplete type 'struct timeval'
  struct timeval tv;
                 ^
util/garbage-gen.c:35:10: note: forward declaration of 'struct timeval'
  struct timeval tv;
         ^
util/garbage-gen.c:36:3: warning: implicit declaration of function
'gettimeofday' is invalid
      in C99 [-Wimplicit-function-declaration]
  gettimeofday (&tv, NULL);
  ^
1 warning and 1 error generated.
gmake[2]: *** [garbage-gen] Error 1

