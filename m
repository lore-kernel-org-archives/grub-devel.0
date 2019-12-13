Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifmPz-0005Pl-3F
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 09:59:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55128)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1ifmPw-0005NV-HC
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:59:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1ifmPv-0000jK-Cv
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:59:44 -0500
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531]:46196)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ifmPv-0000gw-50
 for grub-devel@gnu.org; Fri, 13 Dec 2019 09:59:43 -0500
Received: by mail-ed1-x531.google.com with SMTP id m8so2243630edi.13
 for <grub-devel@gnu.org>; Fri, 13 Dec 2019 06:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=I3W+UKC5haqBp9yuTzCzqnZ1ReSrnKvcnozQ/9xjlJU=;
 b=ra4Ae5+a4+8VwlDvQoYhAfl/vCwdPIsyvRGuWXMTsaY3Xs9T4rfzQHaB9vGqI7GEgt
 N6kQBxm5VMm8R8waf0EttqsjE4poUw98KAkxNAedZI90g/nLuAwyfc70dCn5lgggbqtl
 Fm4vlCjRp/ZICH2butKxWczEOhcVdtr9Z3xUShwXilTSdv6PVDZQ7cpt86WGyEvc+cR5
 Z6FciQFkTxZ3sX7LhjeMear0d8xiLg4obuUJa2P6C/CzYLL5681p8hiXB0iz/numKr0o
 bz6x+OBQ1AADsupCRtCIleTI6CsS8bv8p+bwvY09zpDXVSKsImNs2YYQpHt2W4QEIIOb
 ISqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=I3W+UKC5haqBp9yuTzCzqnZ1ReSrnKvcnozQ/9xjlJU=;
 b=hmQJLtDMxCEK1tRiGWz6RtwLqquE3nV++/xJ75Ij/xZVMj1Fjkluz8ktJftMqF5sfn
 yKxhWkkxuIMg3m9GeQ+9Nh7xR6rQ50CRHyim4zOPj7IuBA631Uhbtq6/pacZFtFOD7Av
 BQ8AblB3EabqJjzwXI+wEp457NSqAa8gVfEy9illS0ZNMVQ2CVnrJzJlqM8PQC6rP0WV
 BHxyQscu6Sh0oRvbL8iZuDSMPh1eYeRleeuTDMTUmsJCoSMTOAJkaVMA1Ws367+d4hTV
 gueUl+ud0cZbEtKu6OSwkZzvzaLRujPPoofEb7PK7YHDiWRVeeBMhYMkU7SMviltugVZ
 gGDA==
X-Gm-Message-State: APjAAAVpf+hcR7xv8OCRO/PPbiGKeN6rAxEMdSYHyZmN8fFPUPNriHkv
 QhpeDPeDrmxqiEH2gyk5Y1NFvchB3MED5IAi4JMhs7/f
X-Google-Smtp-Source: APXvYqzNIJLYXhHgi+acyiTV9ps45nFfaPMQxfMdQuOIeM44IWZEq0GS5NLHwSAHq2ahkdKJ4eGne/XPN7bZWDggbsE=
X-Received: by 2002:aa7:d1cf:: with SMTP id g15mr16218782edp.301.1576249181417; 
 Fri, 13 Dec 2019 06:59:41 -0800 (PST)
MIME-Version: 1.0
References: <20191031103450.3436-1-javierm@redhat.com>
 <CAEaD8JOaa8-MC39p-DPfHkkvh+71P7K+Ny4hr83E2y2F7m+2mw@mail.gmail.com>
 <8a919d06-2904-0f96-1d76-9c94beb93e56@redhat.com>
 <CAEaD8JM72huEttkCkM1-NWpkYkEEwQM8aLGhj6PSzd90Df-KCg@mail.gmail.com>
 <CAEaD8JMcLOBqDVvRUngTs5KgDZptHPjExyPSXLFn5Nex3nFD3w@mail.gmail.com>
