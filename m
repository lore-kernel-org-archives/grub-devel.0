Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcGWg-0004ZH-6S
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 07:34:50 -0400
Received: from [140.186.70.92] (port=54814 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcGWd-0004X1-Eq
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:34:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OcGWc-0005G1-Ak
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:34:47 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:65469)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OcGWc-0005Fm-5P
	for grub-devel@gnu.org; Fri, 23 Jul 2010 07:34:46 -0400
Received: by wwb31 with SMTP id 31so2555560wwb.30
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 04:34:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=5KPE48+6uSLsvz8iETi2GxW0w33J67w2AlUj499CcsA=;
	b=Om6vpYNBy8gmUyfro3wbnx/aPvODiAz1cbze4P9fFjpsTdcseRkpOsqIirQYWeEson
	tEjmh9ygBGRGNmYbXoe/fejuKSSOwL46QVeJiBD2kOeMOlLXqlmicM3vS2vVkTNyH4Vy
	mx+WdUMF5owRyi+AdYIBxbTFhcPZlKd5VXPhw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=ReOqRv4/GO88M8wC4wGQ/9kTDs7sxDcqR72u5oGiqsjLGHASF4wW05JWKcMIgd1FgC
	Pkfyorg9M/e+Lkq8QD5WD/6fxyhAk7935mn0VmvI6BUG/79gm7or5m8MEp7vqZ/BAelk
	elYFCwGk0o8hj+B/BaywAIHohFwmA8I+aeVq4=
MIME-Version: 1.0
Received: by 10.227.22.33 with SMTP id l33mr3326423wbb.101.1279884885227; Fri, 
	23 Jul 2010 04:34:45 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Fri, 23 Jul 2010 04:34:45 -0700 (PDT)
In-Reply-To: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
Date: Fri, 23 Jul 2010 13:34:45 +0200
X-Google-Sender-Auth: k6GBhK6HZogi1GGTiYheOYk2c4I
Message-ID: <AANLkTimxca1yy=MhZMpUJOAW8oLDpDkkSdTFXUXmUb-d@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ZFS on Debian GNU/kFreeBSD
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
X-List-Received-Date: Fri, 23 Jul 2010 11:34:49 -0000

2010/7/21 Tuco <tuco.xyz@gmail.com>:
> Is this a known problem? Should I investigate? Can you give some guideline?

If you want to help, you could have a look at porting libzfs over to
GNU/kFreeBSD.
It's likely that GRUB will need it, and in either case the Debian
folks definitely will.

