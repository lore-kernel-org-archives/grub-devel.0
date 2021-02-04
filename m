Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7YXL-0000kh-DH
	for mharc-grub-devel@gnu.org; Thu, 04 Feb 2021 01:54:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41610)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hanson.char@gmail.com>)
 id 1l7YXK-0000jx-Mk
 for grub-devel@gnu.org; Thu, 04 Feb 2021 01:54:42 -0500
Received: from mail-vs1-xe2a.google.com ([2607:f8b0:4864:20::e2a]:45040)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <hanson.char@gmail.com>)
 id 1l7YXI-0002hd-TP
 for grub-devel@gnu.org; Thu, 04 Feb 2021 01:54:42 -0500
Received: by mail-vs1-xe2a.google.com with SMTP id d14so1214665vsh.11
 for <grub-devel@gnu.org>; Wed, 03 Feb 2021 22:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=L++RrdsBReOYRzU5hMjzV840ouQGQZSm5Ghw4L3zycI=;
 b=PUMGl2KASuZP6+7VWAmb3EIPuLjiMG384OxPsPsoiC3ILPAw3OMbx90Pui4oPfIeMm
 nISIgj+o8pn2hI0lLKWN2Zs2N5Ntq6HPPjpULEt6UV3uTm+IrmEzMaDnD7+Q9AsT7ioS
 l9KveG68PnIlujSU9l5Q8o9TCYQ0+PN2eRFOEyAA6T1gMloa4g6mdg00wnAJdx8fW2uE
 4L9It8fK/8A/e6xn3ejYmx0/PZpzpcawYTygcd7Y1/7bcrFAmtAX5B9SK4aW4kfqHQjV
 W1iqVfJs2AibbyHz8IRbiqH/wodU1yKPFmcK7F2XRdqayg/o8olvKhCmorLOeJ/9mXIL
 l+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=L++RrdsBReOYRzU5hMjzV840ouQGQZSm5Ghw4L3zycI=;
 b=A8jJDzag0nojmYLpCB6tI2liJSYCrpXM2vjpyhi3pBQFCczq7k+/Jh0285d9K5WGPQ
 jjcM74npKegIpLLpe5Ye9ULDA9ygWf5+IA6YQ3+n/dnNsjuoLSUBS3nT3BBuIMHRwxG4
 p7HKccHVxK3EPt+xg0jP+RGkO7fMtUzlXcfH/wejd3e8GOsou9qlmUUhgIt1sVSracyG
 Qn5hYAJizt4dpHOowSr1caFBH+DWq1aKz0HTVBFhsTEb5TqNZsz49QL8lRTn1wfRJZFE
 V1+4f9EBA5V4sHmYIgclaR+MJn/YRkYDy5c74nE3QiMrSXwjU62JkMpW7mOJJz3c44st
 LriQ==
X-Gm-Message-State: AOAM5320nJerz5+D5QFjF+FgQ1y2ZYeNBTwdsX+8MDVYicnlOdK0ajmU
 fVIMt5TahtKOqSSYxuiMr3taFf9Z1AI2tLfhfPfdPVjovFdB1w==
X-Google-Smtp-Source: ABdhPJwqSp01UGfHeOVmjyS0xFy8Tsz0wFYqNcjUPyaLm91WFjI4Rc9+bFoUMyz9vZgLuXRjDq6hzDBWH4Ir+8wfl5Q=
X-Received: by 2002:a67:f997:: with SMTP id b23mr2377058vsq.57.1612421678845; 
 Wed, 03 Feb 2021 22:54:38 -0800 (PST)
MIME-Version: 1.0
References: <5870ccc7-16b7-8fa3-902c-abc5814a8a1a@slint.fr>
In-Reply-To: <5870ccc7-16b7-8fa3-902c-abc5814a8a1a@slint.fr>
From: Hanson Char <hanson.char@gmail.com>
Date: Wed, 3 Feb 2021 22:54:28 -0800
Message-ID: <CABWgujadkzvwTs=LuSDi=TpgE=KTQC=4WJHu+iU18WvMY_K-6A@mail.gmail.com>
Subject: Re: How-to make grub play a sound when it asks a passphrase and/or in
 case of an issue.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000065510b05ba7d2dd0"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2a;
 envelope-from=hanson.char@gmail.com; helo=mail-vs1-xe2a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 04 Feb 2021 06:54:42 -0000

