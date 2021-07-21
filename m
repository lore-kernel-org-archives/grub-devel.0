Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m6IuK-0002r0-6E
	for mharc-grub-devel@gnu.org; Wed, 21 Jul 2021 16:33:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45720)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lennox84@gmail.com>)
 id 1m6IuI-0002oG-Qe
 for grub-devel@gnu.org; Wed, 21 Jul 2021 16:33:30 -0400
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d]:46798)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <lennox84@gmail.com>)
 id 1m6IuH-00035i-13
 for grub-devel@gnu.org; Wed, 21 Jul 2021 16:33:30 -0400
Received: by mail-ej1-x62d.google.com with SMTP id c17so5092960ejk.13
 for <grub-devel@gnu.org>; Wed, 21 Jul 2021 13:33:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=W6omAA7YjkEW84KuZxPIpCBtrOqPYxH1gIZO1tMGmaY=;
 b=o5Z5PQf0mUcP/YTjySRK9iAxVlSTXw3eFpOraVy/MvwAUAS6sXv8QzZjHP4ISplZQ5
 lVQ8vDfi3QIR10KkMHGgNYCodLYKGQlX1kkGGUUn6BGqP26B+hxPloP13lwSt3vvZLVy
 BO9R4l7hheVQOxOpnme8nBT7nkxgf/QZXPjacCyGn3V2fqH+XmsUibIfq5M4krdz4IpW
 MTfbcAcox52dW6p3VpFiTCEMXFTFaVVkRSTEMurVbkOuKpSE5tNu/2XI7ep6QRvnKljs
 WzK2cMSck9WOGkxLwv+RIbghbglyhzefjQPkPIRp7CxVunXlTZ1Lw8yrhzI1KV9fEnFi
 Cw7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=W6omAA7YjkEW84KuZxPIpCBtrOqPYxH1gIZO1tMGmaY=;
 b=ZiHHazP104ekkb+fXemxEsB4zoVqeU6D0uk+UQBV+4h1GQp21Jfs3qJG+/ZHFGTUmi
 BQnkbT7Iczl2Qr9EgVEjIfiQXuJ0yUYJtjTA6ccwbONAp6bkFv5Vk6XrNkkZxdJXzYGG
 hGqOTF78j/CUn/cRIWQlo4yp0NUxDUlpL3XayReogGeOepnnnAbiIOdkHUfW2ba1G9oG
 XYsPukbekXhJvGOZAly8qKsvRvrDHsg/lWp48LEw0WPaxqiu2yARShMgj1WbHn/PwP+J
 ICUXdQLUIE26duOF5WjgIDOgTc7Fq5kTRAtODu02Osl/8hBzR/3tEKZW7bSg2yZ6sLn0
 b0Tg==
X-Gm-Message-State: AOAM531g3GhMWTa4t5n/tjo9o4rFdIDEGR8resFlxxfwFufm7rQubiQt
 pKhxj3wed8ViDa6x6lMSLoFts6pb/pRmx3ZVj20=
X-Google-Smtp-Source: ABdhPJymYkQGxUoi3j+LaMZhSJo/OTHb5FdwrZuHYkGrmOaeYYzKuYPIpYSaSJq+E2UEKY2dZjOnAcV3o1xN1pecqeA=
X-Received: by 2002:a17:907:62a1:: with SMTP id
 nd33mr40420764ejc.303.1626899607067; 
 Wed, 21 Jul 2021 13:33:27 -0700 (PDT)
MIME-Version: 1.0
References: <CAMfRhKKPn5ov+M0RBLM2m3WgYjM2=vvady0CtSbfq+-1E0321A@mail.gmail.com>
 <20210721150522.uhemyhatjtb3e5su@tomti.i.net-space.pl>
In-Reply-To: <20210721150522.uhemyhatjtb3e5su@tomti.i.net-space.pl>
From: Bruno Parisi <lennox84@gmail.com>
Date: Thu, 22 Jul 2021 06:33:16 +1000
Message-ID: <CAMfRhKJE679qCM-ZsDq2Lg4D0goetObvOjQzA71GL+1aNCmkoQ@mail.gmail.com>
Subject: Re: Bug 1900233 - Grub fails to boot with tpm.c errors
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, james.bottomley@hansenpartnership.com, 
 javierm@redhat.com
Content-Type: multipart/alternative; boundary="0000000000002a226205c7a81538"
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=lennox84@gmail.com; helo=mail-ej1-x62d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 21 Jul 2021 20:33:31 -0000

--0000000000002a226205c7a81538
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi! Thank you so much for getting back to me so quickly. I'd be more than
happy to try the patch out, unfortunately I'm not familiar with how to
apply it. Would you have instruction for me to follow?

I see + & - element so I'm guessing I'm to remove/replace these lines in a
file but I see Git commands so am I supposed to download a Git repo and
modify the files and then compile?

