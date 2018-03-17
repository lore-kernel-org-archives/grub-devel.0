Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ex9jY-0008UN-MC
	for mharc-grub-devel@gnu.org; Sat, 17 Mar 2018 07:10:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45471)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <tj@iam.tj>)
	id 1ex9jU-0008TZ-5v
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:10:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tj@iam.tj>) id 1ex9jS-00015b-BG
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:10:40 -0400
Received: from yes.iam.tj ([109.74.197.121]:36280 helo=iam.tj)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <tj@iam.tj>) id 1ex9jS-0000Wn-4j
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:10:38 -0400
Received: from [10.254.1.52] (jeeves.iam.tj [82.71.24.87])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by iam.tj (Postfix) with ESMTPSA id D810734181
	for <grub-devel@gnu.org>; Sat, 17 Mar 2018 11:09:45 +0000 (GMT)
Subject: Re: [PATCH 1/7] Cryptomount support LUKS detached header
To: grub-devel@gnu.org
References: <20180314094504.6177-1-grub@jelmail.com>
From: TJ <grub-devel@iam.tj>
Message-ID: <24d5afec-f946-3bfc-85ce-2ae139a1acf5@iam.tj>
Date: Sat, 17 Mar 2018 11:09:44 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180314094504.6177-1-grub@jelmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 109.74.197.121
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
X-List-Received-Date: Sat, 17 Mar 2018 11:10:41 -0000

On 14/03/18 09:44, John Lane wrote:
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -880,7 +882,7 @@ grub_cryptodisk_cheat_mount (const char *sourcedev,=
 const char *cheat)
> =20
>    FOR_CRYPTODISK_DEVS (cr)
>    {
> -    dev =3D cr->scan (source, search_uuid, check_boot);
> +    dev =3D cr->scan (source, search_uuid, check_boot,0);

Minor nit; "boot,0" > "boot, 0"

> @@ -934,6 +936,18 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, =
int argc, char **args)
>    if (argc < 1 && !state[1].set && !state[2].set)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
> =20
> +  if (state[3].set) /* LUKS detached header */
> +    {
> +      if (state[0].set) /* Cannot use UUID lookup with detached header=
 */

Should there be specific warning for the user here, at least for #ifdef
GRUB_UTIL

> --- a/grub-core/disk/luks.c
> +++ b/grub-core/disk/luks.c
> @@ -391,13 +415,18 @@ luks_recover_key (grub_disk_t source,
>  	  return grub_crypto_gcry_error (gcry_err);
>  	}
> =20
> +      sector =3D grub_be_to_cpu32 (header.keyblock[i].keyMaterialOffse=
t);
>        length =3D (keysize * grub_be_to_cpu32 (header.keyblock[i].strip=
es));
> =20
>        /* Read and decrypt the key material from the disk.  */
> -      err =3D grub_disk_read (source,
> -			    grub_be_to_cpu32 (header.keyblock
> -					      [i].keyMaterialOffset), 0,
> -			    length, split_key);
> +      if (hdr)
> +        {
> +	  grub_file_seek (hdr, sector * 512);

Shouldn't 512 be GRUB_DISK_SECTOR_SIZE ?

