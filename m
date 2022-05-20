Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nrukT-0006cj-SB
	for mharc-grub-devel@gnu.org; Fri, 20 May 2022 01:00:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36976)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1nrukR-0006cY-KE
 for grub-devel@gnu.org; Fri, 20 May 2022 01:00:24 -0400
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b]:36840)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1nrukP-0000vc-VJ
 for grub-devel@gnu.org; Fri, 20 May 2022 01:00:23 -0400
Received: by mail-qt1-x82b.google.com with SMTP id v14so6269543qtc.3
 for <grub-devel@gnu.org>; Thu, 19 May 2022 22:00:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=date:from:to:cc:subject:message-id:mail-followup-to:references
 :mime-version:content-disposition:in-reply-to;
 bh=0mueUjtzu2iuL/av1KVKte+Kw5u8zv0R82/H2+23+GE=;
 b=cEdsBofOIQa3wwwSPDTNPFLVmEPVEie2dwChmirZtakw8VKnmDmST+Lj3V5YMo7noR
 Z0jHKtAOzOjbggX552vlzPq0B69S3h91n1JW23I2K3CbZrl9uH5bkkDFqdnCAl0y2/6J
 +3eo7wKDAFWtEAHBrnn13EPNv1/lN1Q12e6frTvqzmxi4gwJSrD04xdzPDovvDBrPLuh
 yvXl8Mwx4dvyNJeLenEgUQrteh0zX1JTQyw6QkW+BAiDjr3jzhZlIk5zHxm6U6I33p+B
 30Xgbr1fmVWKReUhIxHw8gcW1HEukKFEKJ8z6KTNcYZ0meuh3kzDlrQ9gpSY7prCH65n
 nx9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id
 :mail-followup-to:references:mime-version:content-disposition
 :in-reply-to;
 bh=0mueUjtzu2iuL/av1KVKte+Kw5u8zv0R82/H2+23+GE=;
 b=grZ+7xXMTq3pae+aD12rgK4l506s/moSX0Nch6GFiylvu7H63yRMEq4JwMO13epMiU
 OlWp+3AVXsjs06q7OZGy98S3xYFORznsnB3TdAxs1XuNLAQ18rj7V7yNu0iKi9Ery9Uq
 09UQqdfKpzxQu3OkzfIL+02pVjxpG0PHq74va9ibqLsxKQMXFt1RMNKnlO2ECdyVuVEe
 +0KlyzT//kInzos/SJu8wFC5gDb+qQKaq9zYWjlwWQ5ztdzVDwxmHy8cONqYAV/SgzH2
 0iXAANzM0dah2UAcqkBZsL9wsukJ/wm8+PpetaICT6/cvrvxMXUXxY4JgFQ/MvkY7QMQ
 yAUA==
X-Gm-Message-State: AOAM53051xHxD8wK8nqhcqOq3DvhwY9G4wJtssAy5+nTslK8kLMY5viM
 ah0srtrWfZjhi7BxtTIFhDQ=
X-Google-Smtp-Source: ABdhPJyS8CfJNk1P+AlFPRvlr9Ktq8IN9KwAS9Y4TXKyE+ZD7QAAIWYvoHoSO0piGq0GaGKEZOLLsQ==
X-Received: by 2002:ac8:5a16:0:b0:2f4:3ba:c22f with SMTP id
 n22-20020ac85a16000000b002f403bac22fmr6476276qta.161.1653022820004; 
 Thu, 19 May 2022 22:00:20 -0700 (PDT)
Received: from dj3ntoo (88.sub-72-109-207.myvzw.com. [72.109.207.88])
 by smtp.gmail.com with ESMTPSA id
 i186-20020a3754c3000000b0069fc13ce23dsm2515763qkb.110.2022.05.19.22.00.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 May 2022 22:00:19 -0700 (PDT)
Date: Fri, 20 May 2022 00:00:16 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir phcoder Serbinenko <phcoder@gmail.com>,
 grub-devel <grub-devel@gnu.org>, Paul Menzel <pmenzel@molgen.mpg.de>,
 Robbie Harwood <rharwood@redhat.com>
Subject: Re: [PATCH v3] grub-mkconfig linux: Fix quadratic algorithm for
 sorting menu items
Message-ID: <YocgYMyoa5EGRqJs@dj3ntoo>
Mail-Followup-To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Daniel Kiper <dkiper@net-space.pl>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir phcoder Serbinenko <phcoder@gmail.com>,
 grub-devel <grub-devel@gnu.org>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Robbie Harwood <rharwood@redhat.com>
References: <20220505142456.58107-1-mathieu.desnoyers@efficios.com>
 <20220519183603.i2i4qz67ume3eagd@tomti.i.net-space.pl>
 <1711366171.63066.1652993574862.JavaMail.zimbra@efficios.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="/O5j8RJLA85t66oK"
Content-Disposition: inline
In-Reply-To: <1711366171.63066.1652993574862.JavaMail.zimbra@efficios.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 20 May 2022 05:00:24 -0000


--/O5j8RJLA85t66oK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, May 19, 2022 at 04:52:54PM -0400, Mathieu Desnoyers wrote:
> ----- On May 19, 2022, at 2:36 PM, Daniel Kiper dkiper@net-space.pl wrote:
> > Did you consider Oskari's comment sent in the other email?
>=20
> I just did, sorry for the delay, I missed his email because it was only
> sent to the list.

My bad. That's on me for making assumptions on how people filter mailing
lists from their inbox.

Hopefully this one will arrive sooner ;)

- Oskari

--/O5j8RJLA85t66oK
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCYocgVgAKCRCp8he9GGIf
EWzNAQDMXB5bS9eUUpziHOC6XtuAZ4XdlhK/8nymmg6KCULpMgD/ZODPV3iALvCK
QuuT2nheWb4bG59eoydlKUikDDUXnwA=
=zjWv
-----END PGP SIGNATURE-----

--/O5j8RJLA85t66oK--

