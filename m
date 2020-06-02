Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jg6Q7-0007ob-KA
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2020 08:53:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50986)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jg6Q6-0007oS-NC
 for grub-devel@gnu.org; Tue, 02 Jun 2020 08:53:30 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:42170)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jg6Q4-0003xs-Rv
 for grub-devel@gnu.org; Tue, 02 Jun 2020 08:53:30 -0400
Received: by mail-ed1-x543.google.com with SMTP id k19so9964523edv.9
 for <grub-devel@gnu.org>; Tue, 02 Jun 2020 05:53:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=wNr+wO6CyJUtXy1I6h6EFC9X2C4J3XhjMkrZZNZyKdI=;
 b=gWTCmkZx6ySna8mmcwO+ttV8n1cKvS0+cGIF5RNIf6jAKUs847vk7tB8nqz3mFDo1R
 /8kzEf3rEe/8WmRFwVkFJSax56Bg9pFn5menJ2B/HLKxW64oQ0pqq5Vj47CgkbcZUcqV
 Nx+u3bpoNSlpYrHhTdblQp/QGZk9dSHnK+OVCkPuN05QzNDedl6FX28/xkKaFE2UPPFw
 Q9hV5snnkOMXK1bmDJy61bplb3QKy4+aB5Tdh0dl1g4q0A6Os7d3s05phg7Clot3aZix
 sc8Bv8TIp6lrraH6MakIACp6osAdQ7GL6ULaA39M7Esm7bdOBz3bbxxz/VaX0isl6kHr
 EbBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=wNr+wO6CyJUtXy1I6h6EFC9X2C4J3XhjMkrZZNZyKdI=;
 b=KAaB0vk30NOm1pSEianW4fQHSULp+WoXElyDkfqcc7WisYilCUe6tqfpVC+e6PKg29
 DZTs3LHeQFpF+mke07umJs34WjuSADLeNj+te/opY9pcnUKGxAX+TtyGQwL5sLy9WFrN
 QQpnZIHwlmh70z+S+ZnoS/IEAbvPlfS3FQEmu7MqIjCO3nTfbuZ2WrizvIxH7vmyGA06
 CXEbZlxVGJVd3+vVj4JJMd9/CGynllQbIdpIauO15mUVAnyhnjsHYok0MEJKI44humMH
 6co2xOyY9ty3DsExgRf6AYMzl/E9jSe5fuAMxFkG+tIe18hUhNAgAaI3CH8Jnyy3zX6X
 IsRQ==
X-Gm-Message-State: AOAM5338KJgJggvtEXyyx/7eZDSGg5aWVd6FPB2yUl3VpWUyCn6JF84/
 hdYrbQoyB+somNYylpwjUERwHfTYCOA5BHciY9g0Maoo
X-Google-Smtp-Source: ABdhPJz4zgHqWhWqK2nKuQtW7t8c3uZ0NdeUXjhs4Ho1jJ+SFVOukB83sLiKs1f3TWWY32MEwTOizlS3SXVWD+tKhpI=
X-Received: by 2002:a50:b0a1:: with SMTP id j30mr2075335edd.387.1591102406934; 
 Tue, 02 Jun 2020 05:53:26 -0700 (PDT)
MIME-Version: 1.0
References: <20200601130336.298101-1-chris.coulson@canonical.com>
 <CAEaD8JNLBRdm8E5gYtvbuCtM1YdSY7=0=2MG7TkgEasRO365HQ@mail.gmail.com>
 <CANBHLUiOMNc7MPXyxRCgBOtp5UZiV9QicH7QkP2Pxtqd7mCOfA@mail.gmail.com>
In-Reply-To: <CANBHLUiOMNc7MPXyxRCgBOtp5UZiV9QicH7QkP2Pxtqd7mCOfA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 2 Jun 2020 14:53:14 +0200
Message-ID: <CAEaD8JNLmhhbeRiW4rBxMNOZPL4-ZnYqgEzZ+PQVZ6T2Wp80PA@mail.gmail.com>
Subject: Re: [PATCH] disk/loopback: Don't verify loopback images
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000c4472805a719655f"
Received-SPF: pass client-ip=2a00:1450:4864:20::543;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x543.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Tue, 02 Jun 2020 12:53:30 -0000

--000000000000c4472805a719655f
Content-Type: text/plain; charset="UTF-8"

On Tue, Jun 2, 2020, 13:21 Dimitri John Ledkov <xnox@ubuntu.com> wrote:

