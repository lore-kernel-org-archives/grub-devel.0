Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5Rhy-0001Kg-B9
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2022 08:22:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1p5Rhw-0001KB-Fk
 for grub-devel@gnu.org; Wed, 14 Dec 2022 08:22:00 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1p5Rht-0004p0-0u
 for grub-devel@gnu.org; Wed, 14 Dec 2022 08:21:59 -0500
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 190954432A
 for <grub-devel@gnu.org>; Wed, 14 Dec 2022 13:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1671024113;
 bh=oUFwrHbTuS4PxDfMqSi1V8zUp7Dx2CHi1RZbbh3eo9U=;
 h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type;
 b=NX98wt2p6jWQ30wO7H/WHjLdrpTztf0U54gi3JPVIi79z2o/WKQ3EYDkS5AarrRCc
 R8Bi9ndPH7zLvJqPFRrpDrNTmbGgxs96xLNPNzQEbFeJwo37Mtxb/OZQiENbOkZWCC
 HeFYiGdGbdgMFZCDZrPXCz+bBUzJte5bW9TPdf3Th1UzgMo8ch22yV9vdtSWAsIdnF
 2Rd0/YGcSF6LWDWcYqYk7Gjh4MH16LWfhnNaOe77tAosdcoBxEy3iBwlbVa4EPLpFG
 6TcNffFNfcwPFn3+GJjm1SI5sQeyxqsi+F8sJ1wHwJA6kedxrYBVWJtcIvt6mQ3rz9
 4NK/KDYM/beGQ==
Received: by mail-ed1-f71.google.com with SMTP id
 b13-20020a056402350d00b00464175c3f1eso9534636edd.11
 for <grub-devel@gnu.org>; Wed, 14 Dec 2022 05:21:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-disposition:mime-version:accept-language:message-id:subject
 :cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=oUFwrHbTuS4PxDfMqSi1V8zUp7Dx2CHi1RZbbh3eo9U=;
 b=E+UtSiGpjQ3i4KtIqL7dsKzZaiyW/+9O0z14Wxye0gyP8/Jg/N8S0BQWvsCCIoWXqN
 XII9/AzIneNJwz9D6fTYes+KeU/TeNlWCO8+DT+kH2tPHUNl9TtsQeH8e/J/oPCiMVQM
 m4gG0SfSqBg7d0G7ndI1FCTziLDySqS6ruxaePxEaZA/DINhehoBresdtk48jTHcfmw+
 xQoSNRcF69yHyNnvDb5TN/c7kCPHOcb98PlAEar9Vbt87VvaGtXlL2d+1pbhgabRBWHs
 MLcptsO7u307wIAv3gGn4PjeA5CV0kiQY9SKLc1csNll4i8AGHHQNxkVnzUFfm2yieNU
 zyhw==
X-Gm-Message-State: ANoB5pmBypgNAkd1UGIDEuD6zbciVbnfsX5TyDK6+vqfVK24LCD2nhgn
 rhilfDgevMo0bZhsTG17eLykVAleTg/6RGhvLP+HCJUoHj4K9IRQsechaktenvDDT+bUuKD0WRn
 2k/PvXkqR3CIKjXVRg3HLfnmjg1Pj
X-Received: by 2002:aa7:dbd1:0:b0:461:1a4b:60df with SMTP id
 v17-20020aa7dbd1000000b004611a4b60dfmr21021957edt.24.1671024111950; 
 Wed, 14 Dec 2022 05:21:51 -0800 (PST)
X-Google-Smtp-Source: AA0mqf7bV/Qm6zyPaG6cClDJLyiOj7mPR7cuiD8TwFUCgY0lZkRbYKY/AG1n2gt0IUmLQkf5vKV6UA==
X-Received: by 2002:aa7:dbd1:0:b0:461:1a4b:60df with SMTP id
 v17-20020aa7dbd1000000b004611a4b60dfmr21021943edt.24.1671024111656; 
 Wed, 14 Dec 2022 05:21:51 -0800 (PST)
Received: from jak-t14-g3 ([2a02:908:2812:7d20:8d5b:9b04:1378:87b8])
 by smtp.gmail.com with ESMTPSA id
 c12-20020a170906340c00b007c0f2c4cdffsm5900840ejb.44.2022.12.14.05.21.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 14 Dec 2022 05:21:50 -0800 (PST)
Date: Wed, 14 Dec 2022 14:21:49 +0100
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Jeremy Szu <jeremy.szu@canonical.com>
Subject: Handling large allocations (bypassing mm?)
Message-ID: <20221214132149.2tbx3qla75g7yhns@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="batpyxnnyn5e6b6j"
Content-Disposition: inline
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Dec 2022 13:22:00 -0000


--batpyxnnyn5e6b6j
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

so I want to bring this discussion here that I had mostly with myself
in the past days on IRC.

As some of you know, we had a couple issues with large initrds in
Ubuntu, Jeremy posted a patch series earlier about mmunlimited.

I wanted to propose a more fine-grained approach, as well as a
more generic approach to handling large allocations.

The first issue one experiences when opening large initrds is
that grub_file_open() calls grub_verifier_open() which simply
grub_malloc()s a buffer for the size of the file.

Later, for initrd, we have to allocate it a second time, in
the upstream tree that happens via relocator, in the rhboot
tree it allocates directly from EFI.