In-Reply-To: <CAEaD8JMcLOBqDVvRUngTs5KgDZptHPjExyPSXLFn5Nex3nFD3w@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Dec 2019 15:59:29 +0100
Message-ID: <CAEaD8JOUiHN8y0D2nxjLm471DobMHyQXcSva0Sur3KCgGYX55Q@mail.gmail.com>
Subject: Re: [PATCH] ofnet: Fix incorrect mask for ppc64
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000008933bb0599971c04"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::531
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
X-List-Received-Date: Fri, 13 Dec 2019 14:59:45 -0000

--0000000000008933bb0599971c04
Content-Type: text/plain; charset="UTF-8"

On Fri, 13 Dec 2019, 15:56 Vladimir 'phcoder' Serbinenko, <phcoder@gmail.com>
wrote:

>
> ---------- Forwarded message ---------
> From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
> Date: Fri, 13 Dec 2019, 15:56
> Subject: Re: [PATCH] ofnet: Fix incorrect mask for ppc64
> To: Javier Martinez Canillas <javierm@redhat.com>
>
>
>
>
> On Fri, 13 Dec 2019, 15:33 Javier Martinez Canillas, <javierm@redhat.com>
> wrote:
>
>> Hello Vladimir,
>>
>> Thanks a lot for your feedback.
>>
>> On 10/31/19 12:58 PM, Vladimir 'phcoder' Serbinenko wrote:
>> > Please don't chain swap_bytes32 with le_to_cpu32 as it's a less readable
>> > equivalent of be_to_cpu32
>> >
>>
>> That's correct. In fact I think that the patch is wrong and what we should
>> do is just to drop the grub_le_to_cpu32() instead. I'll get access to a
>> ppc64le machine to test and post a v2 doing that.
>>
> ppc64le machine boots in big-endian mode. The only supported architecture
> with BE OFW is i386-ieee1275 but I'm not even sure there are i386-ieee1275
> machines with ofnet.
>
I mean LE OFW. Given that IP addresses are generally stored in BE order, I
think be_to_cpu32 is reasonable but probably no machine is impacted either
way.
Maybe some qemu config could have i386-ieee1275 with ofnet but generally
i386-ieee1275 is dead target

>
>> Best regards,
>> --
>> Javier Martinez Canillas
>> Software Engineer - Desktop Hardware Enablement
>> Red Hat
>>
>>

--0000000000008933bb0599971c04
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Fri, 13 Dec 2019, 15:56 Vladimir &#39;phcoder&#39; =
Serbinenko, &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&=
gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto"></div>=
<br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">------=
---- Forwarded message ---------<br>From: <strong class=3D"gmail_sendername=
" dir=3D"auto">Vladimir &#39;phcoder&#39; Serbinenko</strong> <span dir=3D"=
auto">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"nor=
eferrer">phcoder@gmail.com</a>&gt;</span><br>Date: Fri, 13 Dec 2019, 15:56<=
br>Subject: Re: [PATCH] ofnet: Fix incorrect mask for ppc64<br>To: Javier M=
artinez Canillas &lt;<a href=3D"mailto:javierm@redhat.com" target=3D"_blank=
" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br></div><br><br><div dir=
=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D=
"gmail_attr">On Fri, 13 Dec 2019, 15:33 Javier Martinez Canillas, &lt;<a hr=
ef=3D"mailto:javierm@redhat.com" rel=3D"noreferrer noreferrer" target=3D"_b=
lank">javierm@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">Hello Vladimir,<br>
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
there are i386-ieee1275 machines with ofnet.=C2=A0</div></div></div></block=
quote></div></div><div dir=3D"auto">I mean LE OFW. Given that IP addresses =
are generally stored in BE order, I think be_to_cpu32 is reasonable but pro=
bably no machine is impacted either way.</div><div dir=3D"auto">Maybe some =
qemu config could have i386-ieee1275 with ofnet but generally i386-ieee1275=
 is dead target</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex"><div class=3D"gmail_quote"><div dir=3D"auto"><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Best regards,<br>
-- <br>
Javier Martinez Canillas<br>
Software Engineer - Desktop Hardware Enablement<br>
Red Hat<br>
<br>
</blockquote></div></div></div>
</div>
</blockquote></div></div></div>

--0000000000008933bb0599971c04--