> On Tue, 2 Jun 2020 at 12:12, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> >
> >
> > On Mon, Jun 1, 2020, 15:21 Chris Coulson <chris.coulson@canonical.com>
> wrote:
> >>
> >> When a file is verified, the entire contents of the verified file are
> >> loaded in to memory and retained until the file handle is closed. A
> >> consequence of this is that opening a loopback image can incur a
> >> significant memory cost.
> >>
> >> As loopback devices are just another disk implementation, don't treat
> >> loopback images any differently to physical disk images, and skip
> >> verification of them. Files opened from the filesystem within a loopback
> >> image will still be passed to verifier modules where required.
> >>
> >> Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
> >> ---
> >>  grub-core/disk/loopback.c | 3 ++-
> >>  1 file changed, 2 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
> >> index cdf9123fa..01267e577 100644
> >> --- a/grub-core/disk/loopback.c
> >> +++ b/grub-core/disk/loopback.c
> >> @@ -93,7 +93,8 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt, int
> argc, char **args)
> >>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> >>
> >>    file = grub_file_open (args[1], GRUB_FILE_TYPE_LOOPBACK
> >> -                        | GRUB_FILE_TYPE_NO_DECOMPRESS);
> >> +                        | GRUB_FILE_TYPE_NO_DECOMPRESS |
> >> +                        GRUB_FILE_TYPE_SKIP_SIGNATURE);
> >
> > Maybe the verifier should rather decide to skip verification if fuller
> type is loopback?
>
> How would it be used then? For example, I imagine one can gpg sign the
> .iso or a .squashfs and then assume everything inside it is trusted
> (even if things inside are not signed).
> However, I don't believe any verifier works this way today, nor not
> sure it is desired versus signing individual things inside the
> loopback device.
>
> At the moment, without this patch, a lot of things break. It is common
> to loopback mount .iso which currently eats all the RAM and machines
> crash with out of memory. (I.e. loopback mounting 2.5GB .iso).
> Similarly it is common to use things like WUBI, where .raw image file
> is loopback mounted from NTFS. If one is doing secureboot and tpm is
> present that again results in out of memory.
>
> Taking the measurement / checksum / verifying the loopback device is
> not a problem, but keeping it all in RAM is. And imho trusting
> unsigned things inside verified loopback device is dubious too.
>
> So yeah, probably it's something that verifiers should be able to
> decide upon and perform intelligently. But at the moment, the only
> practical answer for all of them is to skip.
>
GPG one can read the file in chunks and then keep in memory only hash of
every chunk to prevent TOCTOU.
But then the question is when is our makes sense versus signing individual
files. I can see uses like signing squashfs.
We probably need a "secure device" flag somewhere long term

>
> --
> Regards,
>
> Dimitri.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c4472805a719655f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, Jun 2, 2020, 13:21 Dimitri John Ledkov &lt;<a =
href=3D"mailto:xnox@ubuntu.com">xnox@ubuntu.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">On Tue, 2 Jun 2020 at 12:12, Vladimir &#39;phco=
der&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferre=
r">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; On Mon, Jun 1, 2020, 15:21 Chris Coulson &lt;<a href=3D"mailto:chris.c=
oulson@canonical.com" target=3D"_blank" rel=3D"noreferrer">chris.coulson@ca=
nonical.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; When a file is verified, the entire contents of the verified file =
are<br>
&gt;&gt; loaded in to memory and retained until the file handle is closed. =
A<br>
&gt;&gt; consequence of this is that opening a loopback image can incur a<b=
r>
&gt;&gt; significant memory cost.<br>
&gt;&gt;<br>
&gt;&gt; As loopback devices are just another disk implementation, don&#39;=
t treat<br>
&gt;&gt; loopback images any differently to physical disk images, and skip<=
br>
&gt;&gt; verification of them. Files opened from the filesystem within a lo=
opback<br>
&gt;&gt; image will still be passed to verifier modules where required.<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: Chris Coulson &lt;<a href=3D"mailto:chris.coulson@c=
anonical.com" target=3D"_blank" rel=3D"noreferrer">chris.coulson@canonical.=
com</a>&gt;<br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 grub-core/disk/loopback.c | 3 ++-<br>
&gt;&gt;=C2=A0 1 file changed, 2 insertions(+), 1 deletion(-)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c=
<br>
&gt;&gt; index cdf9123fa..01267e577 100644<br>
&gt;&gt; --- a/grub-core/disk/loopback.c<br>
&gt;&gt; +++ b/grub-core/disk/loopback.c<br>
&gt;&gt; @@ -93,7 +93,8 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt, i=
nt argc, char **args)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&=
quot;filename expected&quot;));<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 file =3D grub_file_open (args[1], GRUB_FILE_TYPE_LOOP=
BACK<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 | GRUB_FILE_TYPE_NO_DECOMPRESS);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 | GRUB_FILE_TYPE_NO_DECOMPRESS |<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 GRUB_FILE_TYPE_SKIP_SIGNATURE);<br>
&gt;<br>
&gt; Maybe the verifier should rather decide to skip verification if fuller=
 type is loopback?<br>
<br>
How would it be used then? For example, I imagine one can gpg sign the<br>
.iso or a .squashfs and then assume everything inside it is trusted<br>
(even if things inside are not signed).<br>
However, I don&#39;t believe any verifier works this way today, nor not<br>
sure it is desired versus signing individual things inside the<br>
loopback device.<br>
<br>
At the moment, without this patch, a lot of things break. It is common<br>
to loopback mount .iso which currently eats all the RAM and machines<br>
crash with out of memory. (I.e. loopback mounting 2.5GB .iso).<br>
Similarly it is common to use things like WUBI, where .raw image file<br>
is loopback mounted from NTFS. If one is doing secureboot and tpm is<br>
present that again results in out of memory.<br>
<br>
Taking the measurement / checksum / verifying the loopback device is<br>
not a problem, but keeping it all in RAM is. And imho trusting<br>
unsigned things inside verified loopback device is dubious too.<br>
<br>
So yeah, probably it&#39;s something that verifiers should be able to<br>
decide upon and perform intelligently. But at the moment, the only<br>
practical answer for all of them is to skip.<br></blockquote></div></div><d=
iv dir=3D"auto">GPG one can read the file in chunks and then keep in memory=
 only hash of every chunk to prevent TOCTOU.</div><div dir=3D"auto">But the=
n the question is when is our makes sense versus signing individual files. =
I can see uses like signing squashfs.</div><div dir=3D"auto">We probably ne=
ed a &quot;secure device&quot; flag somewhere long term</div><div dir=3D"au=
to"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
-- <br>
Regards,<br>
<br>
Dimitri.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000c4472805a719655f--

