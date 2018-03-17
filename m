Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ex9jY-0008Tw-1R
	for mharc-grub-devel@gnu.org; Sat, 17 Mar 2018 07:10:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45472)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <tj@iam.tj>)
	id 1ex9jU-0008Ta-5w
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:10:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tj@iam.tj>) id 1ex9jP-000103-7A
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:10:40 -0400
Received: from yes.iam.tj ([109.74.197.121]:36278 helo=iam.tj)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <tj@iam.tj>) id 1ex9jP-0000Kt-1R
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:10:35 -0400
Received: from [10.254.1.52] (jeeves.iam.tj [82.71.24.87])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by iam.tj (Postfix) with ESMTPSA id 04E5634182
	for <grub-devel@gnu.org>; Sat, 17 Mar 2018 11:10:08 +0000 (GMT)
Subject: Re: [PATCH 2/7] Cryptomount support key files
To: grub-devel@gnu.org
References: <20180314094504.6177-1-grub@jelmail.com>
	<20180314094504.6177-2-grub@jelmail.com>
From: TJ <grub-devel@iam.tj>
Message-ID: <f6d6a7bc-6b22-9dae-8211-aaf131890ae6@iam.tj>
Date: Sat, 17 Mar 2018 11:10:07 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180314094504.6177-2-grub@jelmail.com>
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
> @@ -949,6 +954,45 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, =
int argc, char **args)
>      hdr =3D NULL;
> =20
>    have_it =3D 0;
> +  key =3D NULL;
> +
> +  if (state[4].set) /* Key file; fails back to passphrase entry */
> +    {
> +      grub_file_t keyfile;
> +      int keyfile_offset;
> +      grub_size_t requested_keyfile_size;
> +
> +      requested_keyfile_size =3D state[6].set ? grub_strtoul(state[6].=
arg, 0, 0) : 0;
> +
> +      if (requested_keyfile_size > GRUB_CRYPTODISK_MAX_KEYFILE_SIZE)
> +        grub_printf (N_("Key file size exceeds maximum (%llu)\n"), \
> +	                     (unsigned long long) GRUB_CRYPTODISK_MAX_KEYFILE=
_SIZE);
> +      else
> +        {
> +          keyfile_offset =3D state[5].set ? grub_strtoul (state[5].arg=
, 0, 0) : 0;
> +          keyfile_size =3D requested_keyfile_size ? requested_keyfile_=
size : \
> +		                             GRUB_CRYPTODISK_MAX_KEYFILE_SIZE;
> +
> +          keyfile =3D grub_file_open (state[4].arg);
> +          if (!keyfile)
> +            grub_printf (N_("Unable to open key file %s\n"), state[4].=
arg);
> +          else if (grub_file_seek (keyfile, keyfile_offset) =3D=3D (gr=
ub_off_t)-1)
> +            grub_printf (N_("Unable to seek to offset %d in key file\n=
"), keyfile_offset);
> +          else
> +            {
> +              keyfile_size =3D grub_file_read (keyfile, keyfile_buffer=
, keyfile_size);
> +              if (keyfile_size =3D=3D (grub_size_t)-1)

grub_file_read() returns grub_ssize_t (signed). Is casting to
grub_size_t (unsigned) required or going to work as intended?

Is the only possible error -1? Underlying readwrite functions can return
error codes via grub_error() that are > 0: see include/grub/err.h

