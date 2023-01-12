Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFxP3-0005CC-5H
	for mharc-grub-devel@gnu.org; Thu, 12 Jan 2023 08:13:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pFxP1-0005C4-TT
 for grub-devel@gnu.org; Thu, 12 Jan 2023 08:13:55 -0500
Received: from mail-yb1-xb36.google.com ([2607:f8b0:4864:20::b36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pFxOz-0003CB-U6
 for grub-devel@gnu.org; Thu, 12 Jan 2023 08:13:55 -0500
Received: by mail-yb1-xb36.google.com with SMTP id v19so12703711ybv.1
 for <grub-devel@gnu.org>; Thu, 12 Jan 2023 05:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=G43G9yMut/v3M1pglB4Q6vp4wG53qIpcfysw++7MEh0=;
 b=e22T1k5iKUjQIy+jhJXpFPpYGi+jHNSXjSMuyjZQdN0S6I1cF6zcR/xGj4sCoQ29z2
 LpG/JfVAkyupAjAa0Gaut9plxxJmBC5gr37maQA7Bxz0TqEma4NAvTEgDGhzgvmt2aJE
 qADV6FU47xpYdNGybOEbmrrzyjX0FHGmv1ZUXxLnAwznM/XsrGljpe2JMIXa22JcB5cO
 1bWqTbTfEFCaP5ht4Tb3Yyy7FONQIMjz8DpiVfIUv1njfL87VCFVOC4fCy9GPLMx2y4n
 Qc48ahrre2hx/RDF4YEep3c7YdpPE1BgyN7QOL4AOIQP1AV2RxMaCpvhso6vtIPWQeZW
 VCcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=G43G9yMut/v3M1pglB4Q6vp4wG53qIpcfysw++7MEh0=;
 b=0K9yblou04ppNFoutYydtjfDZGmDLGYDFrzlTdLWfwubNc0+xGop5o7213ku/bGBkk
 Il+nOffpWTb7ursd7mrwRlKRqMoal/E2BhuVRNF2GT9ULxGkuNhdXdfWt7T3izNy+Vms
 z7fwK1ssP4PePME+iXfMAuiOda9pq7B18fBCEmP6J1AbXA3X2sHtkWT+u4dU4nJRVlJP
 pOzpOjg/UubcErSp+ynZTaAKfy1D/sAXGZucJhgSH+AdLko5hpOPNGo/roGN409R2Xrc
 kP7s3b2LsHjgaZfWUT70NYzMRYTq6At8c+/mEi2lGqOkmfqyHEtbkQ8yYAzFnDttshMe
 Mdfg==
X-Gm-Message-State: AFqh2krVjqcj19tOw2U9ImuC/wi5+X3M81FgK6DU0gEYkUkHKNSq5BtJ
 Re65tnr7+Vh81rGtzn2CacHigiqhazeSWkVqAk2XVv7sy/zmIw==
X-Google-Smtp-Source: AMrXdXtuUTKaPXhS5sDM8ZwSUswmyiTll5UZIPKK075HGTCCRE0ooYJbi54B6LEvN7PovuCSHVHruoGPQrxR9lvCMkA=
X-Received: by 2002:a05:6902:1601:b0:76e:9751:e053 with SMTP id
 bw1-20020a056902160100b0076e9751e053mr8155009ybb.615.1673529231399; Thu, 12
 Jan 2023 05:13:51 -0800 (PST)
MIME-Version: 1.0
References: <CAHfWF5=Y1e177DfkD4X2dmdynng=uigeFAxS=crsoJf5YDpk9w@mail.gmail.com>
In-Reply-To: <CAHfWF5=Y1e177DfkD4X2dmdynng=uigeFAxS=crsoJf5YDpk9w@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 12 Jan 2023 16:13:40 +0300
Message-ID: <CAEaD8JMA6nstLusqqtCFghj0F0z0dcs_RfsCMv1urXtZb4XPtw@mail.gmail.com>
Subject: Re: clang appends an extra string to Grub2 making it not work with
 MBR systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000005bdf5b05f210e3bc"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b36;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb36.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 12 Jan 2023 13:13:56 -0000

--0000000000005bdf5b05f210e3bc
Content-Type: text/plain; charset="UTF-8"

Can you upload diskboot.exec and boot.exec somewhere? Did you see any
errors? Ideally we should have errored out if those files are not 512 bytes

On Tue, 3 Jan 2023 at 09:09, Immolo via Grub-devel <grub-devel@gnu.org>
wrote:

> Using Gentoo with clang on a MBR system I have come across an extra string
> the content /lib/ld-linux.so.2 is being added to
> /usr/lib/grub/i386-pc/diskboot.img and /usr/lib/grub/i386-pc/boot.img
> taking it over 512 bytes meaning it can't be used on a MBR system.
>
> You can use truncate to remove the extra string then it will install and
> boot correctly but I am highlighting this here in hopes of a better fix.
>
> Steps to reproduce in Gentoo:
>
>    1. Use a clang stage3 on a MBR system.
>    2. emerge -va sys-boot/grub
>    3. grub-install /dev/sda
>
> Error:
>
> Installing for i386-pc platform.
> grub-install: error: diskboot.img size must be 512 bytes.
>
> Workaround:
>
> 1. truncate -s 512 /usr/lib/grub/i386-pc/diskboot.img
> 2. truncate -s 512 /usr/lib/grub/i386-pc/boot.img
> 3. grub-install /dev/sda
>
> I'm not really sure what files I can attach to help debugging this one but
> if you can think of any please ask for them.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000005bdf5b05f210e3bc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Can you upload diskboot.exec and boot.exec somewhere? Did=
 you see any errors? Ideally we should have errored out if those files are =
not 512 bytes</div><div><br><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Tue, 3 Jan 2023 at 09:09, Immolo via Grub-devel &lt;<a=
 href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; wrote:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bor=
der-left-width:1px;border-left-style:solid;padding-left:1ex;border-left-col=
or:rgb(204,204,204)"><div dir=3D"ltr"><p dir=3D"auto">Using Gentoo with cla=
ng on a MBR system I have come across an extra string the content <code sty=
le=3D"font-family:monospace">/lib/ld-linux.so.2</code> is being added to <c=
ode style=3D"font-family:monospace">/usr/lib/grub/i386-pc/diskboot.img</cod=
e> and <code style=3D"font-family:monospace">/usr/lib/grub/i386-pc/boot.img=
</code> taking it over 512 bytes meaning it can&#39;t be used on a MBR syst=
em.</p>
<p dir=3D"auto">You can use <code style=3D"font-family:monospace">truncate<=
/code> to remove the extra string then it will install and boot correctly b=
ut I am highlighting this here in hopes of a better fix.</p>
<p dir=3D"auto">Steps to reproduce in Gentoo:</p>
<ol dir=3D"auto"><li>Use a clang stage3 on a MBR system.</li><li>emerge -va=
 sys-boot/grub</li><li>grub-install /dev/sda</li></ol>
<p dir=3D"auto">Error:</p>
<p dir=3D"auto"><code style=3D"font-family:monospace">Installing for i386-p=
c platform.</code><br>
<code style=3D"font-family:monospace">grub-install: error: diskboot.img siz=
e must be 512 bytes.</code></p>
<p>Workaround:</p><pre id=3D"m_581707806261484269gmail-comment_text_0" styl=
e=3D"font-family:monospace">1. truncate -s 512 /usr/lib/grub/i386-pc/diskbo=
ot.img
2. truncate -s 512 /usr/lib/grub/i386-pc/boot.img
3. grub-install /dev/sda</pre><p dir=3D"auto">I&#39;m not really sure what =
files I can attach to help debugging this one but if you can think of any p=
lease ask for them.</p></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>-- <br><div dir=3D"ltr" class=3D"gmail_signature" =
data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Se=
rbinenko<br></div>

--0000000000005bdf5b05f210e3bc--

