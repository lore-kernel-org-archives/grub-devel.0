Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p0bzZ-0000uL-DP
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2022 00:20:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p0bzT-0000sl-Du
 for grub-devel@gnu.org; Thu, 01 Dec 2022 00:20:08 -0500
Received: from mail-ua1-x934.google.com ([2607:f8b0:4864:20::934])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p0bzR-000675-2W
 for grub-devel@gnu.org; Thu, 01 Dec 2022 00:20:06 -0500
Received: by mail-ua1-x934.google.com with SMTP id q6so214331uao.9
 for <grub-devel@gnu.org>; Wed, 30 Nov 2022 21:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=K5v7ZQDvefU0rNl9oco/fmDwh/gmzKPrER84H5zacr8=;
 b=d4gjFPC9XoHSf4W30OQKwIIQv8aKanmJnUr1pWsrDX1RBJN9kjg3Q6Gs+vmOKY/Ykj
 atChxxedRLdlXX+BtciSX2NLjbpUeoZmOX8JTZp1DzX7Z7g1mrJCxjgDLFvJbHQDTFgO
 LA83fsoGL4o+vIT/DL3hbYRIiqXiHyw1zdSAkMvsMvPajVgQvu25sUqzLIAb+XRbCtYh
 WxNwsaeeXdyGiwakAX3Q7DUVd0ZJaVDcesz+HvcVtOZVOJzREkNe8BhcRMJjyv23inPB
 O6ESXB8WHCrZWnHmnwJVK8ZSRJddvmxeWcowIYbSNpsQy9NDLje7rMrcSCJTe5i3ULeb
 eN9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=K5v7ZQDvefU0rNl9oco/fmDwh/gmzKPrER84H5zacr8=;
 b=abi5k0UVvB3rITBz2e5j+RuhZJT+im5PbU7Is6yuAKdKS9c03wusU5i/1ZhZWaknWb
 K7gqS5dGtVtTG8abP0gH2/GjpQ5jfMUtCm7lX7F28rBdA+FAwHAbOXIVAvRP1gFpMt5x
 tOFMktULdAYle1IcFqet5VYJEunp3IsLFrpX4BxNaaWcaS5O0++uyk+sjRzUg+E2zu4f
 7Ek7VlpwdNfDZebeaM7JmceWXxacVsVxWSTzQGH1NFh6tSyQAvk9vuxgpSjKhl6tJWCN
 oblpXRR2LdY+UDdBH3F+O1zFHfUJlxWTFfJxmcxctfB5LVVm1u89DQbvPpn41eHX4GCM
 iIpw==
X-Gm-Message-State: ANoB5pmlTd9WX08dn2m62Wwkpl9XLsiXqKNl3BbVpX/Abc93d7K0uuXG
 1qXV0RDGN9CPYbeuOpqQbMPsGw==
X-Google-Smtp-Source: AA0mqf5C8CqxMwMLMqSPaq6+KNc5R/H1EQlSPhj6TVoHlHlpLNPt5Vd8MqucLYWSn96gls0DfomTLw==
X-Received: by 2002:ab0:6d81:0:b0:418:d91d:7b54 with SMTP id
 m1-20020ab06d81000000b00418d91d7b54mr28233900uah.3.1669872001501; 
 Wed, 30 Nov 2022 21:20:01 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 bk44-20020a05610254ac00b003acda2bb541sm382843vsb.5.2022.11.30.21.19.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Nov 2022 21:20:01 -0800 (PST)
Date: Wed, 30 Nov 2022 23:19:47 -0600
From: Glenn Washburn <development@efficientek.com>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, Diego Domingos <diegodo@linux.vnet.ibm.com>,
 dja@axtens.net, sudhakar@linux.ibm.com
Subject: Re: [PATCH 0/6] Dynamic allocation of memory regions and IBM vTPM v2
Message-ID: <20221130231947.44624ef5@crass-HP-ZBook-15-G2>
In-Reply-To: <2ae2e7d7-b86b-4221-3328-3ce0fc4c0893@linux.ibm.com>
References: <20220811174104.1148447-1-diegodo@linux.vnet.ibm.com>
 <20221124175624.kicbqsuesqqjxvjd@tomti.i.net-space.pl>
 <71a82a45-7caa-3149-89a7-7fe11cd01540@linux.ibm.com>
 <663beab6-860e-1afb-5529-91c217c37c94@linux.ibm.com>
 <2ae2e7d7-b86b-4221-3328-3ce0fc4c0893@linux.ibm.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::934;
 envelope-from=development@efficientek.com; helo=mail-ua1-x934.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 01 Dec 2022 05:20:09 -0000

On Wed, 30 Nov 2022 17:42:40 -0500
Stefan Berger <stefanb@linux.ibm.com> wrote:

>=20
>=20
> On 11/30/22 16:24, Stefan Berger wrote:
> >=20
> >=20
> > On 11/30/22 14:47, Stefan Berger wrote:
> >>
> >>
> >> On 11/24/22 12:56, Daniel Kiper wrote:
> >>> Hi,
> >>>
> >>> Adding Sudhakar and Glenn...
> >>>
> >>> On Thu, Aug 11, 2022 at 02:40:58PM -0300, Diego Domingos wrote:
> >>>> Hello,
> >>>>
> >>>> This is an addition to the series sent from Daniel Axtens
> >>>> (https://lists.gnu.org/archive/html/grub-devel/2022-04/msg00064.html=
).
> >>>>
> >>>> Patch 'ieee1275: request memory with
> >>>> ibm,client-architecture-support' implements vectors 1-4 of
> >>>> client-architecture-support negotiation However, during some
> >>>> tests, we found this can be a problem if:
> >>>>
> >>>> - we have more than 64 CPUs
> >>>> - Hardware Management Console (HMC) is configured to minimum of
> >>>> CPUs >64 (for example, min of 200 CPUs)
> >>>> - Grub needs to request memory.
> >>>>
> >>>> If vector 5 is not implemented, Power Hypervisor will consider
> >>>> the default value for vector 5 and 64 will bet set as the
> >>>> maximum number of CPUs supported by the OS, causing the machine
> >>>> to fail to init. Today we support 256 CPUs (max) on Power, so we
> >>>> need to implement vector 5 and set the MAX CPUs bits to this
> >>>> value.
> >>>>
> >>>> The patches 11-15 aren't merged to the grub tree yet, so I'm
> >>>> sending those patches again together with my patch to implement
> >>>> vector 5 on top of them.
> >>>>
> >>>> The patches 11-15 contains the following:
> >>>>
> >>>> Daniel Axtens (4):
> >>>> =C2=A0=C2=A0 ieee1275: request memory with ibm,client-architecture-s=
upport
> >>>> =C2=A0=C2=A0 ieee1275: drop len -=3D 1 quirk in heap_init
> >>>> =C2=A0=C2=A0 ieee1275: support runtime memory claiming
> >>>> =C2=A0=C2=A0 [RFC] Add memtool module with memory allocation stress-=
test
> >>>>
> >>>> Stefan Berger (1):
> >>>> =C2=A0=C2=A0 ibmvtpm: Add support for trusted boot using a vTPM 2.0
> >>>
> >>> I went through all patches and cannot see major problems with
> >>> them. Though there are a lot of minor things which have to be
> >>> fixed. Sadly due to number of them I cannot simply ignore that.
> >>>
> >>> Here is the list of the issues:
> >>> =C2=A0=C2=A0 - functions calls/sizeof(): e.g. "grub_printf()" should =
be
> >>> replaced with "grub_printf ()", add space before "(", in the
> >>> code; though I am OK with the former in comments and commit
> >>> messages,
> >>> =C2=A0=C2=A0 - casts: e.g. "*(grub_uint32_t *)data" should be replace=
d with
> >>> "*(grub_uint32_t *) data", add space between ")" and "data",
> >>> =C2=A0=C2=A0 - s/__attribute__((packed))/GRUB_PACKED/
> >>> =C2=A0=C2=A0 - if you use grub_err_t type please test for GRUB_ERR_NO=
NE
> >>> instead of !err or err; please do not use plain numbers, e.g. 0
> >>> to substitute GRUB_ERR_NONE,
> >>> =C2=A0=C2=A0 - if you test pointers for NULL please test using NULL
> >>> constant instead of e.g. !ptr
> >>> =C2=A0=C2=A0 - if you use a value often please define constant for it=
; good
> >>> candidate for such change is at least 0x30000000 in the patch #3;
> >>> if constant definition is an overkill please comment what given
> >>> numbers/strings mean or at least where they come from,
> >>> =C2=A0=C2=A0 - please do not use "//" for comments,
> >>> =C2=A0=C2=A0 - I am OK with lines a bit longer than 80; so, please do=
 not
> >>> wrap lines too early,
> >>
> >> This is a bit vague but I think I addressed them now.
> >>
> >>> =C2=A0=C2=A0 - year in the copyright should be 2022.
> >>>
> >>> The GRUB coding style is described here [1] and you can find good
> >>> example of coding style in the grub-core/kern/efi/sb.c file.
> >>>
> >>> Please take into account latest comments from Daniel A. and Glenn
> >>> too.
> >>
> >> I don't know how to support the memtool without --enable-mm-debug
> >> at the same time since the module seems to be missing then but the
> >> build system still expects it on 'make install'. Unless there's an
> >> existing example of how to do it I would not post with this patch.
> >>
> >> I can get it to create an empty module with this trick here but
> >> don't know whether this helps the cause.
> >>
> >> GRUB_MOD_FINI (memtools)
> >> {
> >> #ifdef MM_DEBUG
> >> =C2=A0=C2=A0 grub_unregister_command (cmd_lsmem);
> >> =C2=A0=C2=A0 grub_unregister_command (cmd_lsfreemem);
> >> =C2=A0=C2=A0 grub_unregister_command (cmd_sba);
> >> #else
> >> =C2=A0=C2=A0 (void) grub_unregister_command;
> >> #endif
> >> }
> >>
> >>
> > In 1/6 we have this here. Is this sufficiently gating the usage of
> > the code or do we need to use '#if defined(__powerpc__)' to only
> > compile code newly added powerpc-specific code=C2=A0 used due to this
> > flag being set?
> >=20
> > +
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (grub_strncmp (tmp, "IBM,", 4) =3D=
=3D 0)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_ieee1275_set_flag
> > (GRUB_IEEE1275_FLAG_CAN_TRY_CAS_FOR_MORE_MEMORY);
> >=20
> >=20
>=20
> And yet another question: Is __i386__ actually using
> grub-core/kern/ieee1275/init.c ? I don't see it compiling this file
> but there's a #ifdef __i386__ in this file.

Yes, there is a i386-ieee1275 target. It builds and the tests run
successfully, iirc.

Glenn

>=20
> >>
> >> =C2=A0=C2=A0=C2=A0 stefan
> >>
> >>>
> >>> If something is not clear please drop me a line.
> >>>
> >>> Last but not least, sorry for huge delay. I hope I will be able to
> >>> review much faster next version of this patch set.
> >>>
> >>> Daniel
> >>>
> >>> [1]
> >>> https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Codin=
g-style
> >=20
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel

