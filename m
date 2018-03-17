Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ex9k3-0000Oz-S9
	for mharc-grub-devel@gnu.org; Sat, 17 Mar 2018 07:11:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45577)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <tj@iam.tj>)
	id 1ex9k1-0000N1-HU
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:11:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tj@iam.tj>) id 1ex9k0-000231-OR
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:11:13 -0400
Received: from yes.iam.tj ([109.74.197.121]:36288 helo=iam.tj)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <tj@iam.tj>) id 1ex9k0-000223-Hb
	for grub-devel@gnu.org; Sat, 17 Mar 2018 07:11:12 -0400
Received: from [10.254.1.52] (jeeves.iam.tj [82.71.24.87])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by iam.tj (Postfix) with ESMTPSA id A6AC334181;
	Sat, 17 Mar 2018 11:10:41 +0000 (GMT)
Subject: Re: [PATCH 3/7] cryptomount luks allow multiple passphrase attempts
To: The development of GNU GRUB <grub-devel@gnu.org>,
	John Lane <grub@jelmail.com>
Cc: John Lane <john@lane.uk.net>
References: <20180314094504.6177-1-grub@jelmail.com>
	<20180314094504.6177-3-grub@jelmail.com>
From: TJ <grub-devel@iam.tj>
Message-ID: <f11adf3d-6025-9b87-b766-5351cbe16554@iam.tj>
Date: Sat, 17 Mar 2018 11:10:41 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180314094504.6177-3-grub@jelmail.com>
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
X-List-Received-Date: Sat, 17 Mar 2018 11:11:14 -0000

On 14/03/18 09:45, John Lane wrote:
> --- a/grub-core/disk/luks.c
> +++ b/grub-core/disk/luks.c
> @@ -321,10 +321,10 @@ configure_ciphers (grub_disk_t disk, const char *=
check_uuid,
> =20
>  static grub_err_t
>  luks_recover_key (grub_disk_t source,
> -		  grub_cryptodisk_t dev,
> -		  grub_file_t hdr,
> -		  grub_uint8_t *keyfile_bytes,
> -		  grub_size_t keyfile_bytes_size)
> +                  grub_cryptodisk_t dev,
> +                  grub_file_t hdr,
> +                  grub_uint8_t *keyfile_bytes,
> +                  grub_size_t keyfile_bytes_size)

---8-<--- snip

Much of this patch is moving existing code around, could it be
refactored to avoid that so as to make the new code stand out?

