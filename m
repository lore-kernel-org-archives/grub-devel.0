Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifmNZ-0002n8-32
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 09:57:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59813)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1ifmNT-0002ix-Cg
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:57:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1ifmNS-00058u-9Q
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:57:11 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535]:43077)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ifmNR-00056M-V8
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:57:10 -0500
Received: by mail-ed1-x535.google.com with SMTP id dc19so2246748edb.10
 for <grub-devel@gnu.org>; Fri, 13 Dec 2019 06:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=MAfu9T28jthyNZWUSckqHY8Q2ek6WPJTo8uTXbDX010=;
 b=HyFZ6+byTtHIqTEMcZ62jZHAc3r0/ZUNyA5Ivj+OZ9t2wS+B7DX+tEBIX8YxdY8rBX
 +dy7W2mRViz8A3GJpRf2Xc/b3dn5fTzLEK/Sk5J7TlrwCxw446/TV6vAwmfhaUsVDm0C
 nntkISV58iGAe60HpRq5SQM/SWpW7KhCAD4mg+Ohy5PGNFeyiN68wUBqmLdXP7fyQEu+
 Rn1yOsiDRi3e8aFgyx0XW1RfX/FceYP6gddDKWa0KWqjWWZ+Jc2ek8sktt+dSQx35gPe
 iFr9w5qr/QgrRTxWeTxnu2gF6iB0wxfBi7GJCaSF4m8Mxn26L63tbR8B/+Q9XwnLOksw
 j7HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=MAfu9T28jthyNZWUSckqHY8Q2ek6WPJTo8uTXbDX010=;
 b=RgVqvC96dQ0uNHcQn9mD8oBNRMhkL/Piu6nVLk3PwkDuvl9jlPRhRSOGqRqNzV53Lk
 FJcXJKNj9M78NMn09sDVrbSh/UjPx69HpR7LVqdwiEZY7SqJGypexT/oh2pf6erPX4vB
 OwM3hl75OLrEUPqppND4Ibkw9X1NMLxkFvBR0SO4XlKTNuBwf3N0ZNS/f5N6gtrz9zBx
 kdZf9Z4BmSnF2aOJhKxKrcvw7/MmNo9Z/aiEAIEa0w8hr+Z9cNr+p6ZYtf0TJe6VNyFs
 YlEqBFWW3mkuIsUHFxZ9rpOiKtBbE1D5OpmmonAVh8ytIkC8w3uvUBaMPDKa34mI2klQ
 zqOg==
X-Gm-Message-State: APjAAAUh1OQDCvsJMFhKzJ87AOGAjN5g4AHCEk2dZhvOA6wtxUlh1tP6
 FcFwmzgcca0+kq4+3oZH9NxB61WUVgrcHegiLX2tRx2/
X-Google-Smtp-Source: APXvYqx/9tv6jwEiWu3RdQtWtjuBj9pfl6BZV9mdrsTR4GmZkIWLWPFF80FLOMmbDqw9b5WeLLOD5TTUfMND2lqx0Kc=
X-Received: by 2002:a17:906:1cc6:: with SMTP id
 i6mr10288576ejh.31.1576249028003; 
 Fri, 13 Dec 2019 06:57:08 -0800 (PST)
MIME-Version: 1.0
References: <20191031103450.3436-1-javierm@redhat.com>
 <CAEaD8JOaa8-MC39p-DPfHkkvh+71P7K+Ny4hr83E2y2F7m+2mw@mail.gmail.com>
 <8a919d06-2904-0f96-1d76-9c94beb93e56@redhat.com>
 <CAEaD8JM72huEttkCkM1-NWpkYkEEwQM8aLGhj6PSzd90Df-KCg@mail.gmail.com>
In-Reply-To: <CAEaD8JM72huEttkCkM1-NWpkYkEEwQM8aLGhj6PSzd90Df-KCg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Dec 2019 15:56:55 +0100
Message-ID: <CAEaD8JMcLOBqDVvRUngTs5KgDZptHPjExyPSXLFn5Nex3nFD3w@mail.gmail.com>
Subject: Fwd: [PATCH] ofnet: Fix incorrect mask for ppc64
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000644e09059997138b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::535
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
X-List-Received-Date: Fri, 13 Dec 2019 14:57:14 -0000

--000000000000644e09059997138b
Content-Type: text/plain; charset="UTF-8"

---------- Forwarded message ---------
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Fri, 13 Dec 2019, 15:56
Subject: Re: [PATCH] ofnet: Fix incorrect mask for ppc64
To: Javier Martinez Canillas <javierm@redhat.com>




On Fri, 13 Dec 2019, 15:33 Javier Martinez Canillas, <javierm@redhat.com>
wrote:

> Hello Vladimir,
>
> Thanks a lot for your feedback.
>
> On 10/31/19 12:58 PM, Vladimir 'phcoder' Serbinenko wrote:
> > Please don't chain swap_bytes32 with le_to_cpu32 as it's a less readable
> > equivalent of be_to_cpu32
> >
>
> That's correct. In fact I think that the patch is wrong and what we should
> do is just to drop the grub_le_to_cpu32() instead. I'll get access to a
> ppc64le machine to test and post a v2 doing that.
>
ppc64le machine boots in big-endian mode. The only supported architecture
with BE OFW is i386-ieee1275 but I'm not even sure there are i386-ieee1275
machines with ofnet.

>
> Best regards,
> --
> Javier Martinez Canillas
> Software Engineer - Desktop Hardware Enablement
> Red Hat
>
>

--000000000000644e09059997138b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">---------- Forwarded message ---------<br>From: <strong c=
lass=3D"gmail_sendername" dir=3D"auto">Vladimir &#39;phcoder&#39; Serbinenk=
o</strong> <span dir=3D"auto">&lt;<a href=3D"mailto:phcoder@gmail.com">phco=
der@gmail.com</a>&gt;</span><br>Date: Fri, 13 Dec 2019, 15:56<br>Subject: R=
e: [PATCH] ofnet: Fix incorrect mask for ppc64<br>To: Javier Martinez Canil=
las &lt;<a href=3D"mailto:javierm@redhat.com">javierm@redhat.com</a>&gt;<br=
></div><br><br><div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><d=
iv dir=3D"ltr" class=3D"gmail_attr">On Fri, 13 Dec 2019, 15:33 Javier Marti=
nez Canillas, &lt;<a href=3D"mailto:javierm@redhat.com" target=3D"_blank" r=
el=3D"noreferrer">javierm@redhat.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">Hello Vladimir,<br>
<br>
Thanks a lot for your feedback.<br>
<br>
On 10/31/19 12:58 PM, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Please don&#39;t chain swap_bytes32 with le_to_cpu32 as it&#39;s a les=
s readable<br>
&gt; equivalent of be_to_cpu32<br>
&gt;<br>
<br>
That&#39;s correct. In fact I think that the patch is wrong and what we sho=
uld<br>
do is just to drop the grub_le_to_cpu32() instead. I&#39;ll get access to a=
<br>
ppc64le machine to test and post a v2 doing that.<br></blockquote></div></d=
iv><div dir=3D"auto">ppc64le machine boots in big-endian mode. The only sup=
ported architecture with BE OFW is i386-ieee1275 but I&#39;m not even sure =
there are i386-ieee1275 machines with ofnet.=C2=A0</div><div dir=3D"auto"><=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Best regards,<br>
-- <br>
Javier Martinez Canillas<br>
Software Engineer - Desktop Hardware Enablement<br>
Red Hat<br>
<br>
</blockquote></div></div></div>
</div>

--000000000000644e09059997138b--

