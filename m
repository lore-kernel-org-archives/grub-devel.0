Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qKJN3-0004Zz-Di
	for mharc-grub-devel@gnu.org; Fri, 14 Jul 2023 10:02:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qKJN1-0004ZZ-BX
 for grub-devel@gnu.org; Fri, 14 Jul 2023 10:02:07 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qKJMz-0001h2-Fi
 for grub-devel@gnu.org; Fri, 14 Jul 2023 10:02:06 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-78654448524so73772739f.2
 for <grub-devel@gnu.org>; Fri, 14 Jul 2023 07:02:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689343324; x=1691935324;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=N5+6vaC29MePgd8iz8PsnTxXf9PF2LQRUzWBpKRry44=;
 b=mHo5eL4jinZZXvqEKPeufc4H4t/h5RX/3ptkVmz4YNv7dE/3eGQLBern4Sr9zEXz4n
 ZNJH4YYfTLM/7qkujD9w6Hh/W/sZBusZHT4hiNELFUkmUm36VWNvUePtVvy76rpNNU7l
 Yf0yKaJV1bSjeY6zVnnkLRCCGA4sVx+0Y1qLjqzfFlhq8f8g6KupgCzCu/AZU7aeP4is
 FxHVXLPaxropIWdGt4IaTJ9ld4JptlAi1s4uC+00+xhBbEhWCTYx7oCCD83sjq3HVbCL
 fwz7rP5txC1VDR2VwjHgONXjxi5nlMN7dF+4czUNv25yDbqdIR+MO2bwM6RKAZlZp3kd
 olcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689343324; x=1691935324;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=N5+6vaC29MePgd8iz8PsnTxXf9PF2LQRUzWBpKRry44=;
 b=AHIGtBtoiVTeNi0i/m0ciW3wVyu2oFOt2rrWWWuxsIm85v+ztGRK3ZKCb+idVAkghi
 EYhrAYkw+0wdaT3Pl9MIqATGHg5BaKe5VIFnpVqWPF492pKKoiZobfOvT/E6Rw21IV1v
 o0x9sckXkh4Avps6IUjNi5GV0xRjBcjMrOCMYMp7JJQPrvUXvX4X2zh0pgoJDSmv4dyF
 84y3Vuo7sKftQrOP4QQUxGe7A28mUMz8FzLJR2B8a6uoYh1EygzScV8GZZoEcx9U2su/
 gqRJW5WkGm2aOBlCtn3QiHvCjeI7RPXSODqgLuRLiAAQszGh2gpYRUmOO0lb5Aa82efY
 VYkA==
X-Gm-Message-State: ABy/qLbnNqLIjggrY2TrIKcqpTQimcowNBYma63JF2jRV1E9vw1ZA7Md
 7x8UKx5UvYCFiRNq+2nFpWWPihklvhT2W/p7lb+RGwLKDshGuw==
X-Google-Smtp-Source: APBJJlGHp+6iUG/2BVEhVLon4cnc7zgo4whplNGeMkMdfwZgQbofK0Fwn43tJyoy5LtrF+0R5B3Kr6onN9mTrALzzHg=
X-Received: by 2002:a5e:c009:0:b0:774:8f64:82a8 with SMTP id
 u9-20020a5ec009000000b007748f6482a8mr5084204iol.18.1689343323445; Fri, 14 Jul
 2023 07:02:03 -0700 (PDT)
MIME-Version: 1.0
References: <a91129c1-d459-bcce-83c9-2ccf8e214e5e@cyano.uk>
 <84e90f38-bc75-3725-333e-a529fa60dfa1@cyano.uk>
 <20230713183845.fdijjaxm4vqdnmjj@tomti.i.net-space.pl>
In-Reply-To: <20230713183845.fdijjaxm4vqdnmjj@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 14 Jul 2023 16:01:52 +0200
Message-ID: <CAEaD8JM1Q5BEMA8X44oJLDRskgsRzKQV1eR0taX60uJFBVWv8g@mail.gmail.com>
Subject: Re: How to detect the amount of RAM on non-EFI platforms?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000b2b9ee060072e4b0"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=phcoder@gmail.com; helo=mail-io1-xd36.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 14 Jul 2023 14:02:07 -0000

--000000000000b2b9ee060072e4b0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 13 juil. 2023, 20:39, Daniel Kiper <dkiper@net-space.pl> a =C3=A9cr=
it :

> On Tue, Jul 11, 2023 at 09:37:15PM +0800, Cyan Yang via Grub-devel wrote:
> > Hi again,
> >
> > On 2023/7/11 10:08, Cyan via Grub-devel wrote:
> >
> > > static int
> > > traverse_mmap_hook (grub_uint64_t addr, grub_uint64_t size,
> grub_memory_type_t type,
> > >                     void *data __attribute__ ((unused)))
> > > {
> > >   total_mem_bytes +=3D size;
> > > }
> >
> > I discovered a huge problem in my hook function: missing a return at th=
e
> end of the hook function.
> > Without this return the hook function will execute only once.
> > And, regions with type GRUB_MEMORY_RESERVED should be skipped. So the
> hook function body should look like this:
> >
> > if (type !=3D GRUB_MEMORY_RESERVED) {
> >   total_mem_bytes +=3D size;
> > }
> > return GRUB_ERR_NONE;
>
> You are mixing enum and int types. The function should return 0 here.
>
That actually makes an interesting point. I think we will need an enum type
for hook returns with 2 values: GRUB_HOOK_CONTINUE and GRUB_HOOK_STOP but
obviously it's outside of scope of your patch

>
> Anyway, I think it would be nice if you could upstream this module.
> Potentially other people may find it useful.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b2b9ee060072e4b0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le jeu. 13 juil. 2023, 20:39, Daniel Kiper &lt;<a href=
=3D"mailto:dkiper@net-space.pl" target=3D"_blank" rel=3D"noreferrer">dkiper=
@net-space.pl</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">On Tue, Jul 11, 2023 at 09:37:15PM +0800, Cyan Yang via Grub-devel w=
rote:<br>
&gt; Hi again,<br>
&gt;<br>
&gt; On 2023/7/11 10:08, Cyan via Grub-devel wrote:<br>
&gt;<br>
&gt; &gt; static int<br>
&gt; &gt; traverse_mmap_hook (grub_uint64_t addr, grub_uint64_t size, grub_=
memory_type_t type,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0void *data __attribute__ ((unused)))<br>
&gt; &gt; {<br>
&gt; &gt;=C2=A0 =C2=A0total_mem_bytes +=3D size;<br>
&gt; &gt; }<br>
&gt;<br>
&gt; I discovered a huge problem in my hook function: missing a return at t=
he end of the hook function.<br>
&gt; Without this return the hook function will execute only once.<br>
&gt; And, regions with type GRUB_MEMORY_RESERVED should be skipped. So the =
hook function body should look like this:<br>
&gt;<br>
&gt; if (type !=3D GRUB_MEMORY_RESERVED) {<br>
&gt;=C2=A0 =C2=A0total_mem_bytes +=3D size;<br>
&gt; }<br>
&gt; return GRUB_ERR_NONE;<br>
<br>
You are mixing enum and int types. The function should return 0 here.<br></=
blockquote></div></div><div dir=3D"auto">That actually makes an interesting=
 point. I think we will need an enum type for hook returns with 2 values: G=
RUB_HOOK_CONTINUE and GRUB_HOOK_STOP but obviously it&#39;s outside of scop=
e of your patch</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">
<br>
Anyway, I think it would be nice if you could upstream this module.<br>
Potentially other people may find it useful.<br>
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div></div>

--000000000000b2b9ee060072e4b0--