I'm a long time Linux user but only recently started to learn about Git and
manual installs. I'm happy to learn and be more helpful in the community
but if you could point me in the right direction to understand the how to
do this I'd appreciate it =F0=9F=98=85=F0=9F=98=84.

Apologies for my lack of knowledge.

Kind regards,
Bruno

On Thu, 22 Jul 2021, 1:05 am Daniel Kiper, <dkiper@net-space.pl> wrote:

> CC-ing James and Javier...
>
> On Wed, Jul 21, 2021 at 09:53:48PM +1000, Bruno Parisi wrote:
> > Hi all,
> >
> > Apologies if I'm doing this wrong but I've never had to contact you
> before.
> > There is a bug that was logged on RedHat Bugzilla
> https://bugzilla.redhat.com/
> > show_bug.cgi?id=3D1900233
> >
> > Which a user and myself both have the same issue. I'm running a Lenovo
> C940 and
> > if I recall he has a C740.
> > The poster thepiguy did a fair bit of back and forth with the Fedora
> team to
> > identify where and how this was happening but deemed it not a Fedora
> specific
> > issue as with the right conditions the same issue was present in Arch.
> >
> > I wanted to bring this to your attention as I'd like to help solve this
> issue
> > if possible as it's a very annoying issue and I don't want to disable m=
y
> TPM to
> > work around it (As some have suggested on another post in the Fedora
> forum)
> >
> https://ask.fedoraproject.org/t/grub-core-error-you-need-to-load-the-kern=
el-
> > first/14405
>
> May I ask you to try this patch [1] out.
>
> Daniel
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2021-02/msg00107.html
>

--0000000000002a226205c7a81538
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi! Thank you so much for getting back to me so quickly. =
I&#39;d be more than happy to try the patch out, unfortunately I&#39;m not =
familiar with how to apply it. Would you have instruction for me to follow?=
<div dir=3D"auto"><br></div><div dir=3D"auto">I see + &amp; - element so I&=
#39;m guessing I&#39;m to remove/replace these lines in a file but I see Gi=
t commands so am I supposed to download a Git repo and modify the files and=
 then compile?</div><div dir=3D"auto"><br></div><div dir=3D"auto">I&#39;m a=
 long time Linux user but only recently started to learn about Git and manu=
al installs. I&#39;m happy to learn and be more helpful in the community bu=
t if you could point me in the right direction to understand the how to do =
this I&#39;d appreciate it =F0=9F=98=85=F0=9F=98=84.</div><div dir=3D"auto"=
><br></div><div dir=3D"auto">Apologies for my lack of knowledge.</div><div =
dir=3D"auto"><br></div><div dir=3D"auto">Kind regards,</div><div dir=3D"aut=
o">Bruno</div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Thu, 22 Jul 2021, 1:05 am Daniel Kiper, &lt;<a href=3D"m=
ailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; wrote:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">CC-ing James and Javier...<br>
<br>
On Wed, Jul 21, 2021 at 09:53:48PM +1000, Bruno Parisi wrote:<br>
&gt; Hi all,<br>
&gt;<br>
&gt; Apologies if I&#39;m doing this wrong but I&#39;ve never had to contac=
t you before.<br>
&gt; There is a bug that was logged on RedHat Bugzilla <a href=3D"https://b=
ugzilla.redhat.com/" rel=3D"noreferrer noreferrer" target=3D"_blank">https:=
//bugzilla.redhat.com/</a><br>
&gt; show_bug.cgi?id=3D1900233<br>
&gt;<br>
&gt; Which a user and myself both have the same issue. I&#39;m running a Le=
novo C940 and<br>
&gt; if I recall he has a C740.<br>
&gt; The poster thepiguy did a fair bit of back and forth with the Fedora t=
eam to<br>
&gt; identify where and how this was happening but deemed it not a Fedora s=
pecific<br>
&gt; issue as with the right conditions the same issue was present in Arch.=
<br>
&gt;<br>
&gt; I wanted to bring this to your attention as I&#39;d like to help solve=
 this issue<br>
&gt; if possible as it&#39;s a very annoying issue and I don&#39;t want to =
disable my TPM to<br>
&gt; work around it (As some have suggested on another post in the Fedora f=
orum)<br>
&gt; <a href=3D"https://ask.fedoraproject.org/t/grub-core-error-you-need-to=
-load-the-kernel-" rel=3D"noreferrer noreferrer" target=3D"_blank">https://=
ask.fedoraproject.org/t/grub-core-error-you-need-to-load-the-kernel-</a><br=
>
&gt; first/14405<br>
<br>
May I ask you to try this patch [1] out.<br>
<br>
Daniel<br>
<br>
[1] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2021-02/msg001=
07.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.=
org/archive/html/grub-devel/2021-02/msg00107.html</a><br>
</blockquote></div>

--0000000000002a226205c7a81538--

