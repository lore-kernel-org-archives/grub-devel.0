Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kLniU-0007GX-6G
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2020 09:24:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59328)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mikey@neuling.org>) id 1kLi2a-0007AC-PF
 for grub-devel@gnu.org; Fri, 25 Sep 2020 03:21:13 -0400
Received: from bilbo.ozlabs.org ([2401:3900:2:1::2]:38099 helo=ozlabs.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mikey@neuling.org>) id 1kLi2X-0002gz-7j
 for grub-devel@gnu.org; Fri, 25 Sep 2020 03:21:12 -0400
Received: from neuling.org (localhost [127.0.0.1])
 by ozlabs.org (Postfix) with ESMTP id 4ByNcT0vQZz9sS8
 for <grub-devel@gnu.org>; Fri, 25 Sep 2020 17:20:56 +1000 (AEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=neuling.org;
 s=201811; t=1601018457;
 bh=DrrPri4rbmszarL5OOcH0GXEo+5kTlq4UVj8v6T78BQ=;
 h=Subject:From:To:Date:In-Reply-To:References:From;
 b=Z6arVmvLegS9Cm9WR7WNhoh5ZMLEaJwBWbz2faLpkYdUfv9RZCu1/mEE7b669i7Jl
 YNs62IIcu0oJNScOLMLQ0qMWHe7Q2LlrUqZTts1Am/lq5GtsMr5LBnEz7jIlX+Zepl
 /dLfXs0pNCqJZtHVtPLKWxdZAWbepp2FSr6uObxq8YZiLnNo4orlBvpTiXMcrijjBu
 g6/TWo4dX5Ch2UcdlarXjx+EfQ/l7NS8Bp85+HTg5lO7+NAwLZ+tQjE/o2ohW+lVa3
 u//O3GhlYor6kwZHQa0DanHci1rKSbGvzaSbpnzSVTnC4Yyc5hgLcCd1JmBe02cScP
 TFukVSTr1GS+Q==
Received: by neuling.org (Postfix, from userid 1000)
 id C0A862C07A5; Fri, 25 Sep 2020 17:20:56 +1000 (AEST)
Message-ID: <df4103a944304f9be6e88054f96e395ba38aca22.camel@neuling.org>
Subject: Re: [RFC] ieee1275: Avoiding many unnecessary open/close
From: Michael Neuling <mikey@neuling.org>
To: Diego Domingos <diegodo@linux.vnet.ibm.com>, grub-devel@gnu.org
Date: Fri, 25 Sep 2020 17:20:56 +1000
In-Reply-To: <d96a9f91e68155c2510d29c5efa944b5 () linux ! vnet ! ibm ! com>
References: <d96a9f91e68155c2510d29c5efa944b5 () linux ! vnet ! ibm ! com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.36.5 (3.36.5-1.fc32) 
MIME-Version: 1.0
Received-SPF: pass client-ip=2401:3900:2:1::2; envelope-from=mikey@neuling.org;
 helo=ozlabs.org
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 25 Sep 2020 09:24:45 -0400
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
X-List-Received-Date: Fri, 25 Sep 2020 07:21:13 -0000

Diego,

This is awesome. I was digging into this a while back and found a similar
problem but never got a patch.

Testing your patch on my POWER8 phyp machine here gives at least an order o=
f
magnitude speed up in boot time.

Regards,
Mikey


On Thu, 2020-09-24 at 17:11 +0000, diegodo wrote:
> Hi,
>=20
> we are facing some performance issues with ieee1275 platform (ppc64le
> architecture to be more specific) and I would like to suggest a couple of
> changes to try to avoid them.
>=20
> Sometimes the system can take more than 10 minutes to boot (in fact, it c=
an
> takes more than 30 and 40 minutes in some cases). From my investigations,=
 I
> noticied the following points:
>=20
> 1. Some types of storage devices (NVMe, Fibre Channel, ...) can have a lo=
ng
> time for shutdown notification. Our investigation here showed us this shu=
tdown
> increase with the size of the storage. For example, 6.4TB NVMe can takes
> something like 7 seconds just to issue a shutdown notification.
>=20
> 2. The grub calls a lot for OPEN/READ/CLOSE for each device. I ran some t=
ests
> with just one disk (NVMe 6.4TB) and found that, even with one disk, grub =
call
> the OPEN/CLOSE functions more than 60 times. Considering the opening time=
 of
> the device something like 1.5 seconds, we have almost 9 minutes just open=
ing
> and closing the disk.
>=20
> I did some changes in the code and the time during the boot dropped
> drastically - from 492s to only 15s.
>=20
> The idea is to handle the _actual close_ while _opening_ the disk. So, du=
ring
> the _grub_ofdisk_open_ function, we check if the requested disk is the sa=
me as
> the already opened and close the previous one if we are dealing with a
> different disk. Yet, I removed the OPEN/CLOSE calls inside the
> _grub_ofdisk_get_block_size_ function and let it just checking for the bl=
ock
> size.
>=20
> What are your suggestions? Is there a better way to handle this? I really
> appreciate your help here.
>=20
> Thanks
>=20
>=20
> ---
>  grub-core/disk/ieee1275/ofdisk.c | 63 +++++++++++++++++---------------
>  1 file changed, 34 insertions(+), 29 deletions(-)
>=20
> diff --git a/grub-core/disk/ieee1275/ofdisk.c b/grub-
> core/disk/ieee1275/ofdisk.c
> index d887d4b..d0ee4ae 100644
> --- a/grub-core/disk/ieee1275/ofdisk.c
> +++ b/grub-core/disk/ieee1275/ofdisk.c
> @@ -44,7 +44,7 @@ struct ofdisk_hash_ent
>  };
>=20
>  static grub_err_t
> -grub_ofdisk_get_block_size (const char *device, grub_uint32_t *block_siz=
e,
> +grub_ofdisk_get_block_size (grub_uint32_t *block_size,
>                             struct ofdisk_hash_ent *op);
>=20
>  #define OFDISK_HASH_SZ 8
> @@ -461,6 +461,7 @@ grub_ofdisk_open (const char *name, grub_disk_t disk)
>    grub_ssize_t actual;
>    grub_uint32_t block_size =3D 0;
>    grub_err_t err;
> +  struct ofdisk_hash_ent *op;
>=20
>    if (grub_strncmp (name, "ieee1275/", sizeof ("ieee1275/") - 1) !=3D 0)
>        return grub_error (GRUB_ERR_UNKNOWN_DEVICE,
> @@ -471,6 +472,34 @@ grub_ofdisk_open (const char *name, grub_disk_t disk=
)
>=20
>    grub_dprintf ("disk", "Opening `%s'.\n", devpath);
>=20
> +  op =3D ofdisk_hash_find (devpath);
> +  if (!op)
> +    op =3D ofdisk_hash_add (devpath, NULL);
> +  if (!op)
> +    {
> +      grub_free (devpath);
> +      return grub_errno;
> +    }
> +
> + /* Check if the call to open is the same to the last disk already opene=
d */
> +  if (last_devpath && !grub_strcmp(op->open_path,last_devpath))
> +  {
> +      goto finish;
> +  }
> +
> + /* If not, we need to close the previous disk and open the new one */
> +  else {
> +    if (last_ihandle){
> +        grub_ieee1275_close (last_ihandle);
> +    }
> +    last_ihandle =3D 0;
> +    last_devpath =3D NULL;
> +
> +    grub_ieee1275_open (op->open_path, &last_ihandle);
> +    if (! last_ihandle)
> +      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
> +  }
> +
>    if (grub_ieee1275_finddevice (devpath, &dev))
>      {
>        grub_free (devpath);
> @@ -491,25 +520,18 @@ grub_ofdisk_open (const char *name, grub_disk_t dis=
k)
> return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "not a block device");
>      }
>=20
> +
> +  finish:
>    /* XXX: There is no property to read the number of blocks.  There
>       should be a property `#blocks', but it is not there.  Perhaps it
>       is possible to use seek for this.  */
>    disk->total_sectors =3D GRUB_DISK_SIZE_UNKNOWN;
>=20
>    {
> -    struct ofdisk_hash_ent *op;
> -    op =3D ofdisk_hash_find (devpath);
> -    if (!op)
> -      op =3D ofdisk_hash_add (devpath, NULL);
> -    if (!op)
> -      {
> -        grub_free (devpath);
> -        return grub_errno;
> -      }
>      disk->id =3D (unsigned long) op;
>      disk->data =3D op->open_path;
>=20
> -    err =3D grub_ofdisk_get_block_size (devpath, &block_size, op);
> +    err =3D grub_ofdisk_get_block_size (&block_size, op);
>      if (err)
>        {
>          grub_free (devpath);
> @@ -532,13 +554,6 @@ grub_ofdisk_open (const char *name, grub_disk_t disk=
)
>  static void
>  grub_ofdisk_close (grub_disk_t disk)
>  {
> -  if (disk->data =3D=3D last_devpath)
> -    {
> -      if (last_ihandle)
> -       grub_ieee1275_close (last_ihandle);
> -      last_ihandle =3D 0;
> -      last_devpath =3D NULL;
> -    }
>    disk->data =3D 0;
>  }
>=20
> @@ -685,7 +700,7 @@ grub_ofdisk_init (void)
>  }
>=20
>  static grub_err_t
> -grub_ofdisk_get_block_size (const char *device, grub_uint32_t *block_siz=
e,
> +grub_ofdisk_get_block_size (grub_uint32_t *block_size,
>                             struct ofdisk_hash_ent *op)
>  {
>    struct size_args_ieee1275
> @@ -698,16 +713,6 @@ grub_ofdisk_get_block_size (const char *device,
> grub_uint32_t *block_size,
>        grub_ieee1275_cell_t size2;
>      } args_ieee1275;
>=20
> -  if (last_ihandle)
> -    grub_ieee1275_close (last_ihandle);
> -
> -  last_ihandle =3D 0;
> -  last_devpath =3D NULL;
> -
> -  grub_ieee1275_open (device, &last_ihandle);
> -  if (! last_ihandle)
> -    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
> -
>    *block_size =3D 0;
>=20
>    if (op->block_size_fails >=3D 2)
> --
> 2.21.3


