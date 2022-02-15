Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nJxYC-0003ka-OW
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2022 08:07:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53864)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nJxYB-0003gW-Au
 for grub-devel@gnu.org; Tue, 15 Feb 2022 08:07:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:58687)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nJxY9-0002dl-1m
 for grub-devel@gnu.org; Tue, 15 Feb 2022 08:07:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1644930440;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=esX0qeOyjU1aubbRNZrzrSIQAM+4ONgH9UQeTx34loc=;
 b=N8lclZwyq/mv7PQ5jKFEiUL21e3drW1nk9c0V9XAzVroDK2plW45rMZGluTBwD5YKYVnjD
 PfK0OUri85MpjYFpeP+KDXMCHaWDVsVdvK1knl3CGWZlKn4znVkqN8STRrcUXa2ubKPHJ2
 jMFcqn+02D5B5RuwrdOF8ZrIdG1CQqE=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-605-J52Li12KO0KKO3x1v7Dgfg-1; Tue, 15 Feb 2022 08:07:19 -0500
X-MC-Unique: J52Li12KO0KKO3x1v7Dgfg-1
Received: by mail-wr1-f69.google.com with SMTP id
 g11-20020adfa48b000000b001e57dfb3c38so4575987wrb.2
 for <grub-devel@gnu.org>; Tue, 15 Feb 2022 05:07:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to;
 bh=esX0qeOyjU1aubbRNZrzrSIQAM+4ONgH9UQeTx34loc=;
 b=JXvP3NB9WHzKTx4E6ZABEHzXJh7pTihQ/VkbBcH3N7epAaHGrwAyseQ3TMGy3h+QRJ
 bLDyn7FmkjgRZix03GXg2aTNoPUre3ljIwKHe9+e5BvmPCkxcsS17nv+x9i9PQ4LllCr
 viuKcleGNoaBxIjCswjs65o9+srquyvdFVXg8jt0eJXA9ggt/uJ5J3eUccIkFqOr7/8P
 KoBGU8Klbo4oMK6Y/tsbSjehJMeeCfM2Z6de9yE7uKarhpqGZnzL2AmeqBqqqiSwogRz
 OvSqrWDfM3j6HlG3YevBgrWTgnmQbluPkv/A9P4WKkUTIO3VF8KyfTJz0x+BUS7ccDgL
 Cz1Q==
X-Gm-Message-State: AOAM5302BAjS8ho8oioZgmwB0cRX0fHvytON5fT46OJ3fd5CKCZuL3/b
 MfDvFtSzQ+jIlUHDicHFF71hDC1rCiW2gU3bGYuQBG9CTQfSVvOhxAGBB7zoEYZgAwg3dX7xOiQ
 R9EJBiI7fuyMsaCJ7dauulIqCx89WIQUFHBIz6hSkUN83iIHRxgazDVz85tni4FA=
X-Received: by 2002:a05:6000:2ac:: with SMTP id
 l12mr3229043wry.639.1644930437571; 
 Tue, 15 Feb 2022 05:07:17 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzHvr+SOSmCUBrQ1w4CNK/YUGcRySdvud0ft6RNNgDgwjCVs9LKxP81o31xvjo8LgEIexE/BQ==
X-Received: by 2002:a05:6000:2ac:: with SMTP id
 l12mr3229032wry.639.1644930437392; 
 Tue, 15 Feb 2022 05:07:17 -0800 (PST)
Received: from [192.168.1.29] (lfbn-gre-1-180-51.w90-112.abo.wanadoo.fr.
 [90.112.144.51])
 by smtp.gmail.com with ESMTPSA id u15sm33383901wrn.48.2022.02.15.05.07.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Feb 2022 05:07:16 -0800 (PST)
Message-ID: <194bed6a-c47a-a428-6db5-9dae31761d87@redhat.com>
Date: Tue, 15 Feb 2022 14:07:15 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH v2 2/2] lsefi: fixed memory leaks
Content-Language: fr-FR
To: grub-devel@gnu.org
References: <20220214132539.37754-1-rmetrich@redhat.com>
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
In-Reply-To: <20220214132539.37754-1-rmetrich@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------jSs6x2bqYwsT6JlaEZHw0vvu"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.083,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 15 Feb 2022 13:07:23 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------jSs6x2bqYwsT6JlaEZHw0vvu
Content-Type: multipart/mixed; boundary="------------brVPsaZNeX0BQYUyqYt2f54c";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=c3=a9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Message-ID: <194bed6a-c47a-a428-6db5-9dae31761d87@redhat.com>
Subject: Re: [PATCH v2 2/2] lsefi: fixed memory leaks
References: <20220214132539.37754-1-rmetrich@redhat.com>
In-Reply-To: <20220214132539.37754-1-rmetrich@redhat.com>

