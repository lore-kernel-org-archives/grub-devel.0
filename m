Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mugiA-0002Vr-4u
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2021 15:05:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57796)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mugi8-0002SB-6m
 for grub-devel@gnu.org; Tue, 07 Dec 2021 15:05:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:52017)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mugi2-0007w3-Eb
 for grub-devel@gnu.org; Tue, 07 Dec 2021 15:05:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1638907505;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=pVEPxO+3WiCV+s697YqMwzV+QmO++1ShpWA8mNWsnrM=;
 b=bU2C6DXPRQV/wVMuU+iylX+1F5JVeBs3POwFkAwqPcLVkizp5FJeleBj9VBEJkY+2L5q4F
 1pcnIPYjAPCI5URC3x5Olw0B/sRn7mgZm8TpxDe0CTmhIykT3BqdOKsrUGJbQUmQuCuXjY
 HGOyIunnfBp1MfRqMVzgk4ePW3QDI+U=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-521-yG8_OGy8O1eEY_OkYmeKAQ-1; Tue, 07 Dec 2021 15:05:02 -0500
X-MC-Unique: yG8_OGy8O1eEY_OkYmeKAQ-1
Received: by mail-qv1-f69.google.com with SMTP id
 e14-20020a0562140d8e00b003bace92a1feso872361qve.5
 for <grub-devel@gnu.org>; Tue, 07 Dec 2021 12:05:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=u8w48/hiRJc1V7Il2R6QI+LG/iXFFeQvIFgwxrIamC4=;
 b=S0Mp2otWs8LfI4RsNk3G1F2YLU5v1wfOcGCkIBXlkZJtdx18oyEUWPeTgJZ4mzPMlJ
 ZSfwIjA3ifdNYNyryRVjXdim4GsJ4oXKFiBAT1cSBjkS64GGDhdR0adVSvV77/5DNgKf
 +ufwHCQt3oGNYrxC3Hu93vAQcPbcQ34Mo0v4HJbLy5t3BEeDx2FduiUcN7e7i8AkBmCF
 wYUVecLUi7xpmJXuuS64IWtPiHnM6gq8NaULzbbcgRx5GVJW0st1a+VFtyf4qRbVW8Oc
 9qkHNHxepTqod2gBawYCCm6/Kjn51ImTZJsqGAPJpWsjqbkiqidsJIYJ09w46r69N3x0
 +FWg==
X-Gm-Message-State: AOAM5333St7M1Pud3CGJQ8ySHXCG/taIYV+9VPjaHIX41VqE3y7GrM4m
 2M03nh4HZN+jsj6fNI5iGFKaRwZ+J5McUf5WU3sU3Mv5NN8RP+sG5m1uU0Yu1DnXwr1WXlSxEf4
 LgDfQ+53/tKo=
X-Received: by 2002:ae9:ebc8:: with SMTP id b191mr1648449qkg.705.1638907501369; 
 Tue, 07 Dec 2021 12:05:01 -0800 (PST)
X-Google-Smtp-Source: ABdhPJxvL9Dho2cOIyVXH6EfJR28WTksU/UEwOLy7NtULQHdpSLpyDfsf2qHG5HhSnYLySny0zmVpA==
X-Received: by 2002:ae9:ebc8:: with SMTP id b191mr1648339qkg.705.1638907500560; 
 Tue, 07 Dec 2021 12:05:00 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id o10sm532389qtx.33.2021.12.07.12.04.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 07 Dec 2021 12:05:00 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Nicholas Vinson <nvinson234@gmail.com>, grub-devel@gnu.org
Subject: Re: [PATCH] Add Fedora location of DejaVu SANS font
In-Reply-To: <e55e1f7b-59dd-c510-ef10-ebd20a6ccb60@gmail.com>
References: <20211206222542.20068-1-rharwood@redhat.com>
 <e55e1f7b-59dd-c510-ef10-ebd20a6ccb60@gmail.com>
Date: Tue, 07 Dec 2021 15:04:57 -0500
Message-ID: <jlgk0ggqiza.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.619,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 07 Dec 2021 20:05:12 -0000

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Nicholas Vinson <nvinson234@gmail.com> writes:

> Wouldn't it be better to modify configure.ac so the location could be=20
> passed in instead of having one-off patches for alternate locations?=20
> Something like --with-dejavu-font=3D/usr/share/fonts/dejavu-sans-fonts?

That would mean that anyone using grub2 that wants the dejavu fonts will
have to figure out that the option exists and pass it to the
buildscripts.  That's a pretty bad user experience for anyone building
their own grub.

I get that maintaining a list of where everyone has put their fonts is
somewhat obnoxious, but in the absence of a standard way of doing it,
I'm not sure there's anything better.  The only other alternative I
could think of was running find in /usr/share/fonts, which struck me as
fraught.

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmGvvmkUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEI4FQ/9G23g23NGmT0PCc13Skan9eXwt3qZ
s6aa0vBCb7C0WCZ7LYPHMSwWAcimrfQe/o3H/9oMSHhX0qYEjGMwV/RyfMR1uCBS
rTHNvn/uCPqx9gwvHNARJWpnPJAoIdE+9qRPmnrWbFlwoN8wA/rOSbhSrxo/YGVM
Kpbd2Aes14y8tIr2qRouSC/suaZZSmU3eFcKKgAXFo+mgCZ8vpiOog1CZBXPIZ4w
R2/Mr1hxV32BiWtbFjtmgP8CbJ1Agk6G/7G99VAITBk8+N1ZNfbw6LviQkf42XEJ
SZ26NBfuip6B3OsROxHncb/xKy/jV0Py51yt0SS2g5DObwLtBSP+4xdj7il82QOV
stYyAvnG8Eq25XGzG01urDMLHLpc4JsTWyfFHB8YbNifgo/k76eNjwrLioRsBKa4
pEryfTCt75kTprw3PZWqsQ2Fdcz5UPTeus86UqBQ7plr1np1suFYWGSvDGZO2qWB
F+kYkH4mOmLzBdp+IG6c27DyYTzLoAMOQf4Gdqd8KHod5b7xgJp4s+4fKWR97P7H
EGvKbYuZda3H4buCa0VFALPkobBz0gCrpbzBLD00O+Z4ejY72JTtpc6XnhWj3s8j
xG+IQONZAeMN3ksrdZcL8BqDr8PK9WdX2uo7xENgI1tRRLQrJCUlvbj+tynj89LW
B2RwvcdQho1MsQk=
=hi4I
-----END PGP SIGNATURE-----
--=-=-=--


