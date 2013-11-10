Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfSGR-0004i5-TT
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 05:29:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55912)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfSGJ-0004Yx-W2
	for grub-devel@gnu.org; Sun, 10 Nov 2013 05:29:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfSGB-0004rw-Cn
	for grub-devel@gnu.org; Sun, 10 Nov 2013 05:28:59 -0500
Received: from mail-qa0-x22c.google.com ([2607:f8b0:400d:c00::22c]:38252)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfSGB-0004rh-7v
	for grub-devel@gnu.org; Sun, 10 Nov 2013 05:28:51 -0500
Received: by mail-qa0-f44.google.com with SMTP id f11so981254qae.17
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 02:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=ahTkbu+IRP4OX7PETNGhIO/iENTzk0GUZXZzBoOH3G8=;
	b=gyyHzOlRdfz6PRBzKrDCHPHb/R54GBQoTdevuXt5ru6GdijE5BCNxg0oiIG8rcYFzK
	krbEgMlPhpE/Ly69v6kJmZoPyCYOpmd5leXf5b/g9HUG54Z5WmyHV7TIxcayUZ/N+ofp
	0e2+/Ex8wzBfvWIQfhGhqL/Fk8iD7n8bCQxck=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=ahTkbu+IRP4OX7PETNGhIO/iENTzk0GUZXZzBoOH3G8=;
	b=fNe5F8O2bHwrTxttVT6sTZNtLrtsQuSmcVysVJeAM1ve7vqgRNr9Q6zZaok2vE8Iur
	+WrD/TAv+a4B3ctjO5qrvJOwr6IjOdBBZVZHeGG35T2GEGRvhgtwRsJSUmJA7tOMiIAG
	Ac0CrnFKKdM9nEZ9OyD8EQzKou2h0KrzHveiWhx4t21k9y/TCt8mfOjKlbdpum9EEMXi
	jC7MM8BTsVMhnNgFb9yE+IOns2n3XyWjIFH3TEW7mUeXxxfkgEyax3EgefURyKHy3tQf
	CSY50DZDoCvUpSsukPf1Uq7xgCzCUHRRSWEwmZbdJheNaTjj/linwqvrwsEVNolcygGR
	PSUw==
X-Gm-Message-State: ALoCoQlMBGa5XLrR8kHqKmq7CVLUQKbcokB2zeeUtz09V03bUTiezp7nCwVjKVQ4YEm2FiwWp88c
MIME-Version: 1.0
X-Received: by 10.224.10.201 with SMTP id q9mr39468255qaq.8.1384079330754;
	Sun, 10 Nov 2013 02:28:50 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Sun, 10 Nov 2013 02:28:50 -0800 (PST)
X-Originating-IP: [94.123.97.49]
In-Reply-To: <CAPSTsksNYQqi_ReucG3bV0Us0n8QKtL6HPg4QqrUTNLSK6vKtA@mail.gmail.com>
References: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
	<CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
	<CAPSTsktsH6STCjmf+ALUZJydk7yhoSMnLjV2A-5tfPwWns5MRg@mail.gmail.com>
	<CAPSTsksNYQqi_ReucG3bV0Us0n8QKtL6HPg4QqrUTNLSK6vKtA@mail.gmail.com>
Date: Sun, 10 Nov 2013 12:28:50 +0200
X-Google-Sender-Auth: dJw3kKoF8BOikQCRU3l2O8Jdcvs
Message-ID: <CAPSTsktb6iCGQJSpWCqHgJZrHtYAY99eJ3j8ggvRHUecSsU4GA@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22c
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
X-List-Received-Date: Sun, 10 Nov 2013 10:29:06 -0000

>>Did you rerun ./autogen.sh?
I ran gmake clean and cleaned all conig**** folders, then re-started
from scratch.

>>What is the value of your target_os ?
Build, host & target are all the same. I tried setting all 3 as
i386-freebsd for one of my runs, but that did not work.
Otherwise, I did not set it in the configure command, as I expect the
build should be able to identify the target on its own. Is this
incorrect?

