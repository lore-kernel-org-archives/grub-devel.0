Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n89HV-0006sq-Va
	for mharc-grub-devel@gnu.org; Thu, 13 Jan 2022 18:13:21 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48196)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n89HU-0006ro-LK
 for grub-devel@gnu.org; Thu, 13 Jan 2022 18:13:20 -0500
Received: from [2607:f8b0:4864:20::832] (port=39716
 helo=mail-qt1-x832.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n89HS-0003gu-Jv
 for grub-devel@gnu.org; Thu, 13 Jan 2022 18:13:20 -0500
Received: by mail-qt1-x832.google.com with SMTP id bp39so9004610qtb.6
 for <grub-devel@gnu.org>; Thu, 13 Jan 2022 15:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=8cr3Fgd2fdGSqKNDIoi9udZXg1K6+XelBd9zFkElkx4=;
 b=KfabmofTBw8ylscReyrd360Cta6Z3QY2/EMdyKrjWXpPCpi0S2XSu9KZFy9Gzr4dGi
 s6/4GmrLY9pOSFm5cE4q7yRhZ2h/1GQ5rYvydN3MKvN2JOKJXRx2Lo7nAzL20qbWrnlB
 YG/VqtOjICQ70RKcgDMAHpb24Wo1xPAKQHkZv2jyJG9RnS6qNiNSB7mmTW2sEqVsZR8i
 tkk3uS21728K/IgqlekrMpUN8zWAxz3NY6TJfF3UMkYZmVZU3Qo04fEwkTH41Lfr/YIE
 D/GsI5n5/qM+s75rye0hPRj4jeFNU69NoAjQeRoJCUeRGhUKJew9h7PrG7xIG1bKgDHn
 TVgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=8cr3Fgd2fdGSqKNDIoi9udZXg1K6+XelBd9zFkElkx4=;
 b=geLpUVuyj9GExPdHdMsHYfpele4I6zpmhpph+kcXJ+rrFKx4ftu7thD8XhsIGkbC+2
 Q/+wlS+sP/H/ofTTfjQJfhFw0rCTeX7y2wJ/fSa2r6fZWq447f6+H87aKwiN7kwKmBfM
 cK+e9uY4NBwJlzVuYA+oMHg67oF43tZMDPfWBU0l01lqYOrJp8+sYLf25aEd3eGLb8+k
 v6S27Ck+UGjsSfC4vkBXvLCuyy5GYRaN2M1aktMTQDx5IfL9KnU23vWrYLyVu3X99EKz
 ovJ29tSYuVu45xIiArVOv5+2/chMbvI9sg84QcUFsPIXaZZFtUTnuwjYlpOW5Tfn/26t
 6eEw==
X-Gm-Message-State: AOAM532Hb9gNdKWt2Uv9ioi9RYQQHh2yrsywy219LCuZID95+IZkt1Fg
 RH2sMmbB5VUbaa+3Xw/ibTIA13gdXEuS49O1
X-Google-Smtp-Source: ABdhPJyLXDy+vRcZ5bGHXrOPb9421Ua2rD6HS0wUOeV9HKkgZRkj1OOEf7+FhKWCC3v7EpBIqQISWA==
X-Received: by 2002:a05:622a:181c:: with SMTP id
 t28mr5651598qtc.54.1642115597309; 
 Thu, 13 Jan 2022 15:13:17 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([163.172.58.132])
 by smtp.gmail.com with ESMTPSA id x1sm2743087qkp.101.2022.01.13.15.13.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jan 2022 15:13:17 -0800 (PST)
Date: Thu, 13 Jan 2022 17:10:41 -0600
From: Glenn Washburn <development@efficientek.com>
To: Javier Moragon <jamofer@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] http module is not checking correctly HTTP headers
Message-ID: <20220113171041.50abe8ce@crass-HP-ZBook-15-G2>
In-Reply-To: <CAO3k2X1E2Zistzt7HTBTQL7kbdSUqfUhPuKL2Zoj1BZvA8cK7Q@mail.gmail.com>
References: <CAO3k2X2tye+p6edt=ZKDy97R105h5Kyh2gsT3uOqiaiUuPuGhA@mail.gmail.com>
 <20220112220823.5e512f99@crass-HP-ZBook-15-G2>
 <CAO3k2X1E2Zistzt7HTBTQL7kbdSUqfUhPuKL2Zoj1BZvA8cK7Q@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::832
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=development@efficientek.com; helo=mail-qt1-x832.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 13 Jan 2022 23:13:20 -0000

