Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pIkhy-0005R6-I1
	for mharc-grub-devel@gnu.org; Fri, 20 Jan 2023 01:17:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1pIkhv-0005Qj-Ht
 for grub-devel@gnu.org; Fri, 20 Jan 2023 01:16:59 -0500
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1pIkht-0004HZ-2J
 for grub-devel@gnu.org; Fri, 20 Jan 2023 01:16:59 -0500
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 30K6Fmca011601;
 Fri, 20 Jan 2023 00:15:50 -0600
Message-ID: <4d0389040c526c59b2816e693256e1149b3ff3d9.camel@kernel.crashing.org>
Subject: Re: [PATCH v2 0/8] serial: Add MMIO & SPCR support
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Date: Fri, 20 Jan 2023 17:15:48 +1100
In-Reply-To: <20230119173114.ce5gawpicifbhalo@tomti.i.net-space.pl>
References: <20221223014759.2112747-1-benh@kernel.crashing.org>
 <20230112125156.luappm6gjfjdyfy3@tomti.i.net-space.pl>
 <20230119173114.ce5gawpicifbhalo@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4-0ubuntu1 
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 20 Jan 2023 06:16:59 -0000

On Thu, 2023-01-19 at 18:31 +0100, Daniel Kiper wrote:
>=20
> Sadly your patch set broke various builds including x86-ieee1275 one. I h=
ad
> to do some tweaks to make it work again. You can find most important ones
> below. Please double check I have not messed up something.

Oh, sorry about that. I didn't know there even was such a thing as x86-
ieee1275. Is there an easy way to run / test all those builds ? A
script or service somewhere ?

> Daniel
>=20
> diff --git a/grub-core/term/ieee1275/serial.c b/grub-core/term/ieee1275/s=
erial.c
> index afbe8dcda..0e4cac4c4 100644
> --- a/grub-core/term/ieee1275/serial.c
> +++ b/grub-core/term/ieee1275/serial.c
> @@ -228,7 +228,7 @@ add_port (struct ofserial_hash_ent *ent)
> =C2=A0=C2=A0=C2=A0=C2=A0 return NULL;
> =C2=A0
> =C2=A0=C2=A0 FOR_SERIAL_PORTS (port)
> -=C2=A0=C2=A0=C2=A0 if (port->ent =3D=3D ent)
> +=C2=A0=C2=A0=C2=A0 if (port->elem =3D=3D ent)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return port;

Right.

> =C2=A0=C2=A0 port =3D grub_zalloc (sizeof (*port));
> @@ -252,7 +252,7 @@ add_port (struct ofserial_hash_ent *ent)
> =C2=A0=C2=A0 return port;
> =C2=A0}
> =C2=A0
> -const struct grub_serial_port *
> +struct grub_serial_port *
> =C2=A0grub_ofserial_add_port (const char *path)
> =C2=A0{
> =C2=A0=C2=A0 struct ofserial_hash_ent *ent;
> diff --git a/grub-core/term/ns8250-spcr.c b/grub-core/term/ns8250-spcr.c
> index 01533d969..d101bffb5 100644
> --- a/grub-core/term/ns8250-spcr.c
> +++ b/grub-core/term/ns8250-spcr.c
> @@ -16,6 +16,8 @@
> =C2=A0 *=C2=A0 along with GRUB.=C2=A0 If not, see <http://www.gnu.org/lic=
enses/>.
> =C2=A0 */
> =C2=A0
> +#if !defined(GRUB_MACHINE_IEEE1275) && !defined(GRUB_MACHINE_QEMU)
> +
> =C2=A0#include <grub/serial.h>
> =C2=A0#include <grub/ns8250.h>
> =C2=A0#include <grub/types.h>
> @@ -82,3 +84,5 @@ grub_ns8250_spcr_init (void)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return NULL;
> =C2=A0=C2=A0=C2=A0=C2=A0 };
> =C2=A0}

This is the rule for ACPI ? Or is something else problematic ? No
particular objection here, just wondering.

> +
> +#endif
> diff --git a/grub-core/term/serial.c b/grub-core/term/serial.c
> index 81abd570c..c65ffc63c 100644
> --- a/grub-core/term/serial.c
> +++ b/grub-core/term/serial.c
> @@ -209,6 +209,8 @@ grub_serial_find (const char *name)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (port !=3D NULL)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return port;
> =C2=A0=C2=A0=C2=A0=C2=A0 }
> +
> +#if (defined(__i386__) || defined(__x86_64__)) && !defined(GRUB_MACHINE_=
IEEE1275) && !defined(GRUB_MACHINE_QEMU)

Ok.

> =C2=A0=C2=A0 if (grub_strcmp (name, "auto") =3D=3D 0)
> =C2=A0=C2=A0=C2=A0=C2=A0 {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Look for an SPCR if any. If not, =
default to com0. */
> @@ -220,6 +222,7 @@ grub_serial_find (const char *name)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return port;
> =C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0#endif
> +#endif
> =C2=A0
> =C2=A0#ifdef GRUB_MACHINE_IEEE1275
> =C2=A0=C2=A0 if (grub_strncmp (name, "ieee1275/", sizeof ("ieee1275/") - =
1) =3D=3D 0)
> diff --git a/include/grub/ieee1275/console.h b/include/grub/ieee1275/cons=
ole.h
> index bdd98fe06..a8094d381 100644
> --- a/include/grub/ieee1275/console.h
> +++ b/include/grub/ieee1275/console.h
> @@ -28,7 +28,7 @@ void grub_console_init_lately (void);
> =C2=A0/* Finish the console system.=C2=A0 */
> =C2=A0void grub_console_fini (void);
> =C2=A0
> -const char *
> +struct grub_serial_port *
> =C2=A0grub_ofserial_add_port (const char *name);
>=20
Yeah, I didn't try building ieee1275, my fault. Sorry about that. Your
changes seem fine to me.

Cheers,
Ben.

