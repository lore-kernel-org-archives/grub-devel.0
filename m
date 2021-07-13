Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m3ObL-00075W-87
	for mharc-grub-devel@gnu.org; Tue, 13 Jul 2021 16:01:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34070)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffm@suse.com>) id 1m3Ml1-0003wH-A9
 for grub-devel@gnu.org; Tue, 13 Jul 2021 14:03:47 -0400
Received: from smtp-out1.suse.de ([195.135.220.28]:42928)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeffm@suse.com>) id 1m3Mkz-0005Y0-B7
 for grub-devel@gnu.org; Tue, 13 Jul 2021 14:03:46 -0400
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id B3FC622965;
 Tue, 13 Jul 2021 18:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1626199421; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=MTmA9x9QMtWUdzJI3pXb7ReuQR+o5bSsyZ7yOdy+g7A=;
 b=nSrSc9XrN43oS8xvgFUdQ24TZxlxeoeAF7/qlsNlv0FfR1RJOOFkIpXT6Slo+14rBtgYmy
 BTHAiQfPL21gLapm9MBz6Txzr5u8EukkS+KOPA0AQ8GcaNFOpKYm5F/vIJitOKQ4XqmE+r
 tCQxGI9VnLTQ0v8FvBYJrDOnfmZTmoY=
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap2.suse-dmz.suse.de (Postfix) with ESMTPS id 0A58413B03;
 Tue, 13 Jul 2021 18:03:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap2.suse-dmz.suse.de with ESMTPSA id ZaE1N3zV7WBCXQAAMHmgww
 (envelope-from <jeffm@suse.com>); Tue, 13 Jul 2021 18:03:40 +0000
To: Daniel Kiper <daniel.kiper@oracle.com>, Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org, Michael Chang <mchang@suse.com>,
 Mike Gilbert <floppym@gentoo.org>
References: <20210708155558.26466-1-pvorel@suse.cz>
 <20210708155558.26466-3-pvorel@suse.cz>
 <20210713174825.psrixhsnnoii3ybk@tomti.i.net-space.pl>
From: Jeff Mahoney <jeffm@suse.com>
Subject: Re: [PATCH 2/2] grub2: use stat instead of udevadm for partition
 lookup
Message-ID: <79ce3257-5267-6ac4-0a8c-a32221fceb91@suse.com>
Date: Tue, 13 Jul 2021 14:03:39 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <20210713174825.psrixhsnnoii3ybk@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="giLRhRvYS8MiU3cJisF3WejbLPqdCXYBa"
Received-SPF: pass client-ip=195.135.220.28; envelope-from=jeffm@suse.com;
 helo=smtp-out1.suse.de
