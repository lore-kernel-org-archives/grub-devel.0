Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jg773-0002bO-IZ
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2020 09:37:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59228)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1jg772-0002aK-1M
 for grub-devel@gnu.org; Tue, 02 Jun 2020 09:37:52 -0400
Received: from mail-oi1-f196.google.com ([209.85.167.196]:33607)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1jg770-0005ia-Oa
 for grub-devel@gnu.org; Tue, 02 Jun 2020 09:37:51 -0400
Received: by mail-oi1-f196.google.com with SMTP id i74so921852oib.0
 for <grub-devel@gnu.org>; Tue, 02 Jun 2020 06:37:50 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=6hnF4pv2nE8k6QLdhR5NLXD0Oe/a0hTT4Xv6m8hkz9s=;
 b=nFL2gCx71pZY7PYAPGRwy0MeRgu5EyTUUlbEU+gP6sAcrdXCg0TXKX62oiK3PF1hMG
 ZV8Ev5uvh644Z0XY+GFrrSZEyFvYuoqYZC4tuc52FKdaTJLJV4PegsvTsUxK4z4FBlzB
 lecVuICyLrJ3YtfTPbbt/tLMc7RzLWyV6mFntNe8Z9FypK5wpHrA3TQS4GijY+7baZKG
 eRX4Ii4TFsDtR+WcGGfcX1m426VIBMCGHpuJPMpwH8gyXzlDiPDvKwJzeQyAz231oo2m
 wahxyhuMOfoxHChW4GpTHTv63ZAISlrQcWSi31s95helXwYAiGVpHb6iv66MY3GHF6pB
 701w==
X-Gm-Message-State: AOAM533yCvPxJebbYiTywYKjCMsV5uVXClufhUcDbP/I3BQ0OrNoZoC6
 QWK1l/hYN1RNL6NaOalq/g3b24A+ERY62NGiGJoUvoKa
X-Google-Smtp-Source: ABdhPJx8egyTJzpfrmZVLDo8+xLPs+HnRNziHzlHBUUu8pdblI1r7FPXt3uH6oVBae36Mms1erhLFn2vijWlepbsg9I=
X-Received: by 2002:aca:d510:: with SMTP id m16mr3093978oig.13.1591105068830; 
 Tue, 02 Jun 2020 06:37:48 -0700 (PDT)
MIME-Version: 1.0
References: <20200601130336.298101-1-chris.coulson@canonical.com>
 <CAEaD8JNLBRdm8E5gYtvbuCtM1YdSY7=0=2MG7TkgEasRO365HQ@mail.gmail.com>
 <CANBHLUiOMNc7MPXyxRCgBOtp5UZiV9QicH7QkP2Pxtqd7mCOfA@mail.gmail.com>
 <CAEaD8JNLmhhbeRiW4rBxMNOZPL4-ZnYqgEzZ+PQVZ6T2Wp80PA@mail.gmail.com>
In-Reply-To: <CAEaD8JNLmhhbeRiW4rBxMNOZPL4-ZnYqgEzZ+PQVZ6T2Wp80PA@mail.gmail.com>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Tue, 2 Jun 2020 14:37:39 +0100
Message-ID: <CANBHLUhUWznUJvN4rTqc1S-JGAGrKdUGedqRMfon7X8i8RQHqg@mail.gmail.com>
Subject: Re: [PATCH] disk/loopback: Don't verify loopback images
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000006da72105a71a0482"
Received-SPF: pass client-ip=209.85.167.196;
 envelope-from=dimitri.ledkov@surgut.co.uk; helo=mail-oi1-f196.google.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/02 09:37:49
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 02 Jun 2020 13:37:52 -0000

--0000000000006da72105a71a0482
Content-Type: text/plain; charset="UTF-8"

On Tue, 2 Jun 2020, 13:53 Vladimir 'phcoder' Serbinenko, <phcoder@gmail.com>
wrote:

