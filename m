Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmOSa-0001Z1-5x
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 16:54:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57476)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <trini@konsulko.com>)
 id 1kmOP6-0007FI-GE
 for grub-devel@gnu.org; Mon, 07 Dec 2020 16:50:44 -0500
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733]:46194)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <trini@konsulko.com>)
 id 1kmOP4-0003v0-MZ
 for grub-devel@gnu.org; Mon, 07 Dec 2020 16:50:44 -0500
Received: by mail-qk1-x733.google.com with SMTP id b144so14149587qkc.13
 for <grub-devel@gnu.org>; Mon, 07 Dec 2020 13:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=konsulko.com; s=google;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=/ZcCG7pADF2Oan3XaaLEvoIyvCq89Mhc+GwW8vVvIrY=;
 b=Lozzj4GfI580ONqAuCJKC3AAbdqg1jhqs2wm7PT4W0lBO7ssjToZ1C5s6xMzXBuy2Q
 RANmCAIdVLZ8U6O5cFiEnSTK/M3L+2NbtbQNUHJLTwHedrzizOas4aZSk09mnrHh2fO6
 J1Lq1zy1/7zESVTeOQjjTpj7b3wkCAVA4oQPI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=/ZcCG7pADF2Oan3XaaLEvoIyvCq89Mhc+GwW8vVvIrY=;
 b=q6ZcdcJ/TuX8s6Ux2rq/ciA3OoofODbusXvwQLNKe+3tD9jSZcIAeltaQ2P+RuKZq5
 FPBSCwgI56SKwzkQukGeSmTX+biLUEB9j/pIGvK5Hx3onsHWj0JR9cNy6KkH9gfWl17t
 ybhen59PD0jOwY12VtoP9XHpzn9+E/eMlWuKkUyVxmWu5c/yzy+39MGyjoY841KsiHUl
 PoT/+oOwqCJNAd26lUST//LFlFsAaxcXNoXzuTwQ2G6SpRbgBtPsGSHIIQYTef5M3MSE
 PsESUXyQ6tenX67oZk7p+BceuWI/eQIgZ5dOyFucdLeKhHL9Gmlqb1ZDVZhnjnc93VVM
 XHLA==
X-Gm-Message-State: AOAM533tLmWedF930QoNqaUZ8k/3u2Q7zvxip4vXTd8nQom1ESlGfv+Q
 Eg+LKZLZhN8FUXtUFgdsJMZbLg==
X-Google-Smtp-Source: ABdhPJz6FCbeMXa2G2maw67GOiOFfbP8/C/NR5x0geY5gSM9+hW8KXY+f/apvUvqCtKzzryrb+b0Nw==
X-Received: by 2002:a05:620a:6c8:: with SMTP id 8mr963037qky.176.1607377837079; 
 Mon, 07 Dec 2020 13:50:37 -0800 (PST)
