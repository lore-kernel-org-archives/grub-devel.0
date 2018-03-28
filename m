Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f12jb-0000fS-0w
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 00:30:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37960)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f12jZ-0000fH-CM
	for grub-devel@gnu.org; Wed, 28 Mar 2018 00:30:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f12jY-0007x2-6i
	for grub-devel@gnu.org; Wed, 28 Mar 2018 00:30:49 -0400
Received: from mail-pl0-x22d.google.com ([2607:f8b0:400e:c01::22d]:43913)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f12jX-0007wh-UD
	for grub-devel@gnu.org; Wed, 28 Mar 2018 00:30:48 -0400
Received: by mail-pl0-x22d.google.com with SMTP id f3-v6so75887plr.10
	for <grub-devel@gnu.org>; Tue, 27 Mar 2018 21:30:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to;
	bh=J2nEXJ5pm6476tiX0sRJxc8zaJLqluUh5qbNxY6WRqU=;
	b=BLRLshMEuzP4p1HB90Ct+oQrwQ6FIAhViZ9nqEYLSWkpfxQ4aIWP/Vsa0ZIdQ/Ws9p
	f6+f2dh4ZBJ5V6MRG4HkCA5V71axMtoZ+IuEXBuyet1W2ieGobwU35aIvoXyhiNPuxfT
	kyMYCoR/RFeUrSfxmPu1V8/FYuEUzLCyJjMrXatJGonKad9JlkFA33758H69i9p5KO3t
	DX9EGgBPXLI3r2vVd/EVMas2840WiJ3V6J0Md7K3RkzvsFHWkHVFP9Aot5lPMASUbsA3
	LT3Fsx+DzFnoOg7GhLdT2KREU7OlgDA5hpUmN2WvSOoJc+lJGPm8nQzrun8y7DWVnuix
	xq+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=J2nEXJ5pm6476tiX0sRJxc8zaJLqluUh5qbNxY6WRqU=;
	b=cKF9x5jEc3NcC17SttevmX2YZ1HPnaMUQrG22wqZfQkwd+8DYJjSP2NyUZ+eKfxXgy
	N3MhCs+ADfFbSXjzwXQCkZjX9DSk/2m3jx0zvnhGlGtRAfT/s/Dan0hYAIrI1tiq2pLX
	e80kqWmJzO/8zr6IN83jqstb7/3qIGs9nbZU1lDmwQb+26mvXAWrjXdTaUjZZb5TNhrs
	H62E9kb/7/FTxBgWh6DySNcPh4TfPBH++Sn25j1Xoy2Xj5t5FU1D7Dz415ocp0Zl9qqL
	2eszDAyRyod5QYxOXFXaIuF+Jod6fLPqjoUCQBdBJ/9rGo39eUWHxrpCtChAo5Qaw8l2
	MyjA==
X-Gm-Message-State: AElRT7HJNzbDXddRuJtQ/5N/pIAIdQCmTR4gfrpkSuT0Ei5woITjAOC5
	iqCt+35jkEIFotEZMTNpx+bYiA==
X-Google-Smtp-Source: AIpwx4/xRxxcOGP3oHm4MZOCacmKR3mGXZ24zrvdN2xfGZ2BXylUhcMHKdO4QGtMUqMr1ePqc6QPkQ==
X-Received: by 2002:a17:902:8689:: with SMTP id
	g9-v6mr2096636plo.247.1522211445993; 
	Tue, 27 Mar 2018 21:30:45 -0700 (PDT)
Received: from ?IPv6:2601:602:9c01:e86a:2ec2:3a19:cd81:76ab?
	([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	i127sm5192918pgc.12.2018.03.27.21.30.38
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 27 Mar 2018 21:30:44 -0700 (PDT)
Subject: Re: [GRUB PARTUUID PATCH V7 3/4] Add PARTUUID detection support to
	grub-probe
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <cover.1522128915.git.nvinson234@gmail.com>
	<c089177a9bf39e201c11b820e62e2a5269ad5d63.1522128915.git.nvinson234@gmail.com>
	<20180327205259.GA25654@router-fw-old.local.net-space.pl>
From: Nick Vinson <nvinson234@gmail.com>
Message-ID: <cdd71b86-69dc-6ab0-f462-67136a8d0066@gmail.com>
Date: Tue, 27 Mar 2018 21:30:10 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180327205259.GA25654@router-fw-old.local.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="6nzg9uSPx9s9kqP0OLI4SBkKnQPZ9z3IK"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::22d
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
X-List-Received-Date: Wed, 28 Mar 2018 04:30:50 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--6nzg9uSPx9s9kqP0OLI4SBkKnQPZ9z3IK
Content-Type: multipart/mixed; boundary="ZgR86bwSIONZKCdpRciA8Hv507iLLFJK5";
 protected-headers="v1"
From: Nick Vinson <nvinson234@gmail.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Message-ID: <cdd71b86-69dc-6ab0-f462-67136a8d0066@gmail.com>
Subject: Re: [GRUB PARTUUID PATCH V7 3/4] Add PARTUUID detection support to
 grub-probe
References: <cover.1522128915.git.nvinson234@gmail.com>
 <c089177a9bf39e201c11b820e62e2a5269ad5d63.1522128915.git.nvinson234@gmail.com>
 <20180327205259.GA25654@router-fw-old.local.net-space.pl>
In-Reply-To: <20180327205259.GA25654@router-fw-old.local.net-space.pl>

--ZgR86bwSIONZKCdpRciA8Hv507iLLFJK5
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

On 03/27/2018 01:52 PM, Daniel Kiper wrote:
> On Mon, Mar 26, 2018 at 11:07:58PM -0700, Nicholas Vinson wrote:
>> Add PARTUUID detection support grub-probe for MBR and GPT partition
>> schemes.
>>
>> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
>> ---
>>  util/grub-probe.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++=
++
>>  1 file changed, 48 insertions(+)
>>
>> diff --git a/util/grub-probe.c b/util/grub-probe.c
>> index 21cb80fbe..48ef1e2ec 100644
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
>> @@ -181,6 +184,45 @@ probe_partmap (grub_disk_t disk, char delim)
>>      }
>>  }
>>
>> +static void
>> +probe_partuuid (grub_disk_t disk, char delim)
>> +{
>> +  grub_partition_t p =3D disk->partition;
>=20
> Lack of empty line.

added an empty line.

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
>> +	    grub_uint32_t nt_disk_sig;
>> +	    disk->partition =3D p->parent;
>> +
>> +	    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,=

>> +				sizeof(nt_disk_sig), &nt_disk_sig) =3D=3D 0)
>> +
>=20
> Redundant empty line.

