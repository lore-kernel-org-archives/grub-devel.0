Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTthV-00020g-6z
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 04:30:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTthT-00020K-3Z
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:30:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTthO-0001xc-Jd
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:30:50 -0400
Received: from [199.232.76.173] (port=37655 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTthO-0001xZ-CF
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:30:46 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:34586)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTthO-0004rR-1w
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:30:46 -0400
Received: by bwz5 with SMTP id 5so276891bwz.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 01:30:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=n+23A9lDMqYed0upm6ofPApsnLpwnuIYOZINdG/tlu8=;
	b=gX44oNZkTVT29Ipd61PYi5VDOLu2u9NDoA6b/Ic1n1H8mwmP7BwFT+QRW377BMcJgG
	aERKaAN9WMKjdvx/J4As/n2rz8cBQizNihs17G6KeF6huvYJzyuVKzKGqtz5/9pMgBz4
	VmCO9vB5DUlB2ywgiDQPY8+gyBZDX731sAq+8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qo6kDATytmQmMeQdUkta9gIeao3zhxGzxwIbtxotUKQ/+RJk5MrYU6jg0fU5GK8IX4
	zJYLmvjYoRb5fvFk3JyWIOpUZhme9wEdEReKiyEZTqsRye0gJdJRJhayr/W6Qj3mPluH
	n5cUHfsg1SithZndxvW5kk6ISRj4bAmJH8bpw=
MIME-Version: 1.0
Received: by 10.204.58.73 with SMTP id f9mr1782340bkh.164.1248337845202; Thu, 
	23 Jul 2009 01:30:45 -0700 (PDT)
In-Reply-To: <20090722004750.22269.52630.stgit@mj.roinet.com>
References: <20090722004743.22269.56117.stgit@mj.roinet.com>
	<20090722004750.22269.52630.stgit@mj.roinet.com>
Date: Thu, 23 Jul 2009 10:30:45 +0200
Message-ID: <d7ead6de0907230130p1067522etb7df4659544eb957@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/3] Eliminate grub_dl_call_init()
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Jul 2009 08:30:51 -0000

On Wed, Jul 22, 2009 at 2:47 AM, Pavel Roskin<proski@gnu.org> wrote:
> It's just two lines long and there is only one caller. =A0Besides, there
> is no equivalent for mod->fini.
This patch is fine for me
>
> ChangeLog:
>
> =A0 =A0 =A0 =A0* kern/dl.c (grub_dl_call_init): Remove.
> =A0 =A0 =A0 =A0(grub_dl_load_core): Call mod->init directly.
> ---
> =A0kern/dl.c | =A0 10 ++--------
> =A01 files changed, 2 insertions(+), 8 deletions(-)
>
> diff --git a/kern/dl.c b/kern/dl.c
> index ebde547..e2382d6 100644
> --- a/kern/dl.c
> +++ b/kern/dl.c
> @@ -393,13 +393,6 @@ grub_dl_resolve_symbols (grub_dl_t mod, Elf_Ehdr *e)
> =A0 return GRUB_ERR_NONE;
> =A0}
>
> -static void
> -grub_dl_call_init (grub_dl_t mod)
> -{
> - =A0if (mod->init)
> - =A0 =A0(mod->init) (mod);
> -}
> -
> =A0static grub_err_t
> =A0grub_dl_resolve_name (grub_dl_t mod, Elf_Ehdr *e)
> =A0{
> @@ -559,7 +552,8 @@ grub_dl_load_core (void *addr, grub_size_t size)
>
> =A0 mod->ref_count =3D 1;
>
> - =A0grub_dl_call_init (mod);
> + =A0if (mod->init)
> + =A0 =A0(mod->init) (mod);
>
> =A0 return mod;
> =A0}
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