--00000000000065510b05ba7d2dd0
Content-Type: text/plain; charset="UTF-8"

I don't know if Grub currently has any sound or accessibility support.  How
about having a config option to send some ASCII bell characters "\x07" to
the terminal upon the events that you described?  That would make a sound,
but far from being a "tune".  Would such a simple solution be good enough?

Regards,
Hanson

On Wed, Feb 3, 2021 at 4:38 AM Didier Spaier <didier@slint.fr> wrote:

> Hello devs,
>
> The new installer of the Slint Linux distribution that I maintain allows in
> guided mode to fully (minus the BiosBoot partition and the ESP) encrypt the
> drive where Slint is installed, if this drive is dedicated to Slint.
>
> As the layout of the partition table then includes just one partition (and
> optionally an additional one if there is enough space on the drive), we
> store
> a LUKS keyfile in the initrd and use cryptmount so that GRUB asks the
> passprase, no need to type it several times.
>
> So far, so good.
>
> To help blind users GRUB plays a tune when it displays its menu.
>
> But in case of an encrypted drive this tune is played after decryption,
> thus
> blind users don't know if/when GRUB asks the passphrase, and if they type
> it
> blindly but don't hear the tune associated with the display of the boot
> menu
> in a reasonable amount of time (10 or 15 seconds or so), they don't know
> what
> happened: was the passphrase wrong, was it not asked for some reason, or
> did
> GRUB ask to press Enter after a warning to continue?
>
> I'd like that GRUB play a sound when asking the passphrase and/or in case
> of
> events like: the passphrase doesn't match, or another issue require an user
> intervention like pressing Enter to acknowledge a warning.
>
> Is it already possible through some setting I didn't find? Or can the above
> be considered as a feature request? In that latter case I am of course
> ready
> to test a patch.
>
> Best regards,
>
> Didier
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000065510b05ba7d2dd0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I don&#39;t know if Grub currently has any sound or access=
ibility support.=C2=A0 How about having a config option to send some ASCII =
bell characters &quot;\x07&quot; to the terminal upon the events that you d=
escribed?=C2=A0 That would make a sound, but far from being a &quot;tune&qu=
ot;.=C2=A0 Would such a simple=C2=A0solution be good enough?<div><br></div>=
<div>Regards,</div><div>Hanson</div></div><br><div class=3D"gmail_quote"><d=
iv dir=3D"ltr" class=3D"gmail_attr">On Wed, Feb 3, 2021 at 4:38 AM Didier S=
paier &lt;<a href=3D"mailto:didier@slint.fr">didier@slint.fr</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Hello devs,<br>
<br>
The new installer of the Slint Linux distribution that I maintain allows in=
<br>
guided mode to fully (minus the BiosBoot partition and the ESP) encrypt the=
<br>
drive where Slint is installed, if this drive is dedicated to Slint.<br>
<br>
As the layout of the partition table then includes just one partition (and<=
br>
optionally an additional one if there is enough space on the drive), we <br=
>
store<br>
a LUKS keyfile in the initrd and use cryptmount so that GRUB asks the<br>
passprase, no need to type it several times.<br>
<br>
So far, so good.<br>
<br>
To help blind users GRUB plays a tune when it displays its menu.<br>
<br>
But in case of an encrypted drive this tune is played after decryption, thu=
s<br>
blind users don&#39;t know if/when GRUB asks the passphrase, and if they ty=
pe it<br>
blindly but don&#39;t hear the tune associated with the display of the boot=
 menu<br>
in a reasonable amount of time (10 or 15 seconds or so), they don&#39;t kno=
w <br>
what<br>
happened: was the passphrase wrong, was it not asked for some reason, or di=
d<br>
GRUB ask to press Enter after a warning to continue?<br>
<br>
I&#39;d like that GRUB play a sound when asking the passphrase and/or in ca=
se of<br>
events like: the passphrase doesn&#39;t match, or another issue require an =
user<br>
intervention like pressing Enter to acknowledge a warning.<br>
<br>
Is it already possible through some setting I didn&#39;t find? Or can the a=
bove<br>
be considered as a feature request? In that latter case I am of course read=
y<br>
to test a patch.<br>
<br>
Best regards,<br>
<br>
Didier<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000065510b05ba7d2dd0--