removed the empty line.
>=20
>> +		grub_printf ("%08x-%02x",
>> +			     grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
>> +	}
>> +      else if (strcmp(disk->partition->partmap->name, "gpt") =3D=3D 0=
)
>> +	{
>> +	  struct grub_gpt_partentry gptdata;
>> +
>> +	  disk->partition =3D p->parent;
>> +
>> +	  if (grub_disk_read (disk, p->offset, p->index,
>> +			      sizeof(gptdata), &gptdata) =3D=3D 0)
>> +	    print_gpt_guid(gptdata.guid);
>> +	}
>=20
> Why "disk->partition =3D p;" is not here?
> Because compiler complains if it is here?
>=20

I misread my own diff and thought you had asked for me to put it below
instead of here.  Either location works, so it's not too critical where
it's put.

> Anyway, if I know the reason for above I can fix
> earlier ntipicks myself before commiting this patch.>
> Well, "disk->partition =3D p->parent;" can be before
> "if (strcmp(disk->partition->partmap->name, "msdos") =3D=3D 0)".
> Am I right?
>=20

Yes, but it'll require some changes to the checks to make such a change
work.  For example, "disk->partition->partmap->name" would have to be
changed to "p->partmap->name"

I'll send a second email with an updated patch for this commit.  If you
would like me to regenerate the entire patch set, please let me know.

Thanks,
Nicholas Vinson

>> +    }
>> +  disk->partition =3D p;
>> +}
>> +
>=20
> Daniel
>=20


--ZgR86bwSIONZKCdpRciA8Hv507iLLFJK5--

--6nzg9uSPx9s9kqP0OLI4SBkKnQPZ9z3IK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE18QFYzlwGKI8bhHQAGpoeGzkaOIFAlq7Gl0ACgkQAGpoeGzk
aOJ3HRAArRLCVGVx18c/TZKu0Zl1gP9G8/eEB0t+mgEaOUA5HExVeJdRlrgrOt4p
1KMxXDYhvfB2zooYOPjfia9LjcVwDDMLVCHxetjFXVVr4Pdzjjigpb4+6d8pWKVZ
D4xI2hwEF6bUa4sZl3XX1fuwhgi4YFEXxjUVIlpUVuqRsMOl/lRC0hbFourimTD6
8+34hdCiidSpPzKllOl+qQ/arP/HwmGPwtZG8szAsIMqFfC98oA3xmnHdGm67Kde
K3nI5asC0YPNPvgdRiKx5vbbmm6TmzcAKRYIhNf5R1r/i7KYXHVf/YDKIwKzFNj5
THDg5qOmcVAnBhk0YFqg/QLq2TPAxOht1FmGE7TzdgCe+1OfQA0P8AfsaRbo18tk
3gmEF3aKghLTSzW8RK72lvKwZRMs45Tq8S6hgRr3y8JGVmDuxPE9HJo5dlN/v1RP
uERPHcnWWsWbBK6Ty7wItSd2gTWfKmaEf9SQyi+mis+pReWAqHAQ1f3F1Fvf0cW0
kqqBga6Y6g8CXUGV55hZmDDhDf3yRdaBXjUo64V5lnhPyKQnzxWTV2k8M65VOZaz
EM5OQ9+3XvWt3SfWkyzC6fKvxsT6DsHgNt55MicbQ55TtN4JT/U9QqJT5sX/McOw
uQ8gDKXFVIvrfcdPl6KJqKPjDO6ED5+okrX1bLgL3R1Zqf1PoMU=
=3XTG
-----END PGP SIGNATURE-----

--6nzg9uSPx9s9kqP0OLI4SBkKnQPZ9z3IK--

