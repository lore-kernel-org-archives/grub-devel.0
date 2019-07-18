Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1ho5bk-0003mc-Hx
	for mharc-grub-devel@gnu.org; Thu, 18 Jul 2019 08:34:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43995)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1ho5bh-0003mW-J9
 for grub-devel@gnu.org; Thu, 18 Jul 2019 08:33:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1ho5bg-0008Fr-J4
 for grub-devel@gnu.org; Thu, 18 Jul 2019 08:33:57 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:42210)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ho5bg-0008F2-8s
 for grub-devel@gnu.org; Thu, 18 Jul 2019 08:33:56 -0400
Received: by mail-ed1-x542.google.com with SMTP id v15so30072365eds.9
 for <grub-devel@gnu.org>; Thu, 18 Jul 2019 05:33:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=J4XVwSbeg2m9yfhzBJKqjaHC7P8t6xU3I/Yc7i23FQs=;
 b=Zsu0mlz2X8npgorz+kUsk8vkgqPKERlaD+vmepjsSqQ6Meeo3M46SMJ7ZOy0nhG4X6
 T8CqjCINLGzo7EPgx3CKFzge7S+dFS5DTaVZOnmjm54njzteN0vA5B8Oc8XbCor8sHjF
 uspXVz/GlqY5onY6NblX8kcSVWAa+LRyHDjGHZSCqqzORq6nZ6UMrixtD2oktq/Bgeh3
 E5yDNre8DMyP3zXTYGoCb5zbTG9YZkTKWiGP35F0s55+z3TPbGbybTv89zZA/Og23d8Q
 pg4++Ufev3q6aaNfyB4qwDiACRGytSQWKE7w412WWIP+jkJ6GYFxiKqYnsRhcZWwR/Ow
 DpkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=J4XVwSbeg2m9yfhzBJKqjaHC7P8t6xU3I/Yc7i23FQs=;
 b=h8S2VOXVHAmkVkYxY/OeBBCtoNJTTNlGcvKcl0W4BjKspchebyKqVXZ7YAr4cIlsts
 pWUhaxCBMHKDkvkBEnxr0Db/HJfiRmE24CKanT14x568RwMh16YIXBWyH3Z/7Pt1B4xv
 O3YcbzFf8J6HtFVeFSlSJA64nUnFtifTLPw6Or49NarbOsVL27VyNlVR3KNtdWdWJB4L
 zzOkOFae9BF5Jm17gc6gMO4T6WmMZ4LiLqZx+2aJAk31kBnYK89WSPR7eFW8AVKgVcIt
 R7OOFLCOIK0r2JuIpc7hr9OI7DudCTgQ3Q9nZWPGHzdMlVTuh50JqGUOcWyoNBD9ECzf
 EC5w==
X-Gm-Message-State: APjAAAUKkCufGQuNP0PN2OUXs319SnCy7XqivxqLPcciEYhm+aCMcdcn
 CTEZ5wSzyjP+D+Rbp85IYiMrqLpqmVlGGjnK980=
X-Google-Smtp-Source: APXvYqxWgU/JKb1VRbKqtrLElCYYepL0aPq+K7jUwHegXXO77H0KXpwz0NTM1NjRRUNJAPqSKMYhBUHyg2xh8WTimNE=
X-Received: by 2002:a17:906:7c8d:: with SMTP id
 w13mr34925968ejo.264.1563453234356; 
 Thu, 18 Jul 2019 05:33:54 -0700 (PDT)
MIME-Version: 1.0
References: <20190714224025.22959-1-jrtc27@jrtc27.com>
 <CAEaD8JPYZF-w1LXANjuqm7LaMHGGFFLUEmrUwo36UiuE51gWpw@mail.gmail.com>
 <65391e55-6610-127e-f84c-2276a3889303@physik.fu-berlin.de>
In-Reply-To: <65391e55-6610-127e-f84c-2276a3889303@physik.fu-berlin.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 18 Jul 2019 14:33:39 +0200
Message-ID: <CAEaD8JPnAGauCADYZsJxBNw2kY4mKvxJ2SGb0pbrhm-JVDoeOA@mail.gmail.com>
Subject: Re: [PATCH] sparc64: Fix BIOS Boot Partition support
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Thu, 18 Jul 2019 12:33:58 -0000

Committed

On Thu, Jul 18, 2019 at 12:03 AM John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
>
> On 7/16/19 2:02 PM, Vladimir 'phcoder' Serbinenko wrote:
> > LGTM. Let's give it another day on ML, then I'll commit it
> Friendly reminder ;-).
>
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer - glaubitz@debian.org
> `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913



-- 
Regards
Vladimir 'phcoder' Serbinenko

