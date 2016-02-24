Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYgls-0002Dz-0L
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2016 16:14:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54369)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1aYglp-0002Df-Eo
	for grub-devel@gnu.org; Wed, 24 Feb 2016 16:14:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1aYgln-0007Wi-Ps
	for grub-devel@gnu.org; Wed, 24 Feb 2016 16:14:53 -0500
Received: from mail-yw0-x22d.google.com ([2607:f8b0:4002:c05::22d]:36140)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1aYgln-0007Wd-JP
	for grub-devel@gnu.org; Wed, 24 Feb 2016 16:14:51 -0500
Received: by mail-yw0-x22d.google.com with SMTP id e63so26386097ywc.3
	for <grub-devel@gnu.org>; Wed, 24 Feb 2016 13:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=9zPClpPRbS1QMTASHMVq8hO4PlAYpgTlNA5no3jOjZI=;
	b=ie0UXejEisczKOdlmgcxtHIDlRKTXxj1oTZvGGc7i8TUXacHCK0BFzP162AMULLvAM
	N6G/hDUDO84O+T+CuMbyiIM8pWxOSlN7JBNcaU9Or2GKCpgl5e2TGFB7B6Zfs5FfUdTm
	rG8KG/5HJQt3iB43W/VljuaQQfq3HF7//ThUo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=9zPClpPRbS1QMTASHMVq8hO4PlAYpgTlNA5no3jOjZI=;
	b=kfq8BWOIC5Dw6uKSE3OMaqdk1tKGKdZAfyh4SyKX0YWqrKyXH6J4xRoDthY6M5Lozp
	f3qwxE8fqB9U/5mau5LNab3NOx/DCadU1OfSITD9l/06cACIyYGqggHx98R75B0Cw8la
	NQVJg3ynYexLlh0dtZECpSKb2kq7nJ+ckMa2of+PUewqGO+DGL9SACEzbG8cTKuO9Q86
	19Q/w0rjBxJnjstITbm0cXAG+0VFKtAA21h0izssXQdqvrGayGzwih8Rws2JguVAm3ih
	g0BUxztVT8OqZTmztrJwrWGjA4u5/dCxZCKWLBi8oPV79GJr1jo77Cr5AteL0bhfvfRF
	dsOQ==
X-Gm-Message-State: AG10YOSZ0D9ljzM02wK/+WmG64XsFBWbuxiuTCLb70171vBScIK/Uot7YxfUyE8zIS9viZeGv+xxRlLbYTuIbkkO
MIME-Version: 1.0
X-Received: by 10.13.253.198 with SMTP id n189mr23500578ywf.46.1456348491079; 
	Wed, 24 Feb 2016 13:14:51 -0800 (PST)
Received: by 10.13.198.71 with HTTP; Wed, 24 Feb 2016 13:14:51 -0800 (PST)
In-Reply-To: <1456341096-13497-1-git-send-email-jbacik@fb.com>
References: <1456341096-13497-1-git-send-email-jbacik@fb.com>
Date: Wed, 24 Feb 2016 21:14:51 +0000
Message-ID: <CALrw=nEY_cyDb185dZQJc9KbT7p-Yge5JzhNt+fm4YQWiaxK2w@mail.gmail.com>
Subject: Re: [PATCH] tcp: add mss option support
From: Ignat Korchagin <ignat@cloudflare.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c06c22c7b14d1052c8a8e12
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::22d
Cc: kernel-team@fb.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Feb 2016 21:14:55 -0000

--94eb2c06c22c7b14d1052c8a8e12
Content-Type: text/plain; charset=UTF-8

+1 For the MSS option

I've actually submitted similar patch a while ago
http://lists.gnu.org/archive/html/grub-devel/2015-10/msg00120.html

Didn't have time to finish it at first, but then decided to back off until
window scaling gets merged to follow generic way of declaring TCP options.
But this is a must-have as it greatly improves netboot over http.

The one thing is missing from the above patch is that we are announcing our
MSS but ignore peer's MSS and send them TCP packets close to L2 MTU. There
may be the case when the peer might be a low-memory device with 1500 bytes
MTU on the NIC, but 600 byte buffer in its software/firmware, so we might
overflow it. You may adapt code from my patch for this if you like.