Now my basic proposal is quite simple: We make grub_malloc()
and that relocator allocation code bypass the grub memory
management altogether and just do raw EFI page allocations
(provide two function pointers grub_mm_allocate_pages and
grub_mm_free_pages, and just call them if allocation size
is large[1]). e.g. at the start of grub_malloc:

    if (len > @100 pages@ && grub_mm_allocate_pages !=3D NULL) {
        ret =3D grub_mm_allocate_pages_below(@4GB@, ..., ROUND_TO_PAGES(siz=
e));
        if (ret =3D=3D NULL)
            ret =3D grub_mm_allocate_pages_below(@infinity@, ..., ROUND_TO_=
PAGES(size));
        return ret;
    }

Allocating those below 4GB and only falling back to >4GB when we
run out of space allows us to avoid most issues where DMA fails
above 4GB.

But then we also patch grub_file_read() to check if the target buffer
is located above 4GB and if so, use bounce buffers to copy
data so that we avoid even more of those issues, so we add to
the start of it something like:

    if ((grub_addr_t) buf > @4GB@) {
        return read_bufferedfile, buf. len)
    }

where grub_file_read_with_buffer is like in rhboot's EFI loader:

    #define BOUNCE_BUFFER_MAX 0x1000000ull

    static grub_ssize_t
    read_buffered(grub_file_t file, grub_uint8_t *bufp, grub_size_t len)
    {
      grub_ssize_t bufpos =3D 0;
      static grub_size_t bbufsz =3D 0;
      static char *bbuf =3D NULL;

      if (bbufsz =3D=3D 0)
        bbufsz =3D MIN(BOUNCE_BUFFER_MAX, len);

      while (!bbuf && bbufsz)
        {
          bbuf =3D grub_malloc(bbufsz);
          if (!bbuf)
        bbufsz >>=3D 1;
        }
      if (!bbuf)
        grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("cannot allocate bounce buff=
er"));

      while (bufpos < (long long)len)
        {
          grub_ssize_t sz;

          sz =3D grub_file_read (file, bbuf, MIN(bbufsz, len - bufpos));
          if (sz < 0)
        return sz;
          if (sz =3D=3D 0)
        break;

          grub_memcpy(bufp + bufpos, bbuf, sz);
          bufpos +=3D sz;
        }

      return bufpos;
    }


Now we still end up allocating each file twice, but we allocate
and release the verifier copy to the EFI system. This means that
we allocate a lot less regions and have outsourced the problem
of releasing the memory after it's been used to the firmware :)

Of course ultimately we would want to avoid the double
allocation altogether, so it might make sense to provide
a way to directly allocate the buffer we need, such as:

void * (*grub_allocator)(size_t bytes);

grub_file_t grub_file_open_alloc(const char *name,=20
                                 enum grub_file_type type,
                                 grub_allocator allocator);

or a function that simply reads a file at a path into a buffer:

void *grub_file_open_read_close(const char *name,=20
                                enum grub_file_type type,
                                grub_allocator allocator);

The latter simply allocates the buffer by calling allocator,
reads into it, then verifies the content using verifier
framework before returning it.

So if we want to load an initrd, we write a function that
allocates an initrd using whatever policies the kernel needs
there, and then do

initrd_buf =3D grub_file_open_read_close(path,=20
                GRUB_FILE_TYPE_LINUX_INITRD | GRUB_FILE_TYPE_NO_DECOMPRESS,
                initrd_alloc);

and then we're done and don't need to allocate and read
each file twice.

But that seems like a 2nd step that's a bit more complex
than bypassing the MM for large allocations and using bounce
buffers for >4GB targets in grub_file_read().

[1] What is large? Perhaps it's just 100 pages, perhaps it's
    4 MB. It depends on how different the performance is for
    the EFI call round trip vs doing it in our mm.

--=20
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

--batpyxnnyn5e6b6j
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEET7WIqEwt3nmnTHeHb6RY3R2wP3EFAmOZzesACgkQb6RY3R2w
P3H+SA/8CAcK8D+r2vzQhzKIyzB13IHuCZkC7H51i3klg776u9MbtJDGaQYaPL0R
zDcz6IWNIkL+eOE1I0Bw1APTwd97XXF+9LyupLKRaF4TVrshC/Z3CkkMgiFAN10Q
L1q7EtNuXNPfQI9AtazcWZJ+ZI0XGlAsibZxSYL4RMfjXYLErS/biGO0Jjfv0pl7
TfCMdUM1J6iWYfLO3iw7rtRtCu33gssz3BDchpxPU/YhovhO1tb1DYjcz7tKGsxe
paiInsY2iedsbl2TivfjwqfdbZ+1xGUkEb9ZM+tepadc3MlvbrRin0nRVv5IkxAw
e+uCXB3epu3MY87lq2qfRZ3Zyr7xxtAIFSENH3yeXhZcPMZe2Mdy2FPuDIdnFyoa
pnmKR2MVfNYoE2JA2htTVapwknrySdBmxYQqGvbai2yDW20CYUW1j4eyZidTk1k9
ATmzLkrsZwrTDGlH8pIiVVKaXIZ9roCz353ZNTV5q9hYzna/LJ4eHZMqlCPwYzKJ
Y2vS54irBWMswBswex6OmnifjgTd24KQ1BTv6YF2D9SIS8MWHqlHDglWKvuAbOMR
R0yPF2A78qsJ2TySPTipe5ELOaCJ4hHzMYmX4pDQdr1A4uAXswkIAW4vKcxntGYf
pRhsGBeIPEfo3rh3fbqUQOk93iTgTdGGvkGHwest8QYkkqbn9lg=
=qt7D
-----END PGP SIGNATURE-----

--batpyxnnyn5e6b6j--

