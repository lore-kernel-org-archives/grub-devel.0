Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mn1Su-0006mp-Da
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2021 11:37:50 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54790)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mn1Sq-0006jn-3A
 for grub-devel@gnu.org; Tue, 16 Nov 2021 11:37:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:44491)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mn1So-0005ub-N2
 for grub-devel@gnu.org; Tue, 16 Nov 2021 11:37:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1637080661;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/ps9mhNdLzRZHzyutXYDJEy+EGxbmGCJ1KKrRRPxSwY=;
 b=PrZ08r4x/XdLqZcVrxTapWgPPK9e1SVdQQBV+91su24AcKWKJTbSnM9Poq0gMNemOY8uqj
 a/FLQ3gZSlwqpi64ChhNIw60wrmHvot2ip71Kmj6SzJMTQFbucSsczOuHhgtwyu0Ai0EF4
 eqET4eYvQlerI7wGPIY1kITPiEuGK6M=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-296-_Up_HSaNNG-F2eXNSy3W9g-1; Tue, 16 Nov 2021 11:37:40 -0500
X-MC-Unique: _Up_HSaNNG-F2eXNSy3W9g-1
Received: by mail-qk1-f199.google.com with SMTP id
 bm9-20020a05620a198900b004629c6f44c4so13997423qkb.21
 for <grub-devel@gnu.org>; Tue, 16 Nov 2021 08:37:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=/ps9mhNdLzRZHzyutXYDJEy+EGxbmGCJ1KKrRRPxSwY=;
 b=n6MVZiCROXUBg9d07cDyttjoO07ArzGraPG7CiDMOT5u5tiwiTs6F/eh0YgjzG3sNK
 R8N6PCDtghm7b1jj+B+0kVPyPrJ0G2MwdOohvPqrwdj1vT/tMorv8ym2ywwcmvDfM7c5
 DecXolKN9y3TZB7jiaih3OVH+ujB6TV6jPXNRe7nVTKW/zH1+fzH7AS/bJJITkHlZlpL
 bs4H4juVZlaHGQguHkjYqzompQ0ehF6UkBHW199hhzz+QUEp7BV82Kb4JvU4YJkxmkF3
 mEYysRP+MeTK3i15aGGAVskzzWyEu1gsQzYXYOFt2VID5iylRehns4BKP/CdGqLqTZHp
 WpGQ==
X-Gm-Message-State: AOAM532ugcBSHtWAdtYDLkkB25sIzPUBmB3rBOrv2pHeXP6i8kTrlZH8
 5oKTbvvSwDMJhM4PJGQXMS6x3VbEat8pvC2w09gv6+Z1ZrMz9pD2M7ka6THNA6yvggGhe+u2U4s
 60fti9Dnj57c=
X-Received: by 2002:ac8:20a:: with SMTP id k10mr9059591qtg.280.1637080659430; 
 Tue, 16 Nov 2021 08:37:39 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzGILtKXPLow2WegszYWgjSWAOdWjbcZL5bg4ogQRd9LsGqsmSznHGOdGqqUauLQxEy2msfwA==
X-Received: by 2002:ac8:20a:: with SMTP id k10mr9059530qtg.280.1637080658963; 
 Tue, 16 Nov 2021 08:37:38 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id c4sm8757361qkf.122.2021.11.16.08.37.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Nov 2021 08:37:38 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, The development of
 GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] powerpc-ieee1275: load grub at 8MB, not 2MB
In-Reply-To: <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
References: <20211116034205.463101-1-dja@axtens.net>
 <20211116034205.463101-2-dja@axtens.net>
 <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
Date: Tue, 16 Nov 2021 11:37:33 -0500
Message-ID: <jlg4k8chx9u.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.697,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 16 Nov 2021 16:37:45 -0000

--=-=-=
Content-Type: text/plain

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:

> Was it tested on powerpc-based Macs? They're still useful for
> debugging and developpement despite their age

Per Daniel's message:

    The tests with powerpc32 using the OpenBIOS OF implementation seem
    to still work. I have no 32-bit Apple hardware to test on.

But generally, I don't think this is a reasonable requirement.

Not only are powerpc macs very old at this point (discontinued 2006 - 15
years ago), but there also aren't really distros that supports them
(Debian dropped them in 8, Fedora around 12, Suse in it looks like 7).
Sure, Gentoo might work - but these are by no means fast machines.

To be constructive: I submit that if users/developers want to test on
these machines that they have and use, we should incorporate their
feedback where reasonable.  But let's not hold back patches over
hypothetical concerns for a dead architecture. [1]

Be well,
--Robbie

1: I love these machines.  I grew up with them.  But they're solidly
   retro now.  And many of them have design failures that cause them to
   self-destruct, which makes them particularly difficult retro to
   manage.

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmGT3k0UHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEJmeA/9FxxYaGsaVxg602RzftNOmpIipDYm
pZBw00SED+Vm8fdMfZD8KfyZcfMXRR0SFCRTW1nMF44o4xIPrW4Ga5jxd16ImJPu
8dbQD8UpU7ugcjsm9pBU6EL053qo+e/O4N9bgbvL1bCtStZMA67K2CEjaGA9vAFf
hd+OpqNPFGy9lU+JdPL0eeokxDkqBp14Or1fqra+oyMHV0etsDLnzlM+PQXBhUsY
FuazfzYDXuYNa9P4PJpwD73FhVejkzHt87PE++HCNfxlCl/M91tqxh59DUKlbUkw
GH3BFX9t6b0CPnrV1HG8uTGV7eSY3pzAzOxjR3jpEeIccoEpl8+ioN56YPz2FvtD
w504TOS+eP2kD7dNeEpME7TOqremxs7RyVxW+4yB6ecWQFAQUvhvXFs5LlVazcwp
m7px8qKs0WetLXEp2ZlG+sBYJEXDGPI7wCP7A4MT5AMUhFCN4vqKxyciGA9iy75y
J7G5DWKp7Yx9OI1sV1teykyI4Y++dltkrO9dzRcxNeMxDic71RQa9RevLvT1HUZV
WeIZvTef05b9GDU6+boSg/eHWFrr799Y9GpxNeE00wlT8zCk0cfnUEsYLIoM5PS9
icUJSVYZCQyMxmFjMLsiYO6YEKRBA8Ld08HpmGgzTt3QdTL8q1/5RWgBc94HNqnC
eSXvITuUow5MHnY=
=dwS8
-----END PGP SIGNATURE-----
--=-=-=--


