Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oT6Dk-0003YT-OC
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2022 14:44:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50238)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oT6Db-0003Vg-Or
 for grub-devel@gnu.org; Tue, 30 Aug 2022 14:44:12 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:50422)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oT6Da-0005TE-0s
 for grub-devel@gnu.org; Tue, 30 Aug 2022 14:44:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1661885049;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Arhl4mD4UjuhY0XnYmatn+B0a38R+MDjC0JAbzJSK28=;
 b=jUCG+IRDNZe6e5heBgiI9tPf9TsaGBZQe55Lu5h3SA81oEAOTbH39nKW+Li54xwlD8Xt7V
 5fsiUDVsm17BXZP9pAYW0wtrNeT6L3p8ktZWFO0YC3Dm7eLuHvHY3Kufw2clAiIkDd5Itj
 tDBMbJQMTFv4Sk4Fzz/MQQ6gTDOJBGo=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-640-Qkg8BqiXNySTUW6bLR5ocA-1; Tue, 30 Aug 2022 14:44:07 -0400
X-MC-Unique: Qkg8BqiXNySTUW6bLR5ocA-1
Received: by mail-qv1-f70.google.com with SMTP id
 ll5-20020a056214598500b0049905d71166so3656862qvb.14
 for <grub-devel@gnu.org>; Tue, 30 Aug 2022 11:44:07 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=mime-version:message-id:date:references:in-reply-to:subject:cc:to
 :from:x-gm-message-state:from:to:cc;
 bh=Arhl4mD4UjuhY0XnYmatn+B0a38R+MDjC0JAbzJSK28=;
 b=kWvhbAKKvogezrZO3hsrTyYr2s7q5u1wShOcbUSXCa5M615JRQqSaizjlyjb7ArZNO
 2nFUk/sZhfX0MiLY8LAAsc98/h2qXjTwf3JmKnXk4EE/qGXkujVdG6HJ47r64RtMNMzA
 /2rJxbxlmJkBMxc9yvZgafbBDHuUpkJbtQCqvxuLHVglGMGUTZwcitL5lENvJxNJo55l
 Uke+cR4KjkRug8h4V4spfzJ/p3rN8leQpYX1ZQ93ykXSUDYcFECUgblF4mVWo3oPmZYE
 CaCU1cqN6sQ5nWH/QiEHpP89Y5ur2cVQyJhe9tQl9mNCq6+LypEpYh4dzN9GEm+ob1nb
 WT+w==
X-Gm-Message-State: ACgBeo1NDy0/PdG9AOKeHIw6kkx31NWih7EJET+ONlspWX5Tj1gBT5N6
 khQ6hHH8ppYYfKDUZOwhXX7VuXqtHEW6CsFlwq+JiIHyTUrWHzShBuNkFT51OAaXRq0SZLrBBqD
 22pI37CZ6ELU=
X-Received: by 2002:a05:622a:607:b0:343:4f06:fdd4 with SMTP id
 z7-20020a05622a060700b003434f06fdd4mr15581255qta.321.1661885046738; 
 Tue, 30 Aug 2022 11:44:06 -0700 (PDT)
X-Google-Smtp-Source: AA6agR7a4kRK4X1jwfovdcCz5CkuxAyiOMlPUEI+1awDeWQ2kTu+fEXbTy80Ik1D4eH3t+124FJz8w==
X-Received: by 2002:a05:622a:607:b0:343:4f06:fdd4 with SMTP id
 z7-20020a05622a060700b003434f06fdd4mr15581233qta.321.1661885046415; 
 Tue, 30 Aug 2022 11:44:06 -0700 (PDT)
Received: from localhost (pool-96-237-164-50.bstnma.fios.verizon.net.
 [96.237.164.50]) by smtp.gmail.com with ESMTPSA id
 bs31-20020a05620a471f00b006bb83c2be40sm8696723qkb.59.2022.08.30.11.44.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 30 Aug 2022 11:44:05 -0700 (PDT)
From: Robbie Harwood <rharwood@redhat.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Daniel Axtens
 <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Remove HFS support
In-Reply-To: <6ff3b636-a06b-58ec-511f-d8c5c1ae675d@physik.fu-berlin.de>
References: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
 <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
 <871qtbowcj.fsf@dja-thinkpad.axtens.net>
 <181a0e9e-cf1c-a11f-e30f-2b14093462ad@physik.fu-berlin.de>
 <871qt3uo53.fsf@dja-thinkpad.axtens.net> <jlg4jxtd6wc.fsf@redhat.com>
 <6ff3b636-a06b-58ec-511f-d8c5c1ae675d@physik.fu-berlin.de>
