Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q6crN-000780-I4
	for mharc-grub-devel@gnu.org; Tue, 06 Jun 2023 16:00:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <keescook@chromium.org>)
 id 1q6b1Y-0003TC-4L
 for grub-devel@gnu.org; Tue, 06 Jun 2023 14:03:16 -0400
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <keescook@chromium.org>)
 id 1q6b1W-0006La-6k
 for grub-devel@gnu.org; Tue, 06 Jun 2023 14:03:15 -0400
Received: by mail-qv1-xf2f.google.com with SMTP id
 6a1803df08f44-6261a61b38cso49932446d6.1
 for <grub-devel@gnu.org>; Tue, 06 Jun 2023 11:03:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1686074590; x=1688666590;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Af1Z7N5YuAJmzgl/lq6zUCJYxPs2oNgVSEdd0uq84ms=;
 b=BambGQxwtS2BcPDaFI4ulrkJ7Usymw7JZ4Ava6J9ERqBN93hlDy+FIrrFV6BEUwsgS
 9SK3XcJi5+/qha4SprKIittgWme/oH3mEzmlp7fipVD8o3DQFmNSfLtEyXbvpT2IYG+T
 qcVr1t2IXJUwWcFfuRV6RfToAI9wAR94VMYyI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1686074590; x=1688666590;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Af1Z7N5YuAJmzgl/lq6zUCJYxPs2oNgVSEdd0uq84ms=;
 b=fGtNdosuM3HgxphfebArdhY5AUxQLVroAN6jueFsPGor+rAelzR9BlFzCxWZr4zgJi
 BxUTlx5afQ/+LWFIfElscNWwaMnTysOwFl0T8Ke7U0RDLW1lnZhARxa8lP+RZkZ/3cbu
 6QcWRPZP1FKuLzR1GcHsQdwHzI0QOoXgAvPYgctbj09Wsc+cnbjz8IceDAiWLAseE1UU
 ICmdxuyLstvrATXGRhugq6rbxqgeaIcscRTebGF13LiHPEKx1dE5WQ12WgzDURhJSk5R
 vSJnFMTlMiv9VW8mM6dIx45F+DKMDvw4XJvNDTyil1FoXv7sFjg+P9yIvTyNWqquDHXH
 fzJg==
X-Gm-Message-State: AC+VfDx/5rjz0f/T7oGq02+9i7wvwEHt8u+8U/EfOrC3uEl8jzUFl7oS
 nrtASD4uI0OymE7XF8YDjzWWOil1ohp8XpMhYak=
X-Google-Smtp-Source: ACHHUZ55krkoNEAMSdxW0da9wMO/ctmBVksu4F2bhJeeBv0nA1PW8IdvJjPFCQ6dcHNjytLdUtI1sA==
X-Received: by 2002:ad4:5de5:0:b0:626:24c4:7d91 with SMTP id
 jn5-20020ad45de5000000b0062624c47d91mr384324qvb.26.1686074589496; 
 Tue, 06 Jun 2023 11:03:09 -0700 (PDT)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com.
 [209.85.160.182]) by smtp.gmail.com with ESMTPSA id
 p8-20020a0cfd88000000b00623927281c2sm5487838qvr.40.2023.06.06.11.03.08
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 06 Jun 2023 11:03:08 -0700 (PDT)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-3f9a81da5d7so24981cf.0
 for <grub-devel@gnu.org>; Tue, 06 Jun 2023 11:03:08 -0700 (PDT)
X-Received: by 2002:ac8:5912:0:b0:3e0:c2dd:fd29 with SMTP id
 18-20020ac85912000000b003e0c2ddfd29mr5365qty.4.1686074588173; Tue, 06 Jun
 2023 11:03:08 -0700 (PDT)
MIME-Version: 1.0
References: <20230606161020.2337550-1-julian.klode@canonical.com>
 <20230606161527.wlq4bhz7kg3qabpy@jak-t14-g3>
 <20230606170926.7lawabajepyppt7v@tomti.i.net-space.pl>
 <20230606172657.574yzsfgsq624k4i@jak-t14-g3>
In-Reply-To: <20230606172657.574yzsfgsq624k4i@jak-t14-g3>
From: Kees Cook <keescook@chromium.org>
Date: Tue, 6 Jun 2023 11:02:31 -0700
X-Gmail-Original-Message-ID: <CAGXu5jJDVM-68ApeaKuGt3Phxxi=OwrqgAaz=_DKjP-JUci4Lw@mail.gmail.com>
Message-ID: <CAGXu5jJDVM-68ApeaKuGt3Phxxi=OwrqgAaz=_DKjP-JUci4Lw@mail.gmail.com>
Subject: Re: [PATCH] osdep/linux: Fix md array device enumeration
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=keescook@chromium.org; helo=mail-qv1-xf2f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 06 Jun 2023 16:00:52 -0400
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
X-List-Received-Date: Tue, 06 Jun 2023 18:03:16 -0000

On Tue, Jun 6, 2023 at 10:27=E2=80=AFAM Julian Andres Klode
<julian.klode@canonical.com> wrote:
>
> On Tue, Jun 06, 2023 at 07:09:26PM +0200, Daniel Kiper wrote:
> > On Tue, Jun 06, 2023 at 06:15:27PM +0200, Julian Andres Klode wrote:
> > > On Tue, Jun 06, 2023 at 06:10:21PM +0200, Julian Andres Klode wrote:
> > [...]
> > This patch is in upstream as commit c39f27cd6 (osdep/linux: Fix md arra=
y
> > device enumeration).

Oh good. I really thought it had landed already, so thanks for
checking. I got worried this morning when I saw the email to
grub-devel. :P "Wasn't that fixed already?" :) But thank you for
making sure it hadn't gotten lost! Is there a way to close the tracker
item for it?

> [...]
> > I realized right now that MD_MAX_DISKS defined in commit c39f27cd6
> > (osdep/linux: Fix md array device enumeration) is not in sync with
> > commit 2a5e3c1f2 (disk/diskfilter: Don't make a RAID array with more
> > than 1024 disks). I think we should sync both numbers down to 1024...
>
> +1

Yeah, seems reasonable, though as I hinted in the original patch, this
number appeared to have been arbitrarily chosen by mdadm at the time.

-Kees

--=20
Kees Cook

