Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2lPW-0003IS-Ib
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 22:47:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1p2lPS-0003Hu-ML
 for grub-devel@gnu.org; Tue, 06 Dec 2022 22:47:50 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1p2lPQ-0008JS-0K
 for grub-devel@gnu.org; Tue, 06 Dec 2022 22:47:50 -0500
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 6F95944347
 for <grub-devel@gnu.org>; Wed,  7 Dec 2022 03:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1670384853;
 bh=KDSAZO/DK+58P0RdlMM4P84CwJ1n7LZ1mBKh8Dcd1Cw=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=a5Ghh5hT2K/8U/iVArIWscaA7IeduNLRdcvbzMz612z1V1ZJ6LMn4wVxbc4LnC6xX
 6Je/kGW+LOCFKNOXlfsBTmtmcl2s894qiC4Y6NZBYxaA1OuVsEO9WMn3BZzJe6z/qx
 1N8yM5Q7apCzby0lSPQ4moH4OY0SGfYvzu0ge3x7B4PfMjqLH51vL5n5nvXYPHZeub
 k4rIu4eQ5yZH74qP9mJyuRFyxxPK8UpaeQEqjlgyHhvR0vqDs5aq39DNOrY8UY8ZFT
 6gVm6lumXhjKPhWsrbkjAO7uGBiyVw7fKDB4Ij1c6ZR2EnMoVSUaxH6a8NBxj0iP/Z
 UkcSVULSwi+aQ==
Received: by mail-wm1-f72.google.com with SMTP id
 u9-20020a05600c00c900b003cfb12839d6so86887wmm.5
 for <grub-devel@gnu.org>; Tue, 06 Dec 2022 19:47:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=KDSAZO/DK+58P0RdlMM4P84CwJ1n7LZ1mBKh8Dcd1Cw=;
 b=F+6WAn+SrtHp9V0nlkyc2Bg8foF7cD4FV6g2Qhkg+AIhIIc+rcKyEG2EkFYPPvJC9l
 cqOn3dYJc3zBuY8J1EGXS4OlIu1RtgBh/jSFqemUCTNk3GaGqTyNkRVlHXiRiYhQVO1D
 SI4uknlwOGNi6XHupHUyURfyAqOYGlMjG7jvq6gJaTsQj7eAcXJieELNB2Cyu5XamQwR
 spl1e/zcKUqFmzyCOSYUm6alwKGvb6/RTwP3oFLQQYwn+bzuFS50fPd1f3MAQLuEDwQe
 TraD4asFd8ez+l21pLE8efWq9ZgDPXj10pRZqpvrNqwXc/k0Go90bcbkeKVZok1Enmj8
 sbXg==
X-Gm-Message-State: ANoB5pl5srFYh4VLyaPfUwHIxHxn1piS0KyTtgTW83dPHY75v8PZXY2d
 0ddsmNnrnprrnBqKcCuWthsggAtfETOHxo7Nf59eBQy/brBmsjsCdw6lUWpKupodv8bfPFaUuuA
 7cGk8nUqVBqa0D4m+qwuGXt0GdkMsAhQOjYuxiQoZ3lN1
X-Received: by 2002:a05:600c:2159:b0:3d0:7865:e2db with SMTP id
 v25-20020a05600c215900b003d07865e2dbmr20620131wml.70.1670384852904; 
 Tue, 06 Dec 2022 19:47:32 -0800 (PST)
X-Google-Smtp-Source: AA0mqf6kqQEj9pm+6kUvHBVIO13Ld7YZGMV+6lLj1pXAL0g/3TIx2R1f/2qeyn/sZgPhYmMjp7zAqRLpRUx7mq8VEiQ=
X-Received: by 2002:a05:600c:2159:b0:3d0:7865:e2db with SMTP id
 v25-20020a05600c215900b003d07865e2dbmr20620124wml.70.1670384852590; Tue, 06
 Dec 2022 19:47:32 -0800 (PST)
MIME-Version: 1.0
References: <20221205130605.250715-1-zhangboyang.id@gmail.com>
 <20221205130605.250715-5-zhangboyang.id@gmail.com>
 <jlgh6y8tsx6.fsf@redhat.com> <20221207031017.GA30466@mazu>