Date: Tue, 30 Aug 2022 14:43:58 -0400
Message-ID: <jlgy1v5bmhd.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 30 Aug 2022 18:44:14 -0000

--=-=-=
Content-Type: text/plain

John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> writes:

> On 8/30/22 18:37, Robbie Harwood wrote:
>
>> As the person currently responsible for the Red Hat tree: I am also
>> not happy about this state of affairs.
>
> I don't want to sound rude, but GRUB isn't a RedHat-only project, it's a
> community project.

Nowhere in my post did I say I was speaking for grub - the tag at the
top literally says that my post is intended as the Red Hat tree
maintainer.

I'm not an upstream maintainer and it is not reasonable to presume that
I speak for grub, or that my views represent those of the project.

> So, while I understand RH's point of view, I would also like to ask
> you to see other people's perspectives.

If you're going to make claims like this, you need to actually engage
with what others are saying.  Seeing someone else's perspective doesn't
mean you think they're right: it means you're trying to engage with
their viewpoint in order to reach consensus.  I do not see engagement
with my viewpoint from you, and meanwhile I'm trying to engage with
yours.

>> If a use case is to be supported, someone needs to actually do the
>> leg work to support it.  Bug reports are all well and good, but if no
>> one's actually able to fix them, they're just making a pile that's in
>> the way.
>
> Vladimir has asked multiple times for bug reports on the issues and he
> said, he would fix them. I also offered that we do a crowd-funding
> campaign to fund the development. I would be happy to throw in some
> money as well.

That's nice of you to offer, but you should know that those of us
already employed full-time in software will likely be unable to receive
those funds.  It is also not the same thing as having that work get
done.  For my part, I reviewed the original POWER patch and am happy to
review changes to make it powermac compatible.

> So, if we could get some report on what needs to be addressed, that would
> be great.

I think I was pretty clear about this in the part of my message that you
trimmed out, but I'll reiterate just in case: the series Daniel Axtens
and I are talking about is "powerpc-ieee1275: support larger core.elf
images" on which you provided feedback on 2021-11-23.  Daniel Axtens
last asked you on-list for additional debugging information on
2022-05-17, to which you have not replied.  Daniel also indicated in
that post that they are likely at the limit of their ability to debug
the failure regardless.

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmMOWm8UHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEJbOA/+O1/GZopP9YpcFR5t5D3Ei5tJkWeH
fe1pSV/itejBRDZ42TY6vgEe7V5dVwQMF4ySnXIYTe+mMbYCZALV1WICWOfMlFj2
ZZMOWFvoxInQzryivQyyNxa46B/h7Ed63L0iz/gFfh8E0+ke/gsdii3gBKgbsNmr
+MHD0UXQ4gs5pesXttF8TfAfStNraBKuMxbYNbO5KidkKp3ZLrqB5NeE8MPNpZic
DnKEZnS2wPVwsUH4kMjzS6V5O8OFP0vL0/nJNZEem2GJAuRNoYmUy/sfQbkkIn9P
M0xOkKrS8gccVLZCZckGGAYDFhyaYiro2XYeV0ezYOmx3tfAlzQ4VxWKmM0ZLvCc
l0Ell7XRbNnKM6R5DSaKAgO8VXIdXbYmsl2GNXYqKsk7rUujmzjPIZwUcQtKGwdn
J0bwQuMgfqGff7TGSszpT8SnvYNDnScsu+b3dB7eSXGtejoa73LFnSQwy83vAOuh
6oAy8y6YVTMosAKOlD4CHY3Ua1JAEonP/KRpFwX/t3qoA//Gs9rapvQv6OJxhgKr
SstmZWl5BLOZpk6GrgmSxfaz6SjAVaRxOqmdcJV8sLkMLBZfSp8EeoTBLnHHasxk
2ZPpA/ZMxiXLDzO9ew1NjGRQ1/lTZYpfxDYjIBY6g3pJiU5jlW+BCFO6Bc8U9OYC
Biu/CoF7y4ebCIQ=
=naPZ
-----END PGP SIGNATURE-----
--=-=-=--


