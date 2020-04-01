Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJnwn-0005Sq-NZ
	for mharc-grub-devel@gnu.org; Wed, 01 Apr 2020 20:43:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57579)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <thomas.frauendorfer@gmail.com>) id 1jJkbD-0006bl-DF
 for grub-devel@gnu.org; Wed, 01 Apr 2020 17:08:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <thomas.frauendorfer@gmail.com>) id 1jJkbC-0001Fj-3x
 for grub-devel@gnu.org; Wed, 01 Apr 2020 17:08:35 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a]:41541)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1jJkbB-00015M-SX
 for grub-devel@gnu.org; Wed, 01 Apr 2020 17:08:34 -0400
Received: by mail-ed1-x52a.google.com with SMTP id v1so1583579edq.8
 for <grub-devel@gnu.org>; Wed, 01 Apr 2020 14:08:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=Y9jXrXXCh675Khgd8lyhriS6UN5uFKoVdTKbaGddVuo=;
 b=HUSWzJfBXkkEvQD/Xah3HLnekyo1ggBaKmRCs3Ljy43H4MVLuwYQVVY+0hE6k0dLmu
 6eBzJoUaaRrk3l5TnLChBNMD+IxRon8AnF06dPJd70hkeNxRCIAkZ2wgrhxERbw1k/Dg
 sfD+jXJQqpwPyfYd9AAOimFFTLi+vN4wC1jKLIXv2crW7NGImIIL0hZeRaXACNP7FZhN
 SuJGx+cIQHiuhSMTGUoClP3wAFhKK/3N9YK6fhsccdBFMAUuDRlZy4QPmj3FAYfib3a7
 pfVsZgb1i35yd5Er7M/f5+rVXMKlIelUuti7jrMCL2MZ7X2BY1bynJp+vh/dPp3FJrIV
 W6Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=Y9jXrXXCh675Khgd8lyhriS6UN5uFKoVdTKbaGddVuo=;
 b=P6fzlpXZldd8ZwiHQbypCbNq7px+mCmPNR81H4L9W/7vNsw7ocTBrGR8C+Wcyc71tl
 wb3Zj7+kSK2It4AxNbjwVFePF7PoIh8ywSH0vBFY8NNX7yNrye1RXeyG4ydv0YBH7mHG
 /3zF9eviIzw/+AmZ1Bg7GeLSnIF8Lda5ZvVwUVvMrLQWFG3ZHrn/HAaEPg3xKCgNYfV4
 GuI4JZFv3lZURbiQG2mhGzH0uPn/SJelfvAiNCgOfTJ1vsP1wcPBPfuaUwHDGlc1MRS+
 fNYgAyNv1ifvvO9lSlr1IRfXrtTCnF9/eerzp3MZ4MuRPErY6YpzFP35zafz4a7EoCPJ
 Ibgw==
X-Gm-Message-State: AGi0PuZMdGtLnnaN+I1K0QsvifjolirLDCChXqjlEbO9V4exQlXMjRbp
 o9/zLz9t56H7AQKs8epPJBNz93RhvN2Jusf+JSjeIw==
X-Google-Smtp-Source: APiQypKAevZao93zKnPo2trRjn1yRP976bKQmZYBXXGs8MSMJGmShJWKJSbnhyl7szsVzxfoAf0ZDTD4XkVDYctrLUY=
X-Received: by 2002:a17:906:b2c7:: with SMTP id
 cf7mr40271ejb.271.1585775298415; 
 Wed, 01 Apr 2020 14:08:18 -0700 (PDT)
MIME-Version: 1.0
References: <20200330135435.4ef9490d.olaf@aepfle.de>
In-Reply-To: <20200330135435.4ef9490d.olaf@aepfle.de>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Wed, 1 Apr 2020 23:08:07 +0200
Message-ID: <CAChj19PKz8uRcgtB3JgDAZZnUgD3g1wdui4ZRaAsCYuoPQBEgg@mail.gmail.com>
Subject: Re: does grub2 support proxy dhcp?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::52a
X-Mailman-Approved-At: Wed, 01 Apr 2020 20:43:02 -0400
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
X-List-Received-Date: Wed, 01 Apr 2020 21:08:36 -0000

Hi Olaf,

Current Grub does not handle proxy DHCP correctly.
There is a patch to add support for proxy DHCP in the mailing list
archives, but it was never merged.
I did some adjustments to make it apply to 2.04 for work which I could
share if you are interested.

On Mon, Mar 30, 2020 at 1:55 PM Olaf Hering <olaf@aepfle.de> wrote:
>
> According to dnsmasq(8) one host can act as a plain DHCP server, while another one supplies TFTP. Apparently this is called "proxy-DHCP", and happens to work just fine with the ordinary 'pxelinux.0' bootfile from syslinux.
>
> With grub2 it fails because all the relevant variables for TFTP point to the IP address of the DHCP server.
>
> Is this just a regression in grub.git#master, or does/did this work for anyone?
>
>
> Olaf
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

