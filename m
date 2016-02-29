Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaJ5R-0001m4-Fh
	for mharc-grub-devel@gnu.org; Mon, 29 Feb 2016 03:21:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32906)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaJ5P-0001lm-Jc
	for grub-devel@gnu.org; Mon, 29 Feb 2016 03:21:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaJ5O-0007Sl-Ky
	for grub-devel@gnu.org; Mon, 29 Feb 2016 03:21:47 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:36412)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaJ5O-0007Se-Cf
	for grub-devel@gnu.org; Mon, 29 Feb 2016 03:21:46 -0500
Received: by mail-wm0-x233.google.com with SMTP id n186so37071196wmn.1
	for <grub-devel@gnu.org>; Mon, 29 Feb 2016 00:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=02rdVFyRby5WaqAK6mQn6c5nKvbDZ1852/VjSGS5wsE=;
	b=DGlgBW4RH4oLgMFZc6azKQ3Ez0Hm+TBKDUm8GQBT6Q0M4cPIEE5BQHIVojILC6tKmU
	p9U03lXGmnMeK4Z/f6TJJMOWvqYSNyXG+Kq9AOHnmx3hjj8XhYV2kwVwssDXMNqQsWJQ
	JvoKDQBxjH3cXXir6yI6MGz8YBPsWg1Ta+AM8qd9CUc9H6FjRAA4dlRQF5w2e3pTENig
	LM1vgU1ZN7wO4pSBEeQeUfgE9iTYTX6/YI0QgfyUivQS0scnNTk7UEM40QqRASfvJnK3
	BHyvGkyuna3gDC8QnOdT4A9eTQKhHr5C1/ZYgBAWtYXx6AmqgphXktIQueCKOwoVTykG
	0mRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=02rdVFyRby5WaqAK6mQn6c5nKvbDZ1852/VjSGS5wsE=;
	b=fwxOoXnW7aJHyweXwRpgWaLKmB9CIRnnuhSH6feJr71rGu2Z/9W/wKrxQNqu3vx+vA
	p8jeoUlpzmPJ459OctoILIw5ZQtRtvJYVnR/NRJpOVAfNPFBlqQ5Y/poe0TJIw+PLIQW
	bv1IA6+mgK1o6q/S4VVt6t1pMKo+p959BTHoDH3VhYkxoml6iLxMn5NqtZoaNnGIfkMW
	rqSsryhX6nsfvMK1GUFAYGwV4fq36d7h/Ah1wdbH0v59Oszzb9h57I/oC3zETy1+r3VV
	xT5by4aqhI/tYs1g/z1LSATyvqImx6WCTGtdhNCa7+FJqdnw/puWN7EwfpS8cnIPJYG+
	++IQ==
X-Gm-Message-State: AD7BkJJJF4wkxbm+uf2nw8LCkpvFetEOGi2POkSiYSBE279ZP0DQblDQtMf6A2ql3Q+pog2Zzt1IHybxbiJrUA==
MIME-Version: 1.0
X-Received: by 10.28.95.86 with SMTP id t83mr5974917wmb.86.1456734105700; Mon,
	29 Feb 2016 00:21:45 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Mon, 29 Feb 2016 00:21:45 -0800 (PST)
In-Reply-To: <56D30278.1090204@gmail.com>
References: <56D30278.1090204@gmail.com>
Date: Mon, 29 Feb 2016 09:21:45 +0100
Message-ID: <CAEaD8JNoy6qyp_GbpTayML_-VTVHN1S3fXz6Q-VPUBdWtOVXwQ@mail.gmail.com>
Subject: Re: 2.02~beta3 release
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1148dfbee71106052ce456c7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Mon, 29 Feb 2016 08:21:48 -0000

--001a1148dfbee71106052ce456c7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sunday, February 28, 2016, Vladimir '=CF=86-coder/phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Hello, all. I've just released 2.02~beta3. The goal of this release is
> to chase bugs so that we can move to 2.02 release. So from now on if you
> think that your patch should be included in 2.02 rather than in 2.03,
> please add [2.02] to the beginning of your email subject
>
> Forgot to ask: also please ping any existing threads that in your opinion
need to be considered for 2.02 with a short message saying so. This will
make my life much easier. Thank you in advance.


--=20
Regards
Vladimir 'phcoder' Serbinenko

--001a1148dfbee71106052ce456c7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Sunday, February 28, 2016, Vladimir &#39;=CF=86-coder/phcoder&#3=
9; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a=
>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex">Hello, all. I&#39;ve just re=
leased 2.02~beta3. The goal of this release is<br>
to chase bugs so that we can move to 2.02 release. So from now on if you<br=
>
think that your patch should be included in 2.02 rather than in 2.03,<br>
please add [2.02] to the beginning of your email subject<br>
<br></blockquote><div>Forgot to ask: also please ping any existing threads =
that in your opinion need to be considered for 2.02 with a short message sa=
ying so. This will make my life much easier. Thank you in advance.</div><br=
><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br><br>

--001a1148dfbee71106052ce456c7--