X-Spam_score_int: -47
X-Spam_score: -4.8
X-Spam_bar: ----
X-Spam_report: (-4.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.368,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 13 Jul 2021 16:01:53 -0400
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
X-List-Received-Date: Tue, 13 Jul 2021 18:03:47 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--giLRhRvYS8MiU3cJisF3WejbLPqdCXYBa
Content-Type: multipart/mixed; boundary="4skR9Rgr30xX7k5TmcV2Toov3iiMx9wtc";
 protected-headers="v1"
From: Jeff Mahoney <jeffm@suse.com>
To: Daniel Kiper <daniel.kiper@oracle.com>, Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org, Michael Chang <mchang@suse.com>,
 Mike Gilbert <floppym@gentoo.org>
Message-ID: <79ce3257-5267-6ac4-0a8c-a32221fceb91@suse.com>
Subject: Re: [PATCH 2/2] grub2: use stat instead of udevadm for partition
 lookup
References: <20210708155558.26466-1-pvorel@suse.cz>
 <20210708155558.26466-3-pvorel@suse.cz>
 <20210713174825.psrixhsnnoii3ybk@tomti.i.net-space.pl>
In-Reply-To: <20210713174825.psrixhsnnoii3ybk@tomti.i.net-space.pl>

--4skR9Rgr30xX7k5TmcV2Toov3iiMx9wtc
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

On 7/13/21 1:48 PM, Daniel Kiper wrote:
> On Thu, Jul 08, 2021 at 05:55:58PM +0200, Petr Vorel wrote:
>> From: Jeff Mahoney <jeffm@suse.com>
>>
>> sysfs_partition_path calls udevadm to resolve the sysfs path for
>> a block device. That can be accomplished by stating the device node
>> and using the major/minor to follow the symlinks in /sys/dev/block/.
>>
>> This cuts the execution time of grub2-mkconfig from 10s to 2s on
>> my system.
>>
>> Signed-off-by: Jeff Mahoney <jeffm@suse.com>
>> [ pvorel: include grub/osdep/major.h ]
>> Signed-off-by: Petr Vorel <pvorel@suse.cz>
>> ---
>>  grub-core/osdep/linux/hostdisk.c | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/grub-core/osdep/linux/hostdisk.c b/grub-core/osdep/linux/=
hostdisk.c
>> index da62f924e..43dc4b0ba 100644
>> --- a/grub-core/osdep/linux/hostdisk.c
>> +++ b/grub-core/osdep/linux/hostdisk.c
>> @@ -31,6 +31,7 @@
>>  #include <grub/misc.h>
>>  #include <grub/i18n.h>
>>  #include <grub/list.h>
>> +#include <grub/osdep/major.h>
>>
>>  #include <stdio.h>
>>  #include <stdlib.h>
>> @@ -105,6 +106,13 @@ sysfs_partition_path (const char *dev, const char=
 *entry)
>>    char *buf =3D NULL;
>>    size_t len =3D 0;
>>    char *path =3D NULL;
>> +  struct stat st;
>> +  int ret;
>> +
>> +  ret =3D stat(dev, &st);
>=20
> Missing space between "stat" and "(".
>=20
>> +  if (ret =3D=3D 0 && S_ISBLK(st.st_mode))
>=20
> Same for S_ISBLK...
>=20
>> +    return xasprintf ("/sys/dev/block/%u:%u/%s",
>> +		      major (st.st_rdev), minor (st.st_rdev), entry);
>>
>>    argv[0] =3D "udevadm";
>>    argv[1] =3D "info";
>=20
> Do we really need udevadm fallback mechanism? If something went wrong
> here for us I do not expect it will work for udevadm either.

I suspect not.  'udevadm info --query path --name <dev>' does
essentially the same thing but with many more steps and the cost
starting an external program for every block device.  I left it in with
the assumption that it was probably there for a reason and perhaps
udevadm on early udev systems did something more special than just doing
stat + sysfs path building.  I didn't spend any time on validating that
assumption.

-Jeff

--=20
Jeff Mahoney
Director, SUSE Labs Data & Performance


--4skR9Rgr30xX7k5TmcV2Toov3iiMx9wtc--

--giLRhRvYS8MiU3cJisF3WejbLPqdCXYBa
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEE8wzgbmZ74SnKPwtDHntLYyF55bIFAmDt1XsFAwAAAAAACgkQHntLYyF55bLs
1xAArqPWLcmUFb2GmSkMIzxF7c5Ch8+yd32woO581XJg3lw94qdoFwB1NS89h3SHkf/pNm7TOGuQ
Ui91Y+fMrJ0Jxk/bEapUuiEKyGD9xA1FCyj+leRrCqR8ZxEdEu2UlvgWah/jc9p3DncBLo+PUnFT
tuYMR2ZexO23xtx9aEgvO3t8oNd0lu4xt8L9TJ80x7ATWBejrVpO/xhni7dYxXp1J0kQxfLU+uDb
glJYihlIYoYLNfQ7eSBrX58/6Y/zHhNfS6SpqmykhJZBPfsrGcysWFPw0n10VeX5b+YZN+g0xxRA
tRYMHSFZRyg/1ag39pg6r2emIPaW1lgH0XLE5AMQ1N8Kl7HfPf8wU0lp0TwRuOt4LfrsjnL9qj78
SOvFVJsivlEWG41bvtVR6RkqVy3R9yNEkabdpRiD1rNeD0gM/DblvEGKuMUTrH323QS42g3yumed
A/zsadpMYGes/XRHNiucVd4sYyv+LjCnh6q4a8ehKnjS7bAEYStQdl8s/Q+xrULbHbyaP+4Ii6wf
Oa19bMkqeDXBa/XKh90EhEzPSWa5RTumjezBwsiA7/Duo0SAD9TdCmdN8FJZkMFa0humufkQF5vX
s9P4FLA8Z3GlloI9U2r6DGn71Suu7SyF/oPQ2dW8rmRV8foKnlda3UqxX3TIYF5pBTod3YsrGhm6
fZg=
=/Jyp
-----END PGP SIGNATURE-----

--giLRhRvYS8MiU3cJisF3WejbLPqdCXYBa--