Received: from bill-the-cat (cpe-65-184-135-175.ec.res.rr.com.
 [65.184.135.175])
 by smtp.gmail.com with ESMTPSA id b14sm11970109qtx.36.2020.12.07.13.50.34
 (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
 Mon, 07 Dec 2020 13:50:36 -0800 (PST)
Date: Mon, 7 Dec 2020 16:50:32 -0500
From: Tom Rini <trini@konsulko.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Wim Vervoorn <wvervoorn@eltan.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, coreboot@coreboot.org,
 LKML <linux-kernel@vger.kernel.org>, systemd-devel@lists.freedesktop.org,
 trenchboot-devel@googlegroups.com,
 U-Boot Mailing List <u-boot@lists.denx.de>, x86@kernel.org,
 xen-devel@lists.xenproject.org, alecb@umass.edu,
 alexander.burmashev@oracle.com, allen.cryptic@gmail.com,
 andrew.cooper3@citrix.com, ard.biesheuvel@linaro.org,
 "btrotter@gmail.com" <btrotter@gmail.com>,
 dpsmith@apertussolutions.com, eric.devolder@oracle.com,
 eric.snowberg@oracle.com, hpa@zytor.com, hun@n-dimensional.de,
 javierm@redhat.com, joao.m.martins@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com,
 krystian.hebel@3mdeb.com, leif@nuviainc.com,
 lukasz.hawrylko@intel.com, luto@amacapital.net,
 michal.zygowski@3mdeb.com, Matthew Garrett <mjg59@google.com>,
 mtottenh@akamai.com, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 piotr.krol@3mdeb.com, pjones@redhat.com, roger.pau@citrix.com,
 ross.philipson@oracle.com, tyhicks@linux.microsoft.com,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [SPECIFICATION RFC] The firmware and bootloader log specification
Message-ID: <20201207215032.GN32272@bill-the-cat>
References: <20201113235242.k6fzlwmwm2xqhqsi@tomti.i.net-space.pl>
 <CAODwPW9dxvMfXY=92pJNGazgYqcynAk72EkzOcmF7JZXhHTwSQ@mail.gmail.com>
 <6c1e79be210549949c30253a6cfcafc1@Eltsrv03.Eltan.local>
 <9b614471-0395-88a5-1347-66417797e39d@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="/HtAX+RUajEpU4A/"
Content-Disposition: inline
In-Reply-To: <9b614471-0395-88a5-1347-66417797e39d@molgen.mpg.de>
X-Clacks-Overhead: GNU Terry Pratchett
User-Agent: Mutt/1.9.4 (2018-02-28)
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=trini@konsulko.com; helo=mail-qk1-x733.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 07 Dec 2020 16:54:19 -0500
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
X-List-Received-Date: Mon, 07 Dec 2020 21:50:44 -0000


--/HtAX+RUajEpU4A/
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2020 at 02:23:23PM +0100, Paul Menzel wrote:
> Dear Wim, dear Daniel,
>=20
>=20
> First, thank you for including all parties in the discussion.
> Am 04.12.20 um 13:52 schrieb Wim Vervoorn:
>=20
> > I agree with you. Using an existing standard is better than inventing
> > a new one in this case. I think using the coreboot logging is a good
> > idea as there is indeed a lot of support already available and it is
> > lightweight and simple.
> In my opinion coreboot=E2=80=99s format is lacking, that it does not reco=
rd the
> timestamp, and the log level is not stored as metadata, but (in coreboot)
> only used to decide if to print the message or not.
>=20
> I agree with you, that an existing standard should be used, and in my
> opinion it=E2=80=99s Linux message format. That is most widely supported,=
 and
> existing tools could then also work with pre-Linux messages.
>=20
> Sean Hudson from Mentor Graphics presented that idea at Embedded Linux
> Conference Europe 2016 [1]. No idea, if anything came out of that effort.
> (Unfortunately, I couldn=E2=80=99t find an email. Does somebody have cont=
acts at
> Mentor to find out, how to reach him?)

I believe the main thing that came out of this was the reminder that
there was an even older attempt by U-Boot to have such a mechanism, and
that at the time getting the work accepted in Linux faced some hurdles
or another.

That said, I too agree with taking what's already a de facto standard,
the coreboot logging, and expand on it as needed.

--=20
Tom

--/HtAX+RUajEpU4A/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQGzBAABCgAdFiEEGjx/cOCPqxcHgJu/FHw5/5Y0tywFAl/Oo6UACgkQFHw5/5Y0
tywf8Qv+L4APGvoo04UfMbodnLWALTyJgHeFXO5lXNUc1MVcmDGlZImiPdj72ky9
E8YqQQS1D5zoRlQrHXefKqKxUHPcmHnSYGkwC3xfBX7yrvxB8ggEbbrA1uWBZm+2
mXpJhP9wPwUzAJYGriknNOA4Ly6UVpgSljQCwKSRPSVAOXr90A9bWsQLktAqrkH5
QdWwrpKAS1XaOPvnWYWyFs6dTQjqxfGngG+9zWio8JFwj9tFHTvZgI3Nqzi+8+N5
7bBRqyvEkpni2VoQi20RQSiWwdVw21r8ezlP4Zx8HkW4LqoqZIEpY2pa2UVkDb8b
phjIxsZqG4lCy9sP4byqcAQnu1h0FFzSdKFuBpRJi3VJaQ0gJ2g0ySPzBSCDu4Va
5qIVE/64uMhIhgU3cYr+7pi/bgw8LoGNnjOBh9d4CVYh61M2EWSEA9f227tlAWlJ
YK0wpz6REoq0TRpRHwr313pkdMHefe9dWaJ2ul4tSud420mQ+zzFZ+ghLywLSo0w
vAPmRdwM
=tVGW
-----END PGP SIGNATURE-----

--/HtAX+RUajEpU4A/--

