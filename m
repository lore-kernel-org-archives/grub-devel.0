Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOQpy-0004Vc-0Z
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 16:07:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57348)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOQpw-0004Tq-CT
 for grub-devel@gnu.org; Mon, 22 Mar 2021 16:07:40 -0400
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434]:39433)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOQps-0000zA-VZ
 for grub-devel@gnu.org; Mon, 22 Mar 2021 16:07:39 -0400
Received: by mail-pf1-x434.google.com with SMTP id c17so4943036pfn.6
 for <grub-devel@gnu.org>; Mon, 22 Mar 2021 13:07:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=/utqVTh194tp7reQXcZBftyui4sS35MPaAgJDVY/e74=;
 b=IntiimFBuZWzjaHg1bkG73sI0GngchXA4Nthv2bh0Rml8f4Hs6PPUw4r4D+co2MIx2
 kwhnMCSsbjVjnr6oy4+wpYRil4usr3Vt88SSz4NvNSVVkpeDi+Kaf594rRB6AUmw7dRK
 xdyXU3lojBNpb4gKnXKOKilgLqc0ZL/7pmza7M9jZHSCkYk/G9/VPfy3No2rpT1ylfST
 OiW5LHeg+t3tsPG815MftJ/KsGGEunFYeE6E3ZwDrgNH81iEn3F3EB/9qIFuI/5CyDDP
 if4hJ7Yi7O8Q02psWkcFEGYaNxcOYYUk3xHgtyog9O1Mhq7ivAtu+KtE7LzzpLHmQf+v
 +j7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=/utqVTh194tp7reQXcZBftyui4sS35MPaAgJDVY/e74=;
 b=H/xFcmvV9e3tLfjFVHrV3/iJTZkhFVBQjCDQoAvLCFrmGRE1ilKSPkqRyXLIA5phwW
 MMTIpUdo6MibUI3qPK+9xISuyDeE/wH1nZrmSmuQXfOJj+qpee0oxCG4b0YCatUBbUJN
 AtzPP4+67OjFnKvyH4dPVpdUqWrECdxS4BPxkG2B/TIL94qxqzEMnam6MCwuJTmIwg1v
 fLKAg6g5EARm4v/9nDLiT2gycvcAACPQq5LY9XME9RAm0LsxR+UAOaSsZHJTxkI8nFR3
 OKB2aGBk/eaIP25bIh0QMJQhzU+iOMaxgOgfjO3n9OyxNAD2lAGdnYkvcTW8Qekq+Ew+
 u7gA==
X-Gm-Message-State: AOAM531qpMWnUdDhCipsmL2Z5cm/rmF6CBIRttNGwt9C2DZkhTyUwPMm
 27SyVSyHYGRmKpLxApIDn99FAg==
X-Google-Smtp-Source: ABdhPJx3zMVYU6tLl9gHoH9eaxXVxPBw4T7yB5BqjoKuhIm17Yfl8bGqnZGCCVZiFrdroLg46j3eXQ==
X-Received: by 2002:a17:902:74c1:b029:e6:ef44:51ee with SMTP id
 f1-20020a17090274c1b02900e6ef4451eemr303209plt.14.1616443654485; 
 Mon, 22 Mar 2021 13:07:34 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:ab16:db00:db6a:6518:a1d2:8f2d])
 by smtp.gmail.com with ESMTPSA id e190sm14149454pfe.3.2021.03.22.13.07.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 22 Mar 2021 13:07:34 -0700 (PDT)
Date: Mon, 22 Mar 2021 15:07:30 -0500
From: Glenn Washburn <development@efficientek.com>
To: Maksim Fomin <maxim@fomin.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] cryptodisk: Allows UUIDs to be compared in a
 dash-insensitive manner
Message-ID: <20210322150730.59a03b7a@crass-HP-ZBook-15-G2>
In-Reply-To: <qwtWCP2jdRAxYbzS6-DriM4Es16dJlM8TQVZIiB8IgoUyMYSkbhtJ_73DqsbsIbzekSyc7TNVjR7QyStAb8lqvjZHNDNuwWw-sld2bYQSGs=@fomin.one>
References: <20210321183606.1829782-1-development@efficientek.com>
 <qwtWCP2jdRAxYbzS6-DriM4Es16dJlM8TQVZIiB8IgoUyMYSkbhtJ_73DqsbsIbzekSyc7TNVjR7QyStAb8lqvjZHNDNuwWw-sld2bYQSGs=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=development@efficientek.com; helo=mail-pf1-x434.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 22 Mar 2021 20:07:40 -0000

On Mon, 22 Mar 2021 18:54:53 +0000
Maksim Fomin <maxim@fomin.one> wrote:

> =E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90 Original =
Message =E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90
> On Sunday, March 21, 2021 6:36 PM, Glenn Washburn
> <development@efficientek.com> wrote:
>=20
> > A user can now specify UUID strings with dashes, instead of having
> > to remove dashes. This is backwards-compatability preserving and
> > also fixes a source of user confusion over the inconsistency with
> > how UUIDs are specified between file system UUIDs and cryptomount
> > UUIDs. Since cryptsetup, the reference implementation for LUKS,
> > displays and generates UUIDs with dashes there has been additional
> > confusion when using the UUID strings from cryptsetup as exact
> > input into GRUB does not find the expected cryptodisk.
> >
> > A new function grub_uuidcasecmp is added that is general enough to
> > be used other places where UUIDs are being compared.
> >
> > Signed-off-by: Glenn Washburn development@efficientek.com
> >
> > I have another version of grub_uuidcasecmp which is more efficient
> > by not copying the UUID bytes to another buffer to strip out the
> > dashes. This also implies that it does not require null-terminated
> > strings as inputs because one can use the n parameter to prevent
> > access beyond length of array.
> >
> > However, I'm not sure we're so memory constrained that the added
> > complexity is worth it here, so I've chosen to submit this simpler
> > version. If that assumption isn't valid, I can submit the more
> > complex version. This current version uses two extra buffer copies,
> > one to copy the UUID out of the LUKS header to ensure the string is
> > null-terminated (unnecessary in geli), as this version of
> > grub_uuidcasecmp expects, and another in grub_uuidcasecmp to strip
> > out dashes so that grub_strncasecmp can be called.
> >
> > Another benefit of this is that the complexity of UUID processing
> > is moved into one place as opposed to each cryptodisk module
> > potentially having that complexity (eg. current code duplication in
> > LUKS1 and LUKS2 modules).
> >
> > Glenn
> >
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> Thanks! Does it mean when this patch (or alternative) is accepted,
> this out-of-tree patch
> (https://grub.johnlane.ie/assets/0005-Cryptomount-support-for-hyphens-in-=
UUID.patch)
> becomes redundant? I maintain an updated copy of this patch in one of
> linux distributions.

Yep, that patch only applies to LUKS1, while mine covers all official
cryptodisk modules. Afaict, if my patches are accepted there will be no
backward compatiblity issues for you. Since there's an infinitesimally
small chance that my patches are accepted into the 2.06 release, it
could be another 2 years before you see these patches in a 2.08
release. So depending on your distros policy on GRUB version, it could
still be a while.

Glenn

