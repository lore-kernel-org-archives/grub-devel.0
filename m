Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cDv9n-0006D4-VF
	for mharc-grub-devel@gnu.org; Mon, 05 Dec 2016 10:26:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41498)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1cDv9i-00067i-4n
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:26:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1cDv9h-0004Ww-2u
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:26:14 -0500
Received: from mail-qt0-x22e.google.com ([2607:f8b0:400d:c0d::22e]:33034)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1cDv9g-0004Vg-Ug
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:26:13 -0500
Received: by mail-qt0-x22e.google.com with SMTP id p16so316013633qta.0
	for <grub-devel@gnu.org>; Mon, 05 Dec 2016 07:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=Thf6/QgJo9x/qqkZ3Dg1yPGBjcUUQHaLhulqB4bWLVw=;
	b=Z7BTPjYw08EomkMiWcBoV0u9lf/k3TPGTu9T88geb8OWrM6xDwo4hcrdgfG93vTQP1
	3rfPNeUSnknhBHW4vVjSJ7i1m3VN9RcMV9Z2ISEEG6aevIJuyOnCNfMgq06GiWtJNFi0
	fkRUe8UmW/OJhzQeYeFUwe4CmgLf3sCHT6sy0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=Thf6/QgJo9x/qqkZ3Dg1yPGBjcUUQHaLhulqB4bWLVw=;
	b=JJCsnwhqNxhetTZOxbkrOM7i6yHHUuuUgjr+Bis/ZKuOVwzIhG70CcJpUKOj9fZ5Ea
	f+dS53wXkNQ/FIOH6sUOSsXU7VyK9kBg6rbPo0AE2CCTM1khKyRjtehglnMbyA5fys4/
	NDu1Efsok0Q/XMoESl+BLCnvqs3oihwKHPJh6dezZZsX8ken3wOijqKsnmu9u00eP1mV
	ohHsz6u0szd0q4YDSrhXp3iCp8N7fvJO2JvI5OTaso0mSPVqYZI5l4ykPC6LwCTZHnti
	M+JdTiyoF9yIOGGor05OfDJ8QIfRvl1UsES2Y4J3PauH/yyXJfG6zlsG6ahV3PnDec3V
	VI8A==
X-Gm-Message-State: AKaTC01JuoxhLTobi1Og7AWbZhzEwhCUo4wgVzybwz1i8hBJkuEBnlfxpjzFhW6knwnex1KZeg7HpOyAkAlrMq7S
X-Received: by 10.200.43.120 with SMTP id 53mr48895462qtv.253.1480951570888;
	Mon, 05 Dec 2016 07:26:10 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.37.242 with HTTP; Mon, 5 Dec 2016 07:26:10 -0800 (PST)
In-Reply-To: <20161205152440.GA6024@router-fw-old.local.net-space.pl>
References: <20161122082806.GB4706@router-fw-old.local.net-space.pl>
	<1480697919-23371-1-git-send-email-ignat@cloudflare.com>
	<20161205152440.GA6024@router-fw-old.local.net-space.pl>
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Mon, 5 Dec 2016 15:26:10 +0000
Message-ID: <CALrw=nH-NTeNkaYkSBXAhCxP1gGKZ-EeW3yAg4+Ap6x+T493zA@mail.gmail.com>
Subject: Re: [PATCH v2] verify: search keyid in hashed signature subpackets
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 05 Dec 2016 15:26:18 -0000

> One nitpick, may I add your SOB (Signed-off-by) here?
Sorry, somehow I missed it this time (probably forgot to specify the
git option).
Yes, please add it.

On Mon, Dec 5, 2016 at 3:24 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Fri, Dec 02, 2016 at 04:58:39PM +0000, Ignat Korchagin wrote:
>> According to RFC 4880 5.2.3 only "Signature Creation Time" subpacket
>> "MUST" be present in the hashed area. All other subpacket types may be present
>> either in hashed or unhashed areas. Currently GRUB assumes, that the "Issuer"
>> subpacket is in unhashed area (by default put there by gpg tool), but other
>> PGP implementations (like https://godoc.org/golang.org/x/crypto/openpgp)
>> may put it in the hashed area.
>
> In general LGTM. One nitpick, may I add your SOB (Signed-off-by) here?
> Otherwise if there are no objections in 2-3 days I will apply it.
>
> Daniel

