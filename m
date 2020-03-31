Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJEL2-0001rS-36
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2020 06:41:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51250)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <cj@engelsted.org>) id 1jJEKz-0001qW-2D
 for grub-devel@gnu.org; Tue, 31 Mar 2020 06:41:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <cj@engelsted.org>) id 1jJEKx-00077C-03
 for grub-devel@gnu.org; Tue, 31 Mar 2020 06:41:40 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231]:46789)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <cj@engelsted.org>) id 1jJEKv-000748-My
 for grub-devel@gnu.org; Tue, 31 Mar 2020 06:41:38 -0400
Received: by mail-lj1-x231.google.com with SMTP id r7so13757726ljg.13
 for <grub-devel@gnu.org>; Tue, 31 Mar 2020 03:41:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=engelsted.org; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=0Y8rcyA8XxpqC7bfLuu2Aw9JFt1maZPU8H3NdFWSKeY=;
 b=ezwed0P86YZVN9uiQi2bIP6/fwjOBaexug2POhtt/YWC9yCcHe49EvJIVG55V49CUj
 1b4D72ONQzdApURwOUd5FxITaH5nf9zZ1dlHRHsL6wOmxv38MboRM3CMf7LOmxKlfoz3
 G/YiLnn2QZDPSgyuqtju5Xp1ZekImu4ZlMXoG7N+byXk8uQXt20kOYNTb52/m/w5jJZp
 Dz84gh5C8lmIIN3fA15S7di8yFCM+tgqTDD2CJ3uDS+GQ1WODz/Bc/ECjakOOrWaG/8e
 QW62io28oUShkb/KiH6dGiJcHlyrLwHSzJS8PNHCvSjt0Qgwv54uEqrBeYyApLFcndPl
 t6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=0Y8rcyA8XxpqC7bfLuu2Aw9JFt1maZPU8H3NdFWSKeY=;
 b=IIWnQ3X3+RsToLAtbNwtFWIiw9xBNGvqqUydbU/TW89BM7iTdQbTOdUlTICdn6GDFG
 aGIps6kBMxiZQiQoFJB2fg5ZjI8JfKRv1K1rmqRT/P2uHofWez3H4gkSL6fAcpcJBjvk
 pvYgt/MI1k61Tdz4wVzijmfx5B8XqDQE86STUQALgNDI/6hUafZ4xL+dO07ppPf0TCrN
 rz2O9hifIvJSRktJ7hk9W/J8PlAa28qq6K+KniVJe2S/4Xj1Q/Kw2RjcveCeB6dOGWPN
 8yEX7e0PnIzXuF0bZaSmD3n+6+NOocOflK0/Xjha+0le2YxK7q/eN28+ziTc8U1YC/k+
 Ja3A==
X-Gm-Message-State: AGi0PuZqB0ZJJKaNAydKvaWGwR5kwMcHKvAJZ217E7Ta5+i1H4qJZE57
 Sv7xdp/r2PKQspeQSdcGUOlWBqczD9zPu5s3YcoWyw==
X-Google-Smtp-Source: APiQypIK32cIEfduaclQix9jmZhi5inRKjzS4iUo4jLE2iopXocpUkp4Ec2kkrl7NkiXyFWyQ5OCe+D6vQDSTrhclI4=
X-Received: by 2002:a2e:85c6:: with SMTP id h6mr9240169ljj.218.1585651294922; 
 Tue, 31 Mar 2020 03:41:34 -0700 (PDT)
MIME-Version: 1.0
References: <CADjYd4xo+7KycN4EpeW0xwFTiNc1ha=Ydih86F-RYv-N3r5Agg@mail.gmail.com>
 <eea9c493-fedb-76bb-150a-16cd362d2b97@molgen.mpg.de>
In-Reply-To: <eea9c493-fedb-76bb-150a-16cd362d2b97@molgen.mpg.de>
From: =?UTF-8?Q?Christian_E=2E_J=C3=B8rgensen?= <cj+grub-devel@engelsted.org>
Date: Tue, 31 Mar 2020 12:41:23 +0200
Message-ID: <CADjYd4y5_ftZnsHBSyrQKFqL9PncgVivjqzKvGR8C-B1ybfaRA@mail.gmail.com>
Subject: Re: Native NVMe driver
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::231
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
X-List-Received-Date: Tue, 31 Mar 2020 10:41:42 -0000

Hi Paul,

On Tue, Mar 31, 2020 at 11:06 AM Paul Menzel <pmenzel@molgen.mpg.de> wrote:

> Yes, you are correct. Besides example implementations in SeaBIOS and
> Linux, there is also one for libpayload [1]. It=E2=80=99d be awesome if y=
ou gave
> it a shot to implement one.
>
>
> Kind regards,
>
> Paul
>
>
> [1]: https://review.coreboot.org/c/coreboot/+/33582

Thank you for the clarification. I won't have time to implement a
native driver, but at least now I can stop fiddling with GRUB modules
trying to get it to work. :-)


Christian

