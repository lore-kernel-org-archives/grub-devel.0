Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1ho5iC-0008R4-V9
	for mharc-grub-devel@gnu.org; Thu, 18 Jul 2019 08:40:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46208)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1ho5iA-0008Pr-BD
 for grub-devel@gnu.org; Thu, 18 Jul 2019 08:40:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1ho5i9-0004FE-8Q
 for grub-devel@gnu.org; Thu, 18 Jul 2019 08:40:38 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530]:36926)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ho5i9-0004Eo-1p
 for grub-devel@gnu.org; Thu, 18 Jul 2019 08:40:37 -0400
Received: by mail-ed1-x530.google.com with SMTP id w13so30095107eds.4
 for <grub-devel@gnu.org>; Thu, 18 Jul 2019 05:40:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=3JrC0ADSon2173JtoWAkmK9UMF7zA1fneTwpLdLWXWs=;
 b=VdP/MGS/nG7k3tKFMQFnJykAp2osSuh4lPZEsCRKiBNUzTnBRvbPv7xfUElkfvZXqQ
 OMuuua4xEK075A4GSV4QO7rmaZSxMnDCm961aglIrFY1Ezi2LjEIqTfPBa3V9lnDWGUm
 GxGCMWRfCWGxEvEipgrz56rtXu/QGLpFi8k3gCPNHAueZ3A/LGj7rUmTz13etigEQL/j
 6x5Xhy7BylQlAB3j69pePApIa2cJgU+NXl0yoNIJi0+lmOl8Ra+kgJhkRKNrKfd3izLi
 EL6m88rn2PRvLn2nGSrC3lEmetAYCLUVQjL+We8MfMsoTRwFbuYuhKStr+GYndw7S/ff
 55qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=3JrC0ADSon2173JtoWAkmK9UMF7zA1fneTwpLdLWXWs=;
 b=aIwg1+mi3/LNt/bLKKXEGK6uRYyYhZ38fWHVEpLez3H+Zi020MRBUiKSgdzPejicAX
 e5Dg+S3jXyaLpSxwBNv6uvc0IJVj+nz7xviDA2jyIjuV50ARtN0WWtAor3B9NQ2su/1e
 NxP4v7g3TNwzVkwMj9NnGKezwCFX5T5OPpbTcskOgrAjrT7J9Zq28d0qEV/W/T1cROrI
 8f3jmdYkP88J28QHeMyhjkk9sIthtaZSfx+arYi9wz0QemCgl9U956MtQ+N16EeLefYQ
 VYV+1bzzfOnuwK7uHvhAq8Mu7xxxTqfPInYmpNY/C1XQFMc3VMdHVwG8444CSyQ08TRF
 pszg==
X-Gm-Message-State: APjAAAWcbUxXryJyTVPuNPg5vQx5yxYpbBj7TtlCnxpDiu3D9aA9+S1P
 AkHFy5KXWFm4fxp5E/OKhdXUxUBhMYgyQW5BwBuarbSF
X-Google-Smtp-Source: APXvYqxXUO3hwuKstADSdgygf/0UDjPoLwGpXFy/h9Jk9Gut+o8gestva3+hAmVoYa36soqtAM2vg4dZZW4/yapw0Ps=
X-Received: by 2002:aa7:d28a:: with SMTP id w10mr40212636edq.251.1563453635447; 
 Thu, 18 Jul 2019 05:40:35 -0700 (PDT)
MIME-Version: 1.0
References: <CANrL=y9yHdmaYQLC5FffiC80JE2KO4QrBWjygAtYWspzw0Z1hA@mail.gmail.com>
In-Reply-To: <CANrL=y9yHdmaYQLC5FffiC80JE2KO4QrBWjygAtYWspzw0Z1hA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 18 Jul 2019 14:40:21 +0200
Message-ID: <CAEaD8JMs=uyyF8qcAiyh1X9CmjjZz72_G67-tg4aj0J77DrbDA@mail.gmail.com>
Subject: Re: GRUB bug with UEFI mode on HP 250 G6 Notebook
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::530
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
X-List-Received-Date: Thu, 18 Jul 2019 12:40:39 -0000

We don't manage grub-installer. It's Ubuntu-specific wrapper

On Mon, Jul 15, 2019 at 10:25 PM Artyom Pozharov
<pozharovartyom@gmail.com> wrote:
>
> Hello, GRUB2 Developers. I noticed the critical error with GRUB-installer=
 package. Please, take attention to it. I can't install GNU/Linux distribut=
ions in UEFI, because this error appears. There are no problems with BIOS-c=
ompability mode. Thanks in advance! https://bugs.launchpad.net/ubuntu/+sour=
ce/grub-installer/+bug/1835664
> Yours sincerely, Artyom!
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

