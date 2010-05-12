Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OC42H-0008Kx-Uc
	for mharc-grub-devel@gnu.org; Wed, 12 May 2010 00:59:09 -0400
Received: from [140.186.70.92] (port=38758 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OC42E-0008Kg-ER
	for grub-devel@gnu.org; Wed, 12 May 2010 00:59:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OC42D-0005zs-4b
	for grub-devel@gnu.org; Wed, 12 May 2010 00:59:06 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:54170)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OC42D-0005zf-11
	for grub-devel@gnu.org; Wed, 12 May 2010 00:59:05 -0400
Received: by vws7 with SMTP id 7so2847070vws.0
	for <grub-devel@gnu.org>; Tue, 11 May 2010 21:59:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=BSFKa9mLW0T7/tuRGwsn++lWAEV2FW547JZmVo92XjY=;
	b=Duda0jM5HMeZ6wiURvbnmV/+wA+Fy9oRwtKxYX0eD7krx/6qCBf6hLBwvIi0MRpN+C
	kTFhC7rdsvh2bewjpqH74DJ6/qRVRvnr53shIV6EpvKlyoQgywZNlSd3a2r8x5LGUyvB
	lXz+81Jrk8odBnqINZlxj+7bsv7X81PDRSGcg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=sVgON9JuC7EO2LirGkUcLmlTEbsRzTbk8ghcouD43S+BTNKY/UOuoXJ7prZUN1NCaN
	S2DXgJXU39+Vnq7XJ6v0yYc9cakCPr+0bc1zMVBQvck2vRI1rehwbKGRQP8T0qi3kNvI
	iuwgBiErrpg12YNbMiW4NxiwTRvrfqZheJxz0=
MIME-Version: 1.0
Received: by 10.220.107.137 with SMTP id b9mr5250078vcp.107.1273640341537; 
	Tue, 11 May 2010 21:59:01 -0700 (PDT)
Received: by 10.220.81.132 with HTTP; Tue, 11 May 2010 21:59:01 -0700 (PDT)
In-Reply-To: <4BE6BB3D.4040501@gmail.com>
References: <p2gd019d53c1005050158qe8e19b40xf96805ab877b4d12@mail.gmail.com>
	<4BE6BB3D.4040501@gmail.com>
Date: Wed, 12 May 2010 10:29:01 +0530
Message-ID: <AANLkTik6CFRXaH2TQAT1jyqfBrgkhoCu4Hs4OQnGGOwW@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Function parameters support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 12 May 2010 04:59:07 -0000

2010/5/9 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> The only place where new scope is added or removed is:
> + =A0grub_list_push (GRUB_AS_LIST_P (&scope), GRUB_AS_LIST (&new_scope));
> +
> + =A0ret =3D grub_script_execute (func->func);
> +
> + =A0grub_list_pop (GRUB_AS_LIST_P (&scope));
> +
> So you can actually do sth like:
> int current_script_argc;
> char *current_script_args;
>
> And have an update function with:
> saved_args =3D current_script_args;
> saved_argc =3D current_script_argc;
> current_script_args =3D ..
> current_script_argsc =3D ...;
> ret =3D ....;
> current_script_args =3D saved_args;
> current_script_argc =3D saved_argc;

Yes, replaced it as above as part of adding $@ and $* support.

>
> - =A0grub_env_set ("?", errnobuf);
> + =A0grub_script_env_set ("?", errnobuf);
> Any use of this change?
>

No, is reverted back :-)



thanks,
--=20
bvk.chaitanya