--------------brVPsaZNeX0BQYUyqYt2f54c
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

UGxlYXNlIGlnbm9yZSwgZGVwcmVjYXRlZCBieSAiZWZpOiBuZXcgJ2Nvbm5lY3RlZmknIGNv
bW1hbmQiICh2MykuDQoNClNvcnJ5IGZvciB0aGUgbWVzcy4NCg0KTGUgMi8xNC8yMiDDoCAx
NDoyNSwgUmVuYXVkIE3DqXRyaWNoIGEgw6ljcml0wqA6DQo+IFNpZ25lZC1vZmYtYnk6IFJl
bmF1ZCBNw6l0cmljaCA8cm1ldHJpY2hAcmVkaGF0LmNvbT4NCj4gLS0tDQo+ICAgZ3J1Yi1j
b3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jIHwgNCArKysrDQo+ICAgMSBmaWxlIGNoYW5nZWQs
IDQgaW5zZXJ0aW9ucygrKQ0KPg0KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2VmaS9sc2VmaS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jDQo+IGluZGV4
IDdhY2JhM2IzOS4uZjBiOTIwMWYxIDEwMDY0NA0KPiAtLS0gYS9ncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2xzZWZpLmMNCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5j
DQo+IEBAIC0xODYsOCArMTg2LDEyIEBAIGdydWJfY21kX2xzZWZpIChncnViX2NvbW1hbmRf
dCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLA0KPiAgIAkJCSAodW5zaWduZWQpIHBy
b3RvY29sc1tqXS0+ZGF0YTRbN10pOw0KPiAgIAl9DQo+ICAgDQo+ICsgICAgICBpZiAocHJv
dG9jb2xzKQ0KPiArCWdydWJfZWZpX2ZyZWVfcG9vbCAocHJvdG9jb2xzKTsNCj4gICAgICAg
fQ0KPiAgIA0KPiArICBncnViX2ZyZWUgKGhhbmRsZXMpOw0KPiArDQo+ICAgICByZXR1cm4g
MDsNCj4gICB9DQo+ICAgDQo=

--------------brVPsaZNeX0BQYUyqYt2f54c--

--------------jSs6x2bqYwsT6JlaEZHw0vvu
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAmILpYMFAwAAAAAACgkQXRKQlPtuQybB
Kg/+K3ISPwaQlBkaztfHwAPseEAPNDocexdFZcwSTvdXwfVKd8WwN6C9liM1klrAzL5MqwDe6o5i
YZrs9EXfn4+C3UmofIBEXzmmpRn5VQA+51TJZ2MzQ7rrmFgjUAAoyhRpAlv39lJQL+gXO8q5ETCo
gOHdz+8+jMAiFtW9s1ENoFWYugr1McU5Gi/xV/hZtjqGSb5kdb55Un9lAZCme7FmndzcAobAZx4O
HNkyU2uAclXUNW0zROBbxC6ZX1fYy19S9wuJfiQW0fzZhl0SxrGbnYGvmnmr6O2IbmBbgvTZ96PN
tgjxGe21E/FfeXjO43M1mO62gF+9HujE+DH7C47RtWAf07ZLZ45hRunU4KOIfSSDkz2eS1F7IIsO
KEeQzADJtGtsX5FLDB8+nia8PAQ121pAT5IB/2n+TXdrjq25H2KoRiKmm1VVXZigKWCfNGa3yipG
3AXWQVjeZxV67rWdLqzyU9aUcKLVZwzEbJMGNP+Lj/YuNTZHykrg4MXrxTgAb8oV4o1eRKM2CCzf
MJ4kYvMYsFuDbtqO5qjN5KiqexSuXI1Iv/1P35up5VuqJDqbOwVhM6GSkzySVxKaPxf+YHgGq+aV
M0CoWiFI00+tMRLzx0H5qWkmLTXzuFHPAQuOQGrOqlnjrIdCrnTbk9lCGhTjRpoFcRzG4i/VEiGQ
Wy8=
=cucV
-----END PGP SIGNATURE-----

--------------jSs6x2bqYwsT6JlaEZHw0vvu--


