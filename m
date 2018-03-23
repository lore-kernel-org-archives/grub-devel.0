Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ezDJd-0005Hz-ND
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 23:24:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1ezDJY-0005HU-NB
	for grub-devel@gnu.org; Thu, 22 Mar 2018 23:24:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1ezDJX-0001AB-Ps
	for grub-devel@gnu.org; Thu, 22 Mar 2018 23:24:24 -0400
Received: from mail-pl0-x241.google.com ([2607:f8b0:400e:c01::241]:33729)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1ezDJX-000192-Gg
	for grub-devel@gnu.org; Thu, 22 Mar 2018 23:24:23 -0400
Received: by mail-pl0-x241.google.com with SMTP id c11-v6so6671617plo.0
	for <grub-devel@gnu.org>; Thu, 22 Mar 2018 20:24:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to;
	bh=faXMzFRZaj8lmPGvMZZPl9K0Ju8Sxh4DVPrUxiRlwF0=;
	b=KP/UmhklCD0krh5NxoPmuMrDKLKWIksh+urOW0g3Qh/JCehBuc3JQl1q2BK206izQq
	Z+tCcBmWFE9LGSIPLa7W++qckaJ0rHeCqMd2g1JIBQxP6GS8yeS0O9SZ8Af3olE54cr7
	4PZVHQf81l4cGIQ7YN8E22cvG21Lmftqx8w25kfaa5A59d95dYeqPcEyoXSF9xa1Mx6P
	45LA7KkRS9GdmkwersrVNTYtubg9mRKchI+ffSFrixIhfNwDjrFDI7NUA/G7TCjuiRF4
	lzzK2hMTsxS8fbz91jqzzJwBJsYncmm50MTYVsukCwrfrSFKzb3V19IBUjNr/jtWSlJt
	I+sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=faXMzFRZaj8lmPGvMZZPl9K0Ju8Sxh4DVPrUxiRlwF0=;
	b=K6hgx6m8smPsZ8Q7H9ShaRr4sZav0o2OGMmIgDE9s2fgV5eTgEFcRwzv7YwhVl0Ywv
	79ZNRVGn7KAYc4KZmKfTMjKa+eG/xs0UX+rUc+3n/pajeSTAsKq0pP11wwwtLOPdLMby
	2isVG3fFl5I0MY3DAL5IE8KOr81xWavPTYcTRqdyHrIys42FrobIzVRaZv1J12ME4HZg
	Maq69vFPnqfRvzqmI7XjpMCRaPR1ACl2d3mLXu4wh4jgqrU/zPbgYSPGoriNERA5UM4b
	GkhsBN6D0sFPQT3M1H1yKC86b4lOyrKH0olD4TCx139VT3ebDj1jYHfQ/Q6ffuxOvosk
	PyjQ==
X-Gm-Message-State: AElRT7E8eJ5BoostSNtyolC8Dsix9DdjFqDxqbOFwYV0uT0HCTimaqqW
	ZbMrTA1KQ84yRpd8XcgI1qDJhw==
X-Google-Smtp-Source: AG47ELtW3mZFkLy2aoK1hPHzBbQc/3HNvf/eMbWN2alODqOf2FHHylD0lC5eQu++hO61WMUzDqTWHA==
X-Received: by 2002:a17:902:9308:: with SMTP id
	bc8-v6mr23737786plb.189.1521775462040; 
	Thu, 22 Mar 2018 20:24:22 -0700 (PDT)
