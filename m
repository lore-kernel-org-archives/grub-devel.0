Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q1ptb-0000dP-FN
	for mharc-grub-devel@gnu.org; Wed, 24 May 2023 10:55:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1q1ptZ-0000VY-5D
 for grub-devel@gnu.org; Wed, 24 May 2023 10:55:21 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1q1ptX-00049R-DI
 for grub-devel@gnu.org; Wed, 24 May 2023 10:55:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1684940116;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pMGUHOVMwFr0ErBuT7sUrs2ERJMRVZLl92O5aGbp4QU=;
 b=aW7xzq0UnfCkPHgHYOUfWjNgMJ40zfFL6msSDTFtvsiL+HSzuQlHdBk83S72pVWH8QYj3a
 CFIv+jNPFy7+S2X3ihgrz3kd4C2XIodqtQd6HQg8fzynDnK/4hyOBtPWORuQmt6Uy7qQ0X
 s3dNQMaDj5fSUQtUwbjVW75EOkXeiQ0=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-347-4wNu4_s3NOe8NTlgo0ithg-1; Wed, 24 May 2023 10:55:13 -0400
X-MC-Unique: 4wNu4_s3NOe8NTlgo0ithg-1
Received: by mail-lj1-f197.google.com with SMTP id
 38308e7fff4ca-2af2f4e71a2so6057641fa.1
 for <grub-devel@gnu.org>; Wed, 24 May 2023 07:55:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1684940112; x=1687532112;
 h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
 :from:references:in-reply-to:mime-version:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=pMGUHOVMwFr0ErBuT7sUrs2ERJMRVZLl92O5aGbp4QU=;
 b=X819NEpovPNzCdZFk+agWviRScEeejKF4RciNQjSYAZlFEEtFUe2ZxyykUFyJVU7LN
 n92VqWruGSiO37I5y9R39E4krzffpS/hIkFHHi6Q7ibaq0iA445a40zyuPIsLD7dZhwk
 dMxm+ExPLCPvO4kEX4THzYSevyUSMWuSLsScQ617szubr3Bip0RQPPZ4Mwa5b/2B52hC
 bdoFVmrgtSr9c0zRvQffv3nXfcWEbKnFcipMRRlUnFltSPKucBnc2aZ3hNolxO6DPN5o
 6Bvt8qTQjOIS60E+mLu3eSOmfWT5egu4qB+a/wFUzjBYKbRR5LskFzivO5VTFcG4XjCE
 +egA==
X-Gm-Message-State: AC+VfDzuEcFBO9oOA6q/kbeLW5/4/KLb/YJRgYg1xRIukaZBok3JykTq
 PsaP9xOVNHFF9MixMJou3twxQj9mwgwLdIbRAVsj2dBhZX/8oUuOW5ByfybceinYtK64rkqZQd1
 cQk7SDO1XrEEDwaSnU8vFSCyCtZc=
X-Received: by 2002:a2e:9647:0:b0:2ac:8283:b67d with SMTP id
 z7-20020a2e9647000000b002ac8283b67dmr14958ljh.25.1684940111725; 
 Wed, 24 May 2023 07:55:11 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ4KaLOvAwyyJniTGs6q5iRQHLc8hqRbyfWOgTndhNfWc3dgqVTMQcB3KYovMszdaTcg4hjSBFjsn7a6U3QabQE=
X-Received: by 2002:a2e:9647:0:b0:2ac:8283:b67d with SMTP id
 z7-20020a2e9647000000b002ac8283b67dmr14955ljh.25.1684940111312; Wed, 24 May
 2023 07:55:11 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 24 May 2023 07:55:10 -0700
MIME-Version: 1.0
In-Reply-To: <20230519141928.3imvxdn4r4rx3hqs@tomti.i.net-space.pl>
References: <20230503135019.101181-1-osteffen@redhat.com>
 <20230519141928.3imvxdn4r4rx3hqs@tomti.i.net-space.pl>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Wed, 24 May 2023 07:55:10 -0700
Message-ID: <CA+bRGFoe=vxy=niRQT=L15kxsdjyKw+AUEw03Sj6sFy7SK6ZOQ@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Add basic Boot Loader Interface support
To: Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 24 May 2023 14:55:21 -0000

Quoting Daniel Kiper (2023-05-19 16:19:28)
> On Wed, May 03, 2023 at 03:50:09PM +0200, Oliver Steffen wrote:
> > This is a step towards supporting unified kernel images (UKI) in Grub.
[...]
> Sadly there are still some problems with this patch set... :-(

Sorry about that...

> First of all please do rebase on latest master because there are some con=
flicts
> due to recently merged LoongArch support.
Done.
>
> Please add more missing static keywords to the GUID assignments in the pa=
tch #2, e.g.:
>   @@ -139,12 +139,12 @@ grub_cmd_lssal (struct grub_command *cmd __attrib=
ute__ ((unused)),
>      const grub_efi_system_table_t *st =3D grub_efi_system_table;
>      grub_efi_configuration_table_t *t =3D st->configuration_table;
>      unsigned int i;
>   -  grub_efi_packed_guid_t guid =3D GRUB_EFI_SAL_TABLE_GUID;
>   +  grub_guid_t guid =3D GRUB_EFI_SAL_TABLE_GUID;
Done.

> Please do s/cannot opening/cannot open/ in the patch #8.
Done.
>
> The build for arm-linux-gnueabihf target complains:
>   arm-linux-gnueabihf-gcc
>   kern/misc.c: In function =E2=80=98grub_vsnprintf_real=E2=80=99:
>   kern/misc.c:1063:28: error: cast to pointer from integer of different s=
ize [-Werror=3Dint-to-pointer-cast]
>           grub_guid_t *guid =3D (grub_guid_t *) curarg;
>
> I think s/(grub_guid_t *) curarg/(grub_guid_t *)(grub_addr_t) curarg/...
Done.

> I hope you checked "pG" format specifier prints GUIDs correctly.

Yeah. I changed it a bit. The endian conversion should stay on the
caller side, and not have it in the print function. We can't make
assumptions here.
This removes the R-B on the "grub-core: Make use of guid printf format
specifier" patch, sorry.

> And last but not least, sadly you broke documentation build...
>   grub.texi:3277: warning: node next `Environment' in menu `Commands' and=
 in sectioning `Modules' differ
>   grub.texi:3893: warning: unreferenced node `Modules'
>   grub.texi:3893: warning: node `Commands' is next for `Modules' in secti=
oning but not in menu
>   grub.texi:3893: warning: node `Environment' is prev for `Modules' in se=
ctioning but not in menu
>   grub.texi:3893: warning: node `Top' is up for `Modules' in sectioning b=
ut not in menu
>   grub.texi:69: node `Top' lacks menu item for `Modules' despite being it=
s Up target
>   grub.texi:3916: warning: node prev `Commands' in menu `Environment' and=
 in sectioning `Modules' differ
>
How do you build the documentation? I don't get any warnings or errors
somehow. But it is correct, the new section was not listed in the menu.
I changed it and hope it fixes it.

> Daniel
>

  Oliver