On Wed, Feb 24, 2016 at 7:11 PM, Josef Bacik <jbacik@fb.com> wrote:

> We were continuing to see transfer rates drop between datacenters that
> would
> result in timeouts, so I added the mss option and suddenly we went from
> ~200
> kb/s to ~100mb/s.  So seems like I probably should have started there
> rather
> than all these other options but whatever, now things are super awesome.
>
> Signed-off-by: Josef Bacik <jbacik@fb.com>
> ---
>  grub-core/net/tcp.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c
> index 6902c10..2d1706e 100644
> --- a/grub-core/net/tcp.c
> +++ b/grub-core/net/tcp.c
> @@ -111,6 +111,7 @@ struct tcphdr
>
>  enum
>    {
> +    TCP_MSS_OPT = 2,
>      TCP_SCALE_OPT = 3,
>      TCP_TIMESTAMP_OPT = 8,
>    };
> @@ -134,6 +135,12 @@ struct tcp_timestamp_opt
>    grub_uint32_t tsecr;
>  } GRUB_PACKED;
>
> +struct tcp_mss_opt
> +{
> +  struct tcp_opt_hdr opt;
> +  grub_uint16_t mss;
> +} GRUB_PACKED;
> +
>  struct tcp_pseudohdr
>  {
>    grub_uint32_t src;
> @@ -620,6 +627,7 @@ grub_net_tcp_open (char *server,
>    struct tcphdr *tcph;
>    struct tcp_scale_opt *scale;
>    struct tcp_timestamp_opt *timestamp;
> +  struct tcp_mss_opt *mss;
>    int i;
>    grub_uint8_t *nbd;
>    grub_net_link_level_address_t ll_target_addr;
> @@ -659,7 +667,7 @@ grub_net_tcp_open (char *server,
>    socket->hook_data = hook_data;
>
>    headersize = ALIGN_UP (sizeof (*tcph) + sizeof (*scale) +
> -                        sizeof (*timestamp), 4);
> +                        sizeof (*timestamp) + sizeof (*mss), 4);
>    nb = grub_netbuff_alloc (headersize + 128);
>    if (!nb)
>      {
> @@ -718,6 +726,11 @@ grub_net_tcp_open (char *server,
>    timestamp->tsval = grub_cpu_to_be32 (grub_get_time_ms ());
>    timestamp->tsecr = 0;
>
> +  mss = (struct tcp_mss_opt *)(timestamp + 1);
> +  mss->opt.kind = TCP_MSS_OPT;
> +  mss->opt.length = sizeof (struct tcp_mss_opt);
> +  mss->mss = grub_cpu_to_be16 (inf->card->mtu - 128 - sizeof (*tcph));
> +
>    tcph->checksum = grub_net_ip_transport_checksum (nb, GRUB_NET_IP_TCP,
>                                                    &socket->inf->address,
>                                                    &socket->out_nla);
> --
> 2.5.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c06c22c7b14d1052c8a8e12
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">+1 For the MSS option<div><br></div><div>I&#39;ve actually=
 submitted similar patch a while ago</div><div><a href=3D"http://lists.gnu.=
org/archive/html/grub-devel/2015-10/msg00120.html">http://lists.gnu.org/arc=
hive/html/grub-devel/2015-10/msg00120.html</a><br></div><div><br></div><div=
>Didn&#39;t have time to finish it at first, but then decided to back off u=
ntil window scaling gets merged to follow generic way of declaring TCP opti=
ons. But this is a must-have as it greatly improves netboot over http.</div=
><div><br></div><div>The one thing is missing from the above patch is that =
we are announcing our MSS but ignore peer&#39;s MSS and send them TCP packe=
ts close to L2 MTU. There may be the case when the peer might be a low-memo=
ry device with 1500 bytes MTU on the NIC, but 600 byte buffer in its softwa=
re/firmware, so we might overflow it. You may adapt code from my patch for =
this if you like.</div><div><br></div><div>=C2=A0<br></div></div><div class=
=3D"gmail_extra"><br><div class=3D"gmail_quote">On Wed, Feb 24, 2016 at 7:1=
1 PM, Josef Bacik <span dir=3D"ltr">&lt;<a href=3D"mailto:jbacik@fb.com" ta=
rget=3D"_blank">jbacik@fb.com</a>&gt;</span> wrote:<br><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">We were continuing to see transfer rates drop between datacenter=
s that would<br>
result in timeouts, so I added the mss option and suddenly we went from ~20=
0<br>
kb/s to ~100mb/s.=C2=A0 So seems like I probably should have started there =
rather<br>
than all these other options but whatever, now things are super awesome.<br=
>
<br>
Signed-off-by: Josef Bacik &lt;<a href=3D"mailto:jbacik@fb.com">jbacik@fb.c=
om</a>&gt;<br>
---<br>
=C2=A0grub-core/net/tcp.c | 15 ++++++++++++++-<br>
=C2=A01 file changed, 14 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c<br>
index 6902c10..2d1706e 100644<br>
--- a/grub-core/net/tcp.c<br>
+++ b/grub-core/net/tcp.c<br>
@@ -111,6 +111,7 @@ struct tcphdr<br>
<br>
=C2=A0enum<br>
=C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 TCP_MSS_OPT =3D 2,<br>
=C2=A0 =C2=A0 =C2=A0TCP_SCALE_OPT =3D 3,<br>
=C2=A0 =C2=A0 =C2=A0TCP_TIMESTAMP_OPT =3D 8,<br>
=C2=A0 =C2=A0};<br>
@@ -134,6 +135,12 @@ struct tcp_timestamp_opt<br>
=C2=A0 =C2=A0grub_uint32_t tsecr;<br>
=C2=A0} GRUB_PACKED;<br>
<br>
+struct tcp_mss_opt<br>
+{<br>
+=C2=A0 struct tcp_opt_hdr opt;<br>
+=C2=A0 grub_uint16_t mss;<br>
+} GRUB_PACKED;<br>
+<br>
=C2=A0struct tcp_pseudohdr<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_uint32_t src;<br>
@@ -620,6 +627,7 @@ grub_net_tcp_open (char *server,<br>
=C2=A0 =C2=A0struct tcphdr *tcph;<br>
=C2=A0 =C2=A0struct tcp_scale_opt *scale;<br>
=C2=A0 =C2=A0struct tcp_timestamp_opt *timestamp;<br>
+=C2=A0 struct tcp_mss_opt *mss;<br>
=C2=A0 =C2=A0int i;<br>
=C2=A0 =C2=A0grub_uint8_t *nbd;<br>
=C2=A0 =C2=A0grub_net_link_level_address_t ll_target_addr;<br>
@@ -659,7 +667,7 @@ grub_net_tcp_open (char *server,<br>
=C2=A0 =C2=A0socket-&gt;hook_data =3D hook_data;<br>
<br>
=C2=A0 =C2=A0headersize =3D ALIGN_UP (sizeof (*tcph) + sizeof (*scale) +<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 sizeof (*timestamp), 4);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 sizeof (*timestamp) + sizeof (*mss), 4);<br>
=C2=A0 =C2=A0nb =3D grub_netbuff_alloc (headersize + 128);<br>
=C2=A0 =C2=A0if (!nb)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
@@ -718,6 +726,11 @@ grub_net_tcp_open (char *server,<br>
=C2=A0 =C2=A0timestamp-&gt;tsval =3D grub_cpu_to_be32 (grub_get_time_ms ())=
;<br>
=C2=A0 =C2=A0timestamp-&gt;tsecr =3D 0;<br>
<br>
+=C2=A0 mss =3D (struct tcp_mss_opt *)(timestamp + 1);<br>
+=C2=A0 mss-&gt;opt.kind =3D TCP_MSS_OPT;<br>
+=C2=A0 mss-&gt;opt.length =3D sizeof (struct tcp_mss_opt);<br>
+=C2=A0 mss-&gt;mss =3D grub_cpu_to_be16 (inf-&gt;card-&gt;mtu - 128 - size=
of (*tcph));<br>
+<br>
=C2=A0 =C2=A0tcph-&gt;checksum =3D grub_net_ip_transport_checksum (nb, GRUB=
_NET_IP_TCP,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;socket-&gt;inf-&gt;address,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;socket-&gt;out_nla);<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
2.5.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</font></span></blockquote></div><br></div>

--94eb2c06c22c7b14d1052c8a8e12--

