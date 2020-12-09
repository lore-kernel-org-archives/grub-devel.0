Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kn3U0-000326-8u
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2020 12:42:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45736)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kn3Ty-0002zS-8w
 for grub-devel@gnu.org; Wed, 09 Dec 2020 12:42:30 -0500
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333]:38060)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kn3Tv-0007bF-Uv
 for grub-devel@gnu.org; Wed, 09 Dec 2020 12:42:29 -0500
Received: by mail-ot1-x333.google.com with SMTP id b62so2173507otc.5
 for <grub-devel@gnu.org>; Wed, 09 Dec 2020 09:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=jAlLl6J1a38Uxi8vxr6JucufotO/GPIlvve4Byd4tyc=;
 b=Tou8JMYrxDBOOBiyeAjC60S//8biOYg2znpr7js5Uzj0UfR8GOIFWiPSrEpnlLcBpI
 cwaBzcrmLeOSK9zGci5E+1jCzR6mMkECYPABJkvOvvns5rCtGTvssz2nbQrkW06aXPBf
 pVfnAO9SUR85hfM6kskvAMfkeBU0i52mZh0zTCXZk62kyUYkODbAaW0/1NADdpVHX7tR
 2PWmaEx8C94jsqBf4qtPfCNWJPKuWt9IT8elGn86ZayCSXflUIoVPtQIGULKOMB/HbNo
 +Sgd/XroY6GqjccOevuhhvp77qpyoroRR/Q/n0Hd9dOEcJL7GWdYcJqGikP9m1bM6uMe
 zbGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=jAlLl6J1a38Uxi8vxr6JucufotO/GPIlvve4Byd4tyc=;
 b=McSVeXSBjeXFs+e9UTQu6MrMeZM6l1gDEwqX02lfz5GzcBE6VVl1Qb1X3aDQn+hPP2
 ekKOSYxvx5Mz1J5sFC9wqsqgPBlugy5gd6/1Dy2UHKk8j7GY51Yp9M3CaRcsvaOGvRSW
 ERj0P0GCrg0Vo+fFT5KDe+JzA23jqyzAxM5WMpBlHO4GaEcvN9fVGpZ174EDzJF6//do
 ax7FSMY3Ez4vWyH6gImw5oemc4II60i7YahT8GXLRE6sHgRwH17vFUulsltM2pDyL7xb
 FMXoqTaG+wYeU/QtqcEEBaLaFRSMU+IwCJtGF6cOz5kKZVeQbWFhvaus4rQmE4rLvGDt
 y5/A==
X-Gm-Message-State: AOAM533euSJvxa1CnXAvxiFVy9SjDGM7anoGTDy9J47qKY/DuspkhGld
 7EMLonYQ8xiE83cEpeZvW4eOeA==
X-Google-Smtp-Source: ABdhPJwNFooznqiQXcZtXWjRuF33RbBg+0eIIMena+lOcNJ2jj4z4LpZh3U9RP5IdPvCYtugQ4Eq9A==
X-Received: by 2002:a9d:22ca:: with SMTP id y68mr2685099ota.22.1607535745781; 
 Wed, 09 Dec 2020 09:42:25 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id k63sm433856oia.14.2020.12.09.09.42.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2020 09:42:25 -0800 (PST)
Date: Wed, 9 Dec 2020 11:42:22 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Mips-arc tests ever work?
Message-ID: <20201209114222.3e4d90fa@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JOgcYOSJ07eATG+xHyHvCQyvm0WCxphepe-0AhccB3eyA@mail.gmail.com>
References: <20201205063355.3e8b9ce5@crass-HP-ZBook-15-G2>
 <CAEaD8JOgcYOSJ07eATG+xHyHvCQyvm0WCxphepe-0AhccB3eyA@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::333;
 envelope-from=development@efficientek.com; helo=mail-ot1-x333.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Dec 2020 17:42:30 -0000

On Wed, 9 Dec 2020 10:46:45 +0100
"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:

> I have added -M indy in my own branch but never released it

So I understand correctly, you have a -M indy in your branch of Qemu?
If so, is that what we should be using to get the mips-arc target?  Or
what do you recommend for getting the mips-arc tests working with Qemu?

> =D1=81=D0=B1, 5 =D0=B4=D0=B5=D0=BA. 2020 =D0=B3., 13:34 Glenn Washburn
> <development@efficientek.com>:
>=20
> > Hi,
> >
> > I'm looking into getting grub qemu testing working for the "mis-arc"
> > target. Is anyone running these tests successfully?  In grub-shell
> > that target passed the -M indy arguments to qemu.
> > qemu-system-mips64 is saying that that is an invalid machine type.
> > The available machine types are magnum, malta, mips, mipssim, none,
> > and pica61.  The indy machine type appears to not be available
> > since at least qemu 2.5, perhaps it was dropped some time ago?
> > According to wikipedia the SGI Indy originally used R4k processors.
> >  So would machine type mips be the one to use since its description
> > says "mips r4k platform"?  But then why wouldn't it already use
> > that machine type like the target "mips-qemu_mips"?
> >
> > So can anyone familiar with this tell me an appropriate machine
> > type of the above listed to use instead of indy?  Perhaps Vladimir
> > who committed that code can chime in?
> >
> > Thanks,
> > Glenn
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

