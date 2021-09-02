Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLq3T-0005eN-9d
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 12:59:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51816)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mLq3R-0005cz-7x
 for grub-devel@gnu.org; Thu, 02 Sep 2021 12:59:09 -0400
Received: from mail-ua1-x931.google.com ([2607:f8b0:4864:20::931]:35523)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mLq3P-0007cZ-OK
 for grub-devel@gnu.org; Thu, 02 Sep 2021 12:59:09 -0400
Received: by mail-ua1-x931.google.com with SMTP id r20so1273341uat.2
 for <grub-devel@gnu.org>; Thu, 02 Sep 2021 09:59:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=KxL9DsDCJguX/DJ93DrPK0+k+YR92LfCbEpyA4tcZaU=;
 b=mJSpSVnR9PEP6dVPYwvz8AJOs5fpwnTONgcncxrz69yTspKImdVyphrhNlsV/d/Rw1
 XzlXFp36TPQLfhZwfiLzuVMRHks1fOn8ZD20Moxpoo2hcy+DguH/+4GPlBCh/sVGWSPk
 WRaTJQIw0mXpvZDILQwvswr4UlXaAnyXfrSfjfd2tMwVumG0tesJGu+bHRzz5nhNxxH/
 uHxnCZiPpaglrfV54OK6FFcOTJGTvebyutqvfaE+efBQQ0gNuXqIogl7jOLh79VDfFvs
 v9I8RhHhIaOx2euOkiiZRD+ysyzWlUg7H1MUFyz/3dgb1mald9Usw8dBWCkbXVQtszp5
 FADg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=KxL9DsDCJguX/DJ93DrPK0+k+YR92LfCbEpyA4tcZaU=;
 b=piF/Cyv5UXIXtOkdGN1XXbvYUhGFwuPPxIVz4Db+SVNvYNsSyuNPHRY6F01aPQf9Kr
 7SzJFy16KJwV83A0GSpC96n4Zj+L3biUgnzcJnl83021IQgiItdHIi8LdO2+MV+/9zow
 C69kMzEObgRFSrGc60XPhVC0pRB+28C8SoeqaoOsbQq05ZYe+HfIX+4rEJGDBhnD6naG
 756Nyrg3kKHz0v6o3Frw+lJTZ3SCdHqgGWpWMCyAEsylb4+3mxe27vTxauh5rqJEqkdA
 rKGHnm5OIOLU4aP1Ka2Qzcbzg+LfHfXgqj+r3a4WFJpfwSPGS851pzhAEe4jbiOk9O+q
 hSmg==
X-Gm-Message-State: AOAM531tfUYpfREoKGmeJQjHaFgd/4wyjcrQUA5mip9iN4FfZNWItaxb
 6HUlrANHNBxIUm4u0nxY09itO0uIt0GAgKpR/GU=
X-Google-Smtp-Source: ABdhPJz/I3gfr9Iv3e19d0rfK8il/YdBN1yW8r9KiR2jT/8qsbUmcFymY2nXgKT7RokY0BeUfiESRNtdy8tnUl+eYaU=
X-Received: by 2002:ab0:60b5:: with SMTP id f21mr2729762uam.111.1630601946413; 
 Thu, 02 Sep 2021 09:59:06 -0700 (PDT)
MIME-Version: 1.0
References: <20210830140807.1328406-1-e.velu@criteo.com>
 <20210901162437.m3olfo74edbwxi5g@tomti.i.net-space.pl>
 <2199b508-68e8-f935-0f07-8d9dc14c869c@criteo.com>
In-Reply-To: <2199b508-68e8-f935-0f07-8d9dc14c869c@criteo.com>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Thu, 2 Sep 2021 18:58:55 +0200
Message-ID: <CAL2JzuzHfgxKqSvMe7hxPLWqnpeNdgJVDKnZK7+-z2C6LR4P1A@mail.gmail.com>
Subject: Re: [PATCH] kern/efi: Adding efi-watchdog command
To: Erwan Velu <e.velu@criteo.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
 alexander.burmashev@oracle.com, phcoder@gmail.com
Content-Type: multipart/alternative; boundary="000000000000c93f5e05cb061977"
Received-SPF: pass client-ip=2607:f8b0:4864:20::931;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-ua1-x931.google.com
X-Spam_score_int: 1
X-Spam_score: 0.1
X-Spam_bar: /
X-Spam_report: (0.1 / 5.0 requ) BAYES_20=-0.001, DKIM_SIGNED=0.1,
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
X-List-Received-Date: Thu, 02 Sep 2021 16:59:09 -0000

--000000000000c93f5e05cb061977
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 2 sept. 2021 =C3=A0 11:08, Erwan Velu <e.velu@criteo.com> a =C3=A9c=
rit :

> Le 01/09/2021 =C3=A0 18:24, Daniel Kiper a =C3=A9crit :
>
> First of all, thanks for your extensive review, I'll fix all this in a V2=
.
>
> [...]
Just sent the V2, hope you'll enjoy this version of the patch.
I learned many things on some GRUB internals and also simplified a lot the
interface.

--000000000000c93f5e05cb061977
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0jeu. 2 sept. 2021 =C3=A0=C2=
=A011:08, Erwan Velu &lt;<a href=3D"mailto:e.velu@criteo.com">e.velu@criteo=
.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex">Le 01/09/2021 =C3=A0 18:24, Daniel Kiper a =C3=A9crit=C2=
=A0:<br>
<br>
First of all, thanks for your extensive review, I&#39;ll fix all this in a =
V2.<br>
<br></blockquote><div>[...]</div><div>Just sent the V2, hope you&#39;ll enj=
oy this version of the patch.</div><div>I learned many things on some GRUB =
internals and also simplified a lot the interface.</div><div><br></div></di=
v></div>

--000000000000c93f5e05cb061977--