On Thu, 13 Jan 2022 23:14:54 +0100
Javier Moragon <jamofer@gmail.com> wrote:

> I'm sorry, it's my first time using a mailing list for publishing
> patches so I sent you the message directly instead of to grub-devel
> and my mail client wrapped the patch lines. I attached the patch
> Instead of pasting the diff, I hope this time the lines don't get
> wrapped.

Its okay, I had a few hiccups my first several times sending patches to
the list. Sending the patch as an attachment does fix the line wrapping
issue, but it creates another one. Its makes it more difficult for
reviewers to review it. This list is accustomed to having the patch
sent inline (in the text of the email). The advantage of this is that
reviewers get to comment inline on specific lines of the patch (like I
did for your original patch). Most people use git-format-patch and
git-send for creating and sending patches to the list.

Also, I've noticed that you changed the indentation of the second change
of this latest patch. Could you please create a new patch with the
indention exactly as it was? Your editor is probably changing the
indentation with out you realizing it. To be clear, the "sizeof" should
be preceeded by a string of 2 tabs followed by 2 spaces.

Glenn

>=20
> El jue, 13 ene 2022 a las 5:08, Glenn Washburn
> (<development@efficientek.com>) escribi=C3=B3:
> >
> > On Wed, 12 Jan 2022 23:54:58 +0100
> > Javier Moragon <jamofer@gmail.com> wrote:
> >
> > > According to https://www.ietf.org/rfc/rfc2616.txt 4.2, header names
> > > shall be case insensitive and we are now forced to read headers like
> > > `Content-Length` capitalized.
> > >
> > > The problem with that is when a HTTP server responds with a
> > > `content-length` header in lowercase GRUB gets stuck because HTTP
> > > module doesn't know the length of the transmision and the call never
> > > ends. I've been able to reproduce it and after ignoring the text case
> > > it worked perfectly.
> > >
> > > Here is it my patch proposal:
> > >
> > > diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> > > index b616cf40b..570fa3934 100644
> > > --- a/grub-core/net/http.c
> > > +++ b/grub-core/net/http.c
> > > @@ -130,7 +130,7 @@ parse_line (grub_file_t file, http_data_t data,
> > > char *ptr, grub_size_t len)
> > >        data->first_line_recv =3D 1;
> > >        return GRUB_ERR_NONE;
> > >      }
> > > -  if (grub_memcmp (ptr, "Content-Length: ", sizeof ("Content-Length:=
 ") - 1)
> > > +  if (grub_strncasecmp (ptr, "Content-Length: ", grub_strlen
> > > ("Content-Length: ") )
> >
> > I don't think there should be a new line here. And why change to
> > grub_strlen? Now the length is calculated everytime at runtime instead
> > of once at compile time.
> >
> > >        =3D=3D 0 && !data->size_recv)
> > >      {
> > >        ptr +=3D sizeof ("Content-Length: ") - 1;
> > > @@ -138,8 +138,8 @@ parse_line (grub_file_t file, http_data_t data,
> > > char *ptr, grub_size_t len)
> > >        data->size_recv =3D 1;
> > >        return GRUB_ERR_NONE;
> > >      }
> > > -  if (grub_memcmp (ptr, "Transfer-Encoding: chunked",
> > > -    sizeof ("Transfer-Encoding: chunked") - 1) =3D=3D 0)
> > > +  if (grub_strncasecmp (ptr, "Transfer-Encoding: chunked",
> > > +    grub_strlen ("Transfer-Encoding: chunked") ) =3D=3D 0)
> >
> > Ditto on the grub_strlen. I also don't like the original indentation of
> > this line and think that it should align with "ptr".
> >
> > >      {
> > >        data->chunked =3D 1;
> > >        return GRUB_ERR_NONE;
> >
> > Otherwise, it seems like good patch.
> >
> > Glenn
> >

