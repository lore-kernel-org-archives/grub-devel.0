Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cC1v2-000841-6p
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2016 05:15:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cC1uz-00081z-Ro
	for grub-devel@gnu.org; Wed, 30 Nov 2016 05:15:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cC1uz-0005IT-7f
	for grub-devel@gnu.org; Wed, 30 Nov 2016 05:15:13 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:35178)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1cC1uz-0005HX-17
	for grub-devel@gnu.org; Wed, 30 Nov 2016 05:15:13 -0500
Received: by mail-wm0-x235.google.com with SMTP id a197so263954031wmd.0
	for <grub-devel@gnu.org>; Wed, 30 Nov 2016 02:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=/qorJ+CoXkPPMUQXv8zWlsKcdJqdlKROs49WW9dpjwk=;
	b=h7xyqK3wQfCTKDNrfvvr5IC8m6+P6/ILanp2NmsV5pQsE3bRpljtbgJm/4A/QH9hzw
	XUqd6MuoiorbBvZHYZxkkxmSryyAzSsVy5Ad8M3wskx+XRKRG+ykNJ+MGDHvPV2xV1hP
	sYcn/di4XGIApSoZZ4sRU/17U8RfTb4b7gBQG20qZUtbtW7ndpC8PzO5Zoy1Y4jLrcTr
	eH10OzsXZE6M8KPsjKynzMULhTMy8Pge7SWWLN+4HqJLG/Ma+UbUk8I4D/MSZnW4TUmx
	1UU9584pg5QbrAvxWPxD6cgUg454L1/HvvLY01OHOrKwGqllXjD/xCiGh54xQaNrW0Mz
	0M5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=/qorJ+CoXkPPMUQXv8zWlsKcdJqdlKROs49WW9dpjwk=;
	b=VIlaBaUMsohcRD3W+MrNa6h1xcIrsMvY3JfhNKP+WmWJIBt/BBu5r4GsgkobhmDEPE
	vp5feMRw6Vs9qehUr02/FiAgOkib2fVGmLTFtyxrzoJLl0fCGhIo5USgdYeKhGNG5qB3
	90RsE7sw484Wba8sIrO9y2YvGwe3/ZDP5VOyICh4YbYrnbaNL+rnxA2eoWtQXKD2/8AX
	hcdtx1wxb2/ZPJlfX2LLXbX291XK/JbesUUO3iEJsZhX3UMXkdcZFZPSGYmsztJuDPaH
	GZgN4cmSE4F35rbwTSFf/03dXcQoOT1M/p1ih0P0Cvi31ns6E5+JfT+e8OwSpMLE0H6x
	OEIw==
X-Gm-Message-State: AKaTC02SsPqTzJfJthz8VQou2SwW7OWFBvGaRdjb0Uye+h1xMiPeu2VgVb/Dgs+CR+auK6qOkxdh7kfviOumVg==
X-Received: by 10.28.230.197 with SMTP id e66mr29391615wmi.12.1480500911824;
	Wed, 30 Nov 2016 02:15:11 -0800 (PST)
MIME-Version: 1.0
Received: by 10.80.154.97 with HTTP; Wed, 30 Nov 2016 02:15:11 -0800 (PST)
In-Reply-To: <CAEYzJUFJgPEYTHw5-JWuuJHyyhAJzgDmaPVmF6oBvYgzKpMCog@mail.gmail.com>
References: <CAEYzJUFJgPEYTHw5-JWuuJHyyhAJzgDmaPVmF6oBvYgzKpMCog@mail.gmail.com>
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Wed, 30 Nov 2016 11:15:11 +0100
Message-ID: <CAEYzJUGhNF-Lf+CbnJsdwUuaioXsHkEL6yqj+Pq5m7Zx34_d5g@mail.gmail.com>
Subject: Re: Why is stdint.h so little used?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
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
X-List-Received-Date: Wed, 30 Nov 2016 10:15:14 -0000

On 30 November 2016 at 11:12, Bj=C3=B8rn Forsman <bjorn.forsman@gmail.com> =
wrote:
> Hi all,
>
> I see that grub has an stdint.h header in
> grub-core/lib/posix_wrap/stdint.h. But hardly any code use it. Why is
> that?

The only reason I can think of, in general, is if you want to support
pre-C99 toolchains. But in GRUB's case, the stdint.h header is
provided by the project's source code, so it'll always be available.
Even for pre-C99 toolchains.

Best regards,
Bj=C3=B8rn Forsman

