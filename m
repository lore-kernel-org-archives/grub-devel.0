Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfAW0-0000mu-Nj
	for mharc-grub-devel@gnu.org; Sat, 09 Nov 2013 10:32:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52455)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfAVs-0000jh-Dy
	for grub-devel@gnu.org; Sat, 09 Nov 2013 10:31:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfAVl-0005c0-Sy
	for grub-devel@gnu.org; Sat, 09 Nov 2013 10:31:52 -0500
Received: from mail-qa0-x22b.google.com ([2607:f8b0:400d:c00::22b]:43021)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VfAVl-0005br-N9
	for grub-devel@gnu.org; Sat, 09 Nov 2013 10:31:45 -0500
Received: by mail-qa0-f43.google.com with SMTP id cm18so553594qab.2
	for <grub-devel@gnu.org>; Sat, 09 Nov 2013 07:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=BoQXsLu/OgSNfZ88rmLofWyFdkokWtpTWFyfhIT9yGs=;
	b=U8QrA3q/iL3IAtBrJAoolNo84fHhQAirjsxJBV/Tx8CdCAuYYUSiNuQiOh+ILxL+WC
	YkRWIs7ByEpBYWA1NnuyUuTeZ1erP43/FZTDjk9fkOVpAVWW8vUn0nSH9t83q76joMAV
	p3R3GzFh0eJq9J/t89ugf8dX5ko6boZFmuLLw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:cc:content-type;
	bh=BoQXsLu/OgSNfZ88rmLofWyFdkokWtpTWFyfhIT9yGs=;
	b=UJRbwKttFx1gY/myLPEm8Mv+2E0uIc2AEHwKwe8JB7BPtcVsp/l2dt5fEBKp69dfit
	EqU3umsejHe+KeifEKeqlXv4yQkWdZkXK9bezuvHI028fNKiEo0s2jZgiToO7FLgnv0w
	3qKzq5HD0hsF65T8SGI9F4ezNMNzsvgw+FHROz2kilfh/TvvCvwxQB3gtgYBC9LhdpRn
	9nz34p2UvT+6kJxLxPjaG/k1VL78o/as9cqMnOeRrpZrpF6H8EL8t+u/RphhiTWF72IW
	IwoUDxx5WSS7Q2Ji6P6a0WbnA5lX9oCLGarLGZC8ving7RkuUHhwC+QAUw3B86o5YDee
	bJ8A==
X-Gm-Message-State: ALoCoQkdNVB/SLCqPLLBh6Wa6g6OE1QUZKGd2o9JudLEo7cxcAjnc3+CCM1bIKWekFD0f7JWWwtn
MIME-Version: 1.0
X-Received: by 10.49.95.233 with SMTP id dn9mr31475803qeb.54.1384011104719;
	Sat, 09 Nov 2013 07:31:44 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Sat, 9 Nov 2013 07:31:44 -0800 (PST)
X-Originating-IP: [94.123.97.49]
In-Reply-To: <CAPSTsktsH6STCjmf+ALUZJydk7yhoSMnLjV2A-5tfPwWns5MRg@mail.gmail.com>
References: <CAPSTskv1k5OUY3kAP4afLk6srz6p4EayPhbb_n_JrxaTUrv_Sg@mail.gmail.com>
	<CAPSTskvVoS9h+iD=riJfmOWsZdKw9Y0cx-4UO4ubKKy=X0a4mg@mail.gmail.com>
	<CAPSTsktsH6STCjmf+ALUZJydk7yhoSMnLjV2A-5tfPwWns5MRg@mail.gmail.com>
Date: Sat, 9 Nov 2013 17:31:44 +0200
X-Google-Sender-Auth: ETgzuPyiRssD5IthEempJh7EIJE
Message-ID: <CAPSTsksNYQqi_ReucG3bV0Us0n8QKtL6HPg4QqrUTNLSK6vKtA@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22b
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 09 Nov 2013 15:31:59 -0000

As of today, Nov/9/13, I have updated the git repo to latest version.
The error persists:

/usr/bin/ld: unrecognised emulation mode: elf_i386
Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
cc: error: linker command failed with exit code 1 (use -v to see invocation)
gmake[3]: *** [disk.module] Error 1
gmake[3]: Leaving directory `/asp/git/grub/grub-core'


On 11/5/13, Beeblebrox <zaphod@berentweb.com> wrote:
>>> Unrelated. float and double poisoning is OS-independent.
>
> Thank you - I really appreciate that information.
> Is there anything you would like me to do re
> Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
> Or will you be pushing a code revision into trunk?
> Regards.
>

