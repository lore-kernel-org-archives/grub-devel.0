Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oc1vg-00050L-Mr
	for mharc-grub-devel@gnu.org; Thu, 22 Jul 2010 15:59:40 -0400
Received: from [140.186.70.92] (port=55134 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oc1vd-0004zV-IA
	for grub-devel@gnu.org; Thu, 22 Jul 2010 15:59:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <raphael.bossek@googlemail.com>) id 1Oc1vc-00079E-BX
	for grub-devel@gnu.org; Thu, 22 Jul 2010 15:59:37 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:42172)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <raphael.bossek@googlemail.com>) id 1Oc1vc-00078p-7C
	for grub-devel@gnu.org; Thu, 22 Jul 2010 15:59:36 -0400
Received: by fxm20 with SMTP id 20so5135438fxm.0
	for <grub-devel@gnu.org>; Thu, 22 Jul 2010 12:59:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type:content-transfer-encoding;
	bh=Y8v8IIJtXU7CtnkfnRzNFMepNfs/RTVENKjNhx+gUfg=;
	b=j35lvLtXz81BIT51xNnm7r7QJXLAxOqMT7FjO0aD8n5JVje28X3wAq7pnMVgaxZDuV
	NeQ6mNcXntOSuCWxfWqJdUo2fTBt71fMtwRXOMSvbnWqmuoW8mjxhakju8zW9bq4HyFK
	J7SwY+6IbbbJ0bJzzp4A6+f70qJ5gxwwFGUrk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	b=P0ez8sqGc84T97yOegCJCg+3gD4Jv0Dndh/u1V55KT6hSWeXojtNCuu2K+B7ZNbnkL
	hAR6bSkvxA4GIbK4nZPCsNfA5N7eqhejFfmwjuOAdfdS1ql18QGmSma6+BuK4w//o1Vp
	q2TYeEyWDyh4NCT1aVXo6nuOmgF5IPx85DGH4=
MIME-Version: 1.0
Received: by 10.239.153.80 with SMTP id y16mr121737hbb.149.1279828774232; Thu, 
	22 Jul 2010 12:59:34 -0700 (PDT)
Sender: raphael.bossek@googlemail.com
Received: by 10.239.161.200 with HTTP; Thu, 22 Jul 2010 12:59:34 -0700 (PDT)
In-Reply-To: <4C45A606.8010201@gmail.com>
References: <AANLkTimuEVXO54WIN0jcJdaMgteiUA6F-TqGB4IrZqor@mail.gmail.com>
	<4C45A606.8010201@gmail.com>
Date: Thu, 22 Jul 2010 21:59:34 +0200
X-Google-Sender-Auth: wa6SjNlnE6ELx8VpvAxjoGyVGk8
Message-ID: <AANLkTilOKTx97NNN5zbFG-1nxQ_-ZqRkDKSQYbJAvBIa@mail.gmail.com>
From: Raphael Bossek <bossekr@debian.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: phcoder@gmail.com
Subject: Re: [PATCH] Software RAID (fakeraid) support for Linux device mapper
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
X-List-Received-Date: Thu, 22 Jul 2010 19:59:39 -0000

2010/7/20 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Please avoid compressing patches. Perhaps it saved you 0.1 seconds of
> transfer time but it delayed the review because it's so annoying to have
> to exit from mailer for this.
Ok, next time.

> =C2=A0static int
> -grub_util_is_dmraid (const char *os_dev)
> +grub_util_is_lvm (const char *os_dev)
> =C2=A0{
> =C2=A0 if (! strncmp (os_dev, "/dev/mapper/nvidia_", 19))
> =C2=A0 =C2=A0 return 1;
> nvidia_ isn't lvm-related. Why do you want to name it lvm?
confirmed

> - =C2=A0if (!strncmp (os_dev, "/dev/md", 7))
> + =C2=A0if (grub_util_is_mdraid (os_dev))
> Since this function isn't reused it only increases number of lines of cod=
e.
confirmed

> + =C2=A0if (! realpath (os_dev, path))
> + =C2=A0 =C2=A0return 1;
> We use realpath (os_dev, NULL);
Ok, I'll change this.

> +
> + =C2=A0return ! strncmp (path, "/dev/dm-", 8);
> This check fails if devices in mapper aren't symlinks. Aren't there any
> better way using libraries?
I'll check the API from devicemapper library. Maybe udev, I do not
know right yet.

> +#ifdef HAVE_DEVICE_MAPPER
> + =C2=A0GRUB_DEV_ABSTRACTION_DM,
> +#else
> + =C2=A0GRUB_DEV_ABSTRACTION_DM_RESERVE_THIS_VALUE_NOTFORUSE,
> +#endif
> Why do you need distinguish dm from mdraid. In any case #if is useless:
> just use:
> + =C2=A0GRUB_DEV_ABSTRACTION_DM,
Ok, I'll remove this.

I intent to recreate the patch based on an a new release of grub2 for Debia=
n.

Greetings,
Raphael

