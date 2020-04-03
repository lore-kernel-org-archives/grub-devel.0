Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKRpz-0004Jt-H4
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 15:18:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56058)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <thomas.frauendorfer@gmail.com>) id 1jKRpw-0004Fl-M7
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:18:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <thomas.frauendorfer@gmail.com>) id 1jKRpv-0007LV-Cj
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:18:40 -0400
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:34272)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1jKRpv-0007H8-3J
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:18:39 -0400
Received: by mail-ed1-x541.google.com with SMTP id o1so10645168edv.1
 for <grub-devel@gnu.org>; Fri, 03 Apr 2020 12:18:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=oQZCNBbhY0SiqNbCKgJH0sJNj+SUq1hruEvhYSGOLvs=;
 b=o49eoSiOjloT08TRS0wjsNJWuNPmp5W5YcGe3KpaPQpCT4XkCaPaEM5D37a4QK7TeC
 wsyM4CZDJkvJoyDBRfaEbrOqhRSIQ6DlAxC9AHHoqLjfxNqa1FQwkzzkYrclpezL/ONK
 ETY8wQbmoJlpqhwP7xwFGJvHWymnUPJFhoJzISZz/qBIzQ+PTq5l+RhChm3nfjkvkjKc
 6Jk436g+BBZvfOacoRoSWZe79mYHLfLiL8mNAtctBkBV/36OpqE8EC8C8ePihCi6mgR9
 NMuLeAwiforakannKltPQzbTOvDuebqWG+MbJ4nBj7ohtMF8+E4utDjaHq6NEHfeMw6B
 7rXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=oQZCNBbhY0SiqNbCKgJH0sJNj+SUq1hruEvhYSGOLvs=;
 b=UBF7q2wIQAnkojhZVFDq/7eqtUeOn+NzrKAxUnSYDtHYrlo+wpdWFWb2iHGlyS4fRQ
 uo01E9Dz8KyLf2xgg16T3w4HAsR9du1LkXAnsiKmqeKlWOBeZAKkcNk5MrbhLiCa+ieL
 pCevcAYpHxfz0WxYGBI06a6BiXmK1DJW7O3umKtthbftWqxjKTkWEEeMW4Kox3NwboYC
 hcxVG+z0AQ96hDOoC6bt/AAScb9263zFv5h6AA0rR6OR+hcIBXt0oE7k6efKjQmVFMwp
 Rz3kkaKR12WP03HT+OJJ2bBpqq+ONd5a9YoV09LpFhfjE9stpOpVn2uHt55ve3yJuFVB
 M5lA==
X-Gm-Message-State: AGi0PuYmpBQuKHAHpJt3Rd4ghgteBHMFGZxLiD3bELNNKzff9WgDWnlD
 2JGkG7Ipa9fcm4Jhj/Up30MyH1ivgG8MvH4IAu0nOHop
X-Google-Smtp-Source: APiQypI98E7y3PqRrkaKePTCOfKgrHiKG3frhbCzcVB5eJaC2ZZbaBMW9sm6AqNxUNcpg8rsQy89Xy2z6UOwhAndeq8=
X-Received: by 2002:a17:906:4953:: with SMTP id
 f19mr10312533ejt.94.1585941515594; 
 Fri, 03 Apr 2020 12:18:35 -0700 (PDT)
MIME-Version: 1.0
References: <20200330135435.4ef9490d.olaf@aepfle.de>
 <CAChj19PKz8uRcgtB3JgDAZZnUgD3g1wdui4ZRaAsCYuoPQBEgg@mail.gmail.com>
 <20200402173949.wvl3wmznrsxk4db6@tomti.i.net-space.pl>
In-Reply-To: <20200402173949.wvl3wmznrsxk4db6@tomti.i.net-space.pl>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Fri, 3 Apr 2020 21:18:25 +0200
Message-ID: <CAChj19M=2ODKoSkbudfz6FrF=N5KbORqG5CsoBsiAdpSubVXTQ@mail.gmail.com>
Subject: Re: does grub2 support proxy dhcp?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Fri, 03 Apr 2020 19:18:42 -0000

On Thu, Apr 2, 2020 at 7:39 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Wed, Apr 01, 2020 at 11:08:07PM +0200, Thomas Frauendorfer wrote:
> > Hi Olaf,
> >
> > Current Grub does not handle proxy DHCP correctly.
> > There is a patch to add support for proxy DHCP in the mailing list
> > archives, but it was never merged.
> > I did some adjustments to make it apply to 2.04 for work which I could
> > share if you are interested.
>
> Yes, please share it...

Hi,

I pushed the current state to
https://github.com/MiraySoftware/grub2/commits/sysload_2_4_pxe
but the patches are not cleaned up to a state that would allow the
merge them to Grub.
Also, the patches apply to 2.04 but won't apply to Grub trunk because
of the most recent changes there,

The updated patch based on the on this mailing list is here:
https://github.com/MiraySoftware/grub2/commit/9f2092f4bb3ab462e07bc80969e60234fc191b5b

Then some adjustments to make it work in our test setup:
https://github.com/MiraySoftware/grub2/commit/5a50f39e7172540bf8c4d5c77a3ccf2263857db5

Then a patch to prefer proxy dhcp as default server:
https://github.com/MiraySoftware/grub2/commit/01ffd8b28e8bccae25d9851d4bc53c3c0a4c4d8c

And a patch to add a environment variable to get the tftp server
because I wasn't sure if the grub_net_default_server variable should
refer to the dhcp or the tftp server and I did not want to change too
much in the current default behavior.
https://github.com/MiraySoftware/grub2/commit/ef33547863b2261a433ed23ce18c2772766ee51f

I don't know if those patches are of any use to anybody. But if you
have any questions please feel free to ask.

Thomas