>
>
> On Tue, Jun 2, 2020, 13:21 Dimitri John Ledkov <xnox@ubuntu.com> wrote:
>
>> On Tue, 2 Jun 2020 at 12:12, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>> >
>> >
>> >
>> > On Mon, Jun 1, 2020, 15:21 Chris Coulson <chris.coulson@canonical.com>
>> wrote:
>> >>
>> >> When a file is verified, the entire contents of the verified file are
>> >> loaded in to memory and retained until the file handle is closed. A
>> >> consequence of this is that opening a loopback image can incur a
>> >> significant memory cost.
>> >>
>> >> As loopback devices are just another disk implementation, don't treat
>> >> loopback images any differently to physical disk images, and skip
>> >> verification of them. Files opened from the filesystem within a
>> loopback
>> >> image will still be passed to verifier modules where required.
>> >>
>> >> Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
>> >> ---
>> >>  grub-core/disk/loopback.c | 3 ++-
>> >>  1 file changed, 2 insertions(+), 1 deletion(-)
>> >>
>> >> diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
>> >> index cdf9123fa..01267e577 100644
>> >> --- a/grub-core/disk/loopback.c
>> >> +++ b/grub-core/disk/loopback.c
>> >> @@ -93,7 +93,8 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt, int
>> argc, char **args)
>> >>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename
>> expected"));
>> >>
>> >>    file = grub_file_open (args[1], GRUB_FILE_TYPE_LOOPBACK
>> >> -                        | GRUB_FILE_TYPE_NO_DECOMPRESS);
>> >> +                        | GRUB_FILE_TYPE_NO_DECOMPRESS |
>> >> +                        GRUB_FILE_TYPE_SKIP_SIGNATURE);
>> >
>> > Maybe the verifier should rather decide to skip verification if fuller
>> type is loopback?
>>
>> How would it be used then? For example, I imagine one can gpg sign the
>> .iso or a .squashfs and then assume everything inside it is trusted
>> (even if things inside are not signed).
>> However, I don't believe any verifier works this way today, nor not
>> sure it is desired versus signing individual things inside the
>> loopback device.
>>
>> At the moment, without this patch, a lot of things break. It is common
>> to loopback mount .iso which currently eats all the RAM and machines
>> crash with out of memory. (I.e. loopback mounting 2.5GB .iso).
>> Similarly it is common to use things like WUBI, where .raw image file
>> is loopback mounted from NTFS. If one is doing secureboot and tpm is
>> present that again results in out of memory.
>>
>> Taking the measurement / checksum / verifying the loopback device is
>> not a problem, but keeping it all in RAM is. And imho trusting
>> unsigned things inside verified loopback device is dubious too.
>>
>> So yeah, probably it's something that verifiers should be able to
>> decide upon and perform intelligently. But at the moment, the only
>> practical answer for all of them is to skip.
>>
> GPG one can read the file in chunks and then keep in memory only hash of
> every chunk to prevent TOCTOU.
> But then the question is when is our makes sense versus signing individual
> files. I can see uses like signing squashfs.
> We probably need a "secure device" flag somewhere long term
>

Preventing TOCTOU is nice.

And "secure device" is a nice concept.

For example a policy can consider contents of LUKS2 encrypted or dmverity
sealed /boot to be trusted. Because encryption prevents tampering with that
filesystem. Especially if it is not decrypted or mounted at runtime.

Do we need to add comments here to explain the design thinking for future
improvements? Or should we change verifiers with a link to a TODO comment
explaining what could be done to make this better?

Or should we hide this flag behind an argument
--skip-sig of the loopback command to give scripting flexibility?



>> --
>> Regards,
>>
>> Dimitri.
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006da72105a71a0482
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, 2 Jun 2020, 13:53 Vladimir &#39;phcoder&#39; S=
erbinenko, &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&g=
t; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto"><div><b=
r><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On T=
ue, Jun 2, 2020, 13:21 Dimitri John Ledkov &lt;<a href=3D"mailto:xnox@ubunt=
u.com" target=3D"_blank" rel=3D"noreferrer">xnox@ubuntu.com</a>&gt; wrote:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">On Tue, 2 Jun 2020 at 12:12, Vladim=
ir &#39;phcoder&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" rel=3D"noreferrer noreferrer" targ=
et=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; On Mon, Jun 1, 2020, 15:21 Chris Coulson &lt;<a href=3D"mailto:chris.c=
oulson@canonical.com" rel=3D"noreferrer noreferrer" target=3D"_blank">chris=
.coulson@canonical.com</a>&gt; wrote:<br>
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
anonical.com" rel=3D"noreferrer noreferrer" target=3D"_blank">chris.coulson=
@canonical.com</a>&gt;<br>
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
ed a &quot;secure device&quot; flag somewhere long term</div></div></blockq=
uote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">Preventing T=
OCTOU is nice.</div><div dir=3D"auto"><br></div><div dir=3D"auto">And &quot=
;secure device&quot; is a nice concept.</div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto">For example a policy can consider contents of LUKS2 encrypt=
ed or dmverity sealed /boot to be trusted. Because encryption prevents tamp=
ering with that filesystem. Especially if it is not decrypted or mounted at=
 runtime.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Do we need to =
add comments here to explain the design thinking for future improvements? O=
r should we change verifiers with a link to a TODO comment explaining what =
could be done to make this better?</div><div dir=3D"auto"><br></div><div di=
r=3D"auto">Or should we hide this flag behind an argument=C2=A0</div><div d=
ir=3D"auto">--skip-sig of the loopback command to give scripting flexibilit=
y?</div><div dir=3D"auto"><br></div><div dir=3D"auto"><br></div><div dir=3D=
"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=
=3D"auto"><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">
<br>
-- <br>
Regards,<br>
<br>
Dimitri.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000006da72105a71a0482--