In-Reply-To: <20221207031017.GA30466@mazu>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Wed, 7 Dec 2022 03:47:21 +0000
Message-ID: <CADWks+Zfwf-1jMBAQuu3zGhcec+8LVvUYtPSpwQ9oWsUT1ohGw@mail.gmail.com>
Subject: Re: [RFC PATCH 4/4] kern/efi/sb: Use shim to verify font files
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Robbie Harwood <rharwood@redhat.com>, Michael Chang <mchang@suse.com>, 
 Zhang Boyang <zhangboyang.id@gmail.com>, Steve McIntyre <steve@einval.com>
Content-Type: multipart/alternative; boundary="000000000000c6fd7f05ef34c7c8"
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 07 Dec 2022 03:47:50 -0000

--000000000000c6fd7f05ef34c7c8
Content-Type: text/plain; charset="UTF-8"

Yes yes yes yes. Signed dtb in grub at last.

On Wed, 7 Dec 2022, 03:16 Michael Chang via Grub-devel, <grub-devel@gnu.org>
wrote:

> On Tue, Dec 06, 2022 at 11:09:57AM -0500, Robbie Harwood wrote:
> > Zhang Boyang <zhangboyang.id@gmail.com> writes:
> >
> > > Since font files can be wrapped as PE images by grub-wrap, use shim to
> > > verify font files if Secure Boot is enabled. To prevent other PE files
> > > (e.g. kernel images) used as wrappers, it only allows files marked as
> > > Windows GUI used as wrappers.
> >
> > Thanks for writing this; it's helpful to have something concrete to look
> > at.
> >
> > This approach is very font-focused, and while I understand that given
> > the discussion, I do still wonder if it wouldn't be better to make fonts
> > an instance of modules.  If fonts become instances of modules, and
> > modules are wrapped into PE files, that not only seems cleaner but also
> > gives us signed module support without baking those into the image.
>
> Why not just making the PE wrap applicable to all file types, be it font
> files, grub modules or even (static) initrd. Providing a solution to
> sign arbitrary data or binary with this PE envelope sounds to me a very
> attractive feature and worthwhile the extra miles. :)
>
> Thanks,
> Michael
>
> >
> > What do you think?
> >
> > Be well,
> > --Robbie
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c6fd7f05ef34c7c8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Yes yes yes yes. Signed dtb in grub at last.</div><br><di=
v class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, 7 Dec=
 2022, 03:16 Michael Chang via Grub-devel, &lt;<a href=3D"mailto:grub-devel=
@gnu.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">On Tue, Dec 06, 2022 at 11:09:57AM -0500, Robbie Harwood wrote:<br=
>
&gt; Zhang Boyang &lt;<a href=3D"mailto:zhangboyang.id@gmail.com" target=3D=
"_blank" rel=3D"noreferrer">zhangboyang.id@gmail.com</a>&gt; writes:<br>
&gt; <br>
&gt; &gt; Since font files can be wrapped as PE images by grub-wrap, use sh=
im to<br>
&gt; &gt; verify font files if Secure Boot is enabled. To prevent other PE =
files<br>
&gt; &gt; (e.g. kernel images) used as wrappers, it only allows files marke=
d as<br>
&gt; &gt; Windows GUI used as wrappers.<br>
&gt; <br>
&gt; Thanks for writing this; it&#39;s helpful to have something concrete t=
o look<br>
&gt; at.<br>
&gt; <br>
&gt; This approach is very font-focused, and while I understand that given<=
br>
&gt; the discussion, I do still wonder if it wouldn&#39;t be better to make=
 fonts<br>
&gt; an instance of modules.=C2=A0 If fonts become instances of modules, an=
d<br>
&gt; modules are wrapped into PE files, that not only seems cleaner but als=
o<br>
&gt; gives us signed module support without baking those into the image.<br=
>
<br>
Why not just making the PE wrap applicable to all file types, be it font<br=
>
files, grub modules or even (static) initrd. Providing a solution to<br>
sign arbitrary data or binary with this PE envelope sounds to me a very<br>
attractive feature and worthwhile the extra miles. :)<br>
<br>
Thanks,<br>
Michael<br>
<br>
&gt; <br>
&gt; What do you think?<br>
&gt; <br>
&gt; Be well,<br>
&gt; --Robbie<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000c6fd7f05ef34c7c8--