Received: from ?IPv6:2601:602:9c01:e86a:2ec2:3a19:cd81:76ab?
	([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	g67sm13335353pgc.60.2018.03.22.20.24.19
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Mar 2018 20:24:19 -0700 (PDT)
Subject: Re: [GRUB PARTUUID PATCH V6 3/4] Add PARTUUID detection support to
	grub-probe
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <cover.1521398887.git.nvinson234@gmail.com>
	<ab074447c01db4fefa0cab2361b0c53a9aeb3a78.1521398887.git.nvinson234@gmail.com>
	<20180322135120.GD7226@router-fw-old.local.net-space.pl>
From: Nick Vinson <nvinson234@gmail.com>
Message-ID: <3eb2794b-c7f9-a300-3659-9fa14489d4bd@gmail.com>
Date: Thu, 22 Mar 2018 20:24:13 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180322135120.GD7226@router-fw-old.local.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="FvGmpunztpG91Bjrg6uPaCOt3k0JbAGKV"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::241
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Mar 2018 03:24:26 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--FvGmpunztpG91Bjrg6uPaCOt3k0JbAGKV
Content-Type: multipart/mixed; boundary="sqPO2mnbH47ffsDgrZamZH2q9sfVYYZvB";
 protected-headers="v1"
From: Nick Vinson <nvinson234@gmail.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Message-ID: <3eb2794b-c7f9-a300-3659-9fa14489d4bd@gmail.com>
Subject: Re: [GRUB PARTUUID PATCH V6 3/4] Add PARTUUID detection support to
 grub-probe
References: <cover.1521398887.git.nvinson234@gmail.com>
 <ab074447c01db4fefa0cab2361b0c53a9aeb3a78.1521398887.git.nvinson234@gmail.com>
 <20180322135120.GD7226@router-fw-old.local.net-space.pl>
In-Reply-To: <20180322135120.GD7226@router-fw-old.local.net-space.pl>

--sqPO2mnbH47ffsDgrZamZH2q9sfVYYZvB
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

On 03/22/2018 06:51 AM, Daniel Kiper wrote:
> On Sun, Mar 18, 2018 at 12:06:02PM -0700, Nicholas Vinson wrote:
>> Add PARTUUID detection support grub-probe for MBR and GPT partition
>> schemes.
>>
>> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
>> ---
>>  util/grub-probe.c | 51 ++++++++++++++++++++++++++++++++++++++++++++++=
+++++
>>  1 file changed, 51 insertions(+)
>>
>> diff --git a/util/grub-probe.c b/util/grub-probe.c
>> index 21cb80fbe..0ae73c591 100644
>> --- a/util/grub-probe.c
>> +++ b/util/grub-probe.c
>> @@ -28,6 +28,7 @@
>>  #include <grub/partition.h>
>>  #include <grub/msdos_partition.h>
>>  #include <grub/gpt_partition.h>
>> +#include <grub/i386/pc/boot.h>
>>  #include <grub/emu/hostdisk.h>
>>  #include <grub/emu/getroot.h>
>>  #include <grub/term.h>
>> @@ -62,6 +63,7 @@ enum {
>>    PRINT_DRIVE,
>>    PRINT_DEVICE,
>>    PRINT_PARTMAP,
>> +  PRINT_PARTUUID,
>>    PRINT_ABSTRACTION,
>>    PRINT_CRYPTODISK_UUID,
>>    PRINT_HINT_STR,
>> @@ -85,6 +87,7 @@ static const char *targets[] =3D
>>      [PRINT_DRIVE]              =3D "drive",
>>      [PRINT_DEVICE]             =3D "device",
>>      [PRINT_PARTMAP]            =3D "partmap",
>> +    [PRINT_PARTUUID]           =3D "partuuid",
>>      [PRINT_ABSTRACTION]        =3D "abstraction",
>>      [PRINT_CRYPTODISK_UUID]    =3D "cryptodisk_uuid",
>>      [PRINT_HINT_STR]           =3D "hints_string",
>> @@ -181,6 +184,48 @@ probe_partmap (grub_disk_t disk, char delim)
>>      }
>>  }
>>
>> +static void
>> +probe_partuuid (grub_disk_t disk, char delim)
>> +{
>=20
> Define p here:
>   grub_partition_t p =3D disk->partition;

done.

>=20
>> +  /*
>> +   * Nested partitions not supported for now.
>> +   * Non-nested partitions must have disk->partition->parent =3D=3D N=
ULL
>> +   */
>> +  if (disk->partition && disk->partition->parent =3D=3D NULL)
>> +    {
>> +      if (strcmp(disk->partition->partmap->name, "msdos") =3D=3D 0)
>> +	{
>> +	    /*
>> +	     * The partition GUID for MSDOS is the partition number (startin=
g
>> +	     * with 1) prepended with the NT disk signature.
>> +	     */
>> +            grub_uint32_t nt_disk_sig;
>=20
> Somthing is wrong with formating here and there. Please fix this.

fixed.  I forgot to tell vim not to expand tab characters.

>=20
>> +	    grub_partition_t p =3D disk->partition;
>=20
> Drop this...
>=20

dropped.

>> +	    disk->partition =3D p->parent;
>> +
>> +	    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,=

>> +				sizeof(nt_disk_sig), &nt_disk_sig) =3D=3D 0)
>> +
>> +		grub_printf ("%08x-%02x",
>> +			     grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
>> +	    disk->partition =3D p;
>=20
> ...and above line...
>=20

done.

>> +	}
>> +      else if (strcmp(disk->partition->partmap->name, "gpt") =3D=3D 0=
)
>> +	{
>> +	  grub_partition_t p =3D disk->partition;
>> +	  struct grub_gpt_partentry gptdata;
>> +
>> +	  disk->partition =3D p->parent;
>> +
>> +	  if (grub_disk_read (disk, p->offset, p->index,
>> +			      sizeof(gptdata), &gptdata) =3D=3D 0)
>> +	    print_gpt_guid(gptdata.guid);
>> +
>> +	  disk->partition =3D p;
>=20
> ...and above line...

done.

>=20
>> +	}
>=20
> ...and add this here:
>     disk->partition =3D p;

added.

Thanks,
Nicholas Vinson

>=20
> Daniel
>=20


--sqPO2mnbH47ffsDgrZamZH2q9sfVYYZvB--

--FvGmpunztpG91Bjrg6uPaCOt3k0JbAGKV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE18QFYzlwGKI8bhHQAGpoeGzkaOIFAlq0c10ACgkQAGpoeGzk
aOLgwQ//Tt/ESixo+QBh1J/y5vAF/zjBpbcPUo6XwR/lnIXOe0nUzrc0eC+wlY5p
Yx/IcMUY7GcEndG6sT4ghdpm5adYp1ivjmp9vvUwup1u9BWV1OlWy5QRmrBIbv/E
p4IyvIDOpg0Z//QCY6hiqXI37hDeFop5zc5hm8D3dkGqn5dfGaYEiy/GaOtf5mSY
U+6+GPWwTqzeuCoGzJ8qgDRVTm/z7Ai0KAtBrNgpljGbO1+jHPGNVL6qa6AeTGqa
MNmX1B6oLb9xgsFiIBSB4uMyel1PRmgKYqFZWD2VOkKDD+nD4UF1ysBcfWBpXINw
QUlStCf2Ka/eWR23IoCY6PWKDXsOUqOLcodPXTR9SBRcqTXn9jOdPXaBFgw/qY6E
2ZabkN1iav3m3+Ll95qGNCjxSrP/eXLCvkhJLVL3GYZ+auzyaI+KgfloltzKxLmA
SZE7ihGQWodix0sJqFDQnQ+kqyNjskwTst9igMpZoV7rFFNxCLZyVWpSIYSp30Ru
kRtp92TkRqbmVUTUbZmGLfZbzPyyb95jvF6uS3K3DChpv9Akl5oVSnVaWKw9oWH1
zZW303KwJ8CHIAFBdsma2FoV+9vTmQl6HFCofm9ZNTkGJ5RV37OmGLLtRbE9uJYr
pN6CM//n3pfMZs8qsYYjAoTyMgzahVETpb3mkow3uhBcQ7mvDM8=
=lTKy
-----END PGP SIGNATURE-----

--FvGmpunztpG91Bjrg6uPaCOt3k0JbAGKV--

